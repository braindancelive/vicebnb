-- ViceBnB 0.2 for Leonida Local RC6. All currency amounts are whole dollars.
local M={}
local tiers={"Value","Standard","Premium"}

local function pack(r)
    return table.concat({"b1",r.host,r.listed,r.tier,r.seconds,r.nights,r.due,r.paid,r.seq},",")
end
local function decode(raw)
    if raw==nil or raw=="" then return nil end
    if type(raw)~="string" or #raw>128 then return false end
    local a,b,c,d,e,f,g,h=raw:match("^b1,(%-?%d+),([01]),([123]),(%d+),(%d+),(%d+),(%d+),(%d+)$")
    if not a then return false end
    local r={host=tonumber(a),listed=tonumber(b),tier=tonumber(c),seconds=tonumber(d),
        nights=tonumber(e),due=tonumber(f),paid=tonumber(g),seq=tonumber(h)}
    if r.host==0 or r.host==-1 or r.host< -2147483648 or r.host>2147483647
        or r.nights>3 or r.seconds>=180 or r.due>1000000 or r.paid+r.due>2147483647
        or r.seq>99999999 or (r.nights>0 and r.seq==0) or (r.seq==0 and r.due+r.paid>0)
        or (r.nights==0 and (r.listed==0 or r.seconds>=30*r.tier) and r.seconds~=0)
        or pack(r)~=raw then return false end
    return r
end
local function price(s,t) return math.max(1,math.floor(s[5]*({3,5,8})[t]/1000)) end
local function net(s,t) return math.floor(price(s,t)*.85+.5) end
function M.new(env)
    local key=env.key
    local B,check,cash=env.bank,env.check,env.cash
    local api,cache={},{}
    local function read(i) return vise.storage.get(key(i)) end
    function api.eligible(i)
        local s,home=env.site(i)
        return s and s.roomPoint and home~=nil
    end
    local function save(i,raw,r)
        local nextRaw=r and pack(r) or ""
        check(not r or decode(nextRaw),"Rental limit reached")
        check(env.synced() and read(i)==raw,"Record changed. Reopen ViceBnB")
        cache[i]=nil
        check(B.write(key(i),nextRaw),"Rental write needs review")
        return nextRaw
    end
    local function load(i)
        local reason=env.blocked and env.blocked(i)
        if reason then return nil,reason end
        local s,_,receipt=env.site(i)
        local raw=read(i)
        local r=decode(raw)
        if not api.eligible(i) then return nil,"Residence unavailable" end
        if r==false then return nil,"Record locked / manual review" end
        if not receipt then return nil,"Original receipt required" end
        if not B.canHost(receipt.owner) then return nil,"Outside your household" end
        if r and r.host~=receipt.owner then return nil,"Host record mismatch" end
        local c=cache[i]
        if c and c.key==key(i) and c.raw==raw then r=c.r end
        return r or {host=receipt.owner,listed=0,tier=2,seconds=0,nights=0,due=0,paid=0,seq=0},s,raw
    end
    local function advance(i)
        local r,s,raw=load(i)
        if not r or (r.listed==0 and r.nights==0) then return end
        local night=r.nights>0
        local payout=net(s,r.tier)
        if not night and (r.due+3*payout>math.min(1000000,2147483647-r.paid) or r.seq>=99999999) then return end
        local c=cache[i]
        if not c or c.key~=key(i) or c.raw~=raw then c={key=key(i),raw=raw,r=r,age=0} cache[i]=c end
        c.age=c.age+1
        r.seconds=r.seconds+1
        local transition=r.seconds>=(night and 180 or 30*r.tier)
        if transition then
            r.seconds=0
            if night then
                r.nights=r.nights-1
                r.due=r.due+payout
            else
                r.seq=r.seq+1
                r.nights=1+(i+r.seq)%3
            end
        end
        if transition or c.age>=15 then save(i,raw,r) end
    end
    local elapsed,warned=0,false
    local function step()
        if env.idle() and (not B.account or not env.synced() or B.owner()~=B.account or select(2,B.quote())~=env.balance()) then env.refresh() end
        if not env.synced() or not B.account or not pcall(B.ready) then return end
        for _,i in ipairs(env.ids) do
            if api.eligible(i) then
                local ok,msg=pcall(advance,i)
                if not ok then cache[i]=nil if not warned then warned=true vise.log("ViceBnB "..tostring(msg)) end end
            end
        end
    end
    function api.tick(dt)
        elapsed=elapsed+dt
        if elapsed<1 then return end
        elapsed=elapsed-1
        local ok,msg=pcall(step)
        if not ok and not warned then warned=true vise.log("ViceBnB "..tostring(msg)) end
    end
    local function status(r)
        if r.nights>0 then return r.nights.." nights left"..(r.listed==0 and " / paused" or "") end
        return r.listed==1 and "Listed" or "Off market"
    end
    local function portfolio()
        env.refresh()
        local opts={}
        for _,i in ipairs(env.ids) do
            if api.eligible(i) then
                local id=i
                local r,reason=load(i)
                local s=env.site(i)
                table.insert(opts,{s[1],function() api.open(id) end,r and (status(r).." / "..cash(r.due)..(env.source and env.source(i) or "")) or reason})
            end
        end
        if env.external then env.external(opts) end
        if #opts==0 then table.insert(opts,{"No hosting deeds",nil,"Buy a Homestead or Leonida Local home"}) end
        table.insert(opts,{"Back",function() end})
        env.page(opts,"ViceBnB / Homes")
    end
    api.portfolio=portfolio
    function api.open(i,replace)
        env.refresh()
        local r,s,raw=load(i)
        local opts={}
        local function row(a,b,c) table.insert(opts,{a,b,c}) end
        if not r then row(s,nil,"Hosting unavailable") else
            local listed,tier,due,host,seq,nights=r.listed,r.tier,r.due,r.host,r.seq,r.nights
            local originalKey=key(i)
            local function change(op,value)
                env.refresh()
                B.ready()
                local now,site,prior=load(i)
                check(now and key(i)==originalKey and prior==raw and host==now.host and listed==now.listed and tier==now.tier
                    and seq==now.seq and nights==now.nights and due==now.due,"Listing changed. Reopen ViceBnB")
                if op=="collect" then
                    check(due>0,"Already collected")
                    now.paid=now.paid+due
                    now.due=0
                    cache[i]=nil
                    B.settle(pack(now),due,key(i),prior,i)
                    env.refresh()
                    env.say("ViceBnB paid "..cash(due)..". Save your game.")
                    return
                elseif op=="rate" then
                    check(nights==0,"Stay in progress")
                    now.tier=value
                    now.seconds=0
                else
                    now.listed=1-listed
                    if nights==0 then now.seconds=0 end
                end
                save(i,prior,now)
                api.open(i,true)
            end
            row(s[1],nil,status(r))
            row(listed==1 and "Pause listing" or "List this home",function() change("toggle") end,
                nights>0 and "Current stay continues" or "1-3 nights per stay")
            row(tiers[tier].." / "..cash(price(s,tier)),nil,cash(net(s,tier)).." net per 180s night")
            if nights==0 then
                for n=1,3 do
                    local t=n
                    if t~=tier then row("Set "..tiers[t],function() change("rate",t) end,cash(price(s,t)).." / night") end
                end
            else row("Stay #"..seq,nil,(180-r.seconds).."s to next night") end
            row("Collect "..cash(due),due>0 and function()
                env.ask("Collect "..cash(due),function() change("collect") end,s[1],i)
            end or nil,"Collected "..cash(r.paid).." / 15% fee")
        end
        row("Portfolio",portfolio,"All owned residences")
        row("Back",function() end)
        env.page(opts,"ViceBnB",replace)
    end
    return api
end
return M

