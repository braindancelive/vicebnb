-- ViceBnB 0.7.1 preview. No imports from Leonida Local.
local Phone=require("phone_app")
local screen=require("vicebnb_screen")
local helpers=require("vise_helpers")
local N=vise.native.call
local ui=vise.gameui
local phone=ui.phone
local db=vise.storage
local B={}
local homes=require("vicebnb_properties").new()
local names={"10th Ave","9th Ave","Capri","Star Island","Leaf Links","Belville","Lake Bonner","Salton","Hamlet","Lake Tallaloko","Watson Lake","Kelly County","Southside"}
local function snapshot(raw)
    if type(raw)~="string" or raw:sub(1,2)~="v2" then return nil end
    local result={}
    local rebuilt="v2"
    for row in raw:gmatch(";([^;]+)") do
        local i,id,paid=row:match("^(%d+),(%-?%d+),(%d+)$")
        i,id,paid=tonumber(i),tonumber(id),tonumber(paid)
        if not i or i<13 or i>25 or result[i] or id==0 or id==-1 or id< -2147483648 or id>2147483647 or paid<1 or paid>10000000 then return nil end
        result[i]={owner=id,price=paid}
        rebuilt=rebuilt..";"..row
    end
    if rebuilt==raw then return result end
end
local sites={}
for i,name in ipairs(names) do sites[i+12]=name end
local accept=homes.register("ll",sites)
local catalog={
    ["4c4e5260"]={label="10th Ave Apartment",ll=13},
    ["fdbe4eb2"]={label="9th Ave House",ll=14},
    ["7dbeff7e"]={label="Capri Mansion",ll=15},
    ["d320f240"]={label="Star Island Mansion",ll=16},
    ["b577b050"]={label="Leaf Links Mansion",ll=17},
    ["73d16432"]={label="Belville House",ll=18},
    ["a3291a6f"]={label="Lake Bonner House",ll=19},
    ["0ce641d5"]={label="Salton House",ll=20},
    ["d12694f8"]={label="Hamlet Cottage",ll=21},
    ["7260b9a4"]={label="Lake Tallaloko Cabin",ll=22},
    ["3bd46e8b"]={label="Watson Lake House",ll=23},
    ["bf423ee1"]={label="Kelly County House",ll=24},
    ["28f9b969"]={label="Southside House",ll=25},
    ["7778f46e"]={label="Vespucci Mansion",ll=nil},
    ["5cdf19a0"]={label="Peacock Bay Houseboat",ll=nil},
    ["41b30a9c"]={label="Waning Sands Trailer",ll=nil},
    ["255caea2"]={label="Ocean Beach Condo",ll=nil},
    ["d59b8dd5"]={label="Capri House",ll=nil},
    ["91385dcd"]={label="Grayson Trailer",ll=nil},
    ["7b9a700e"]={label="Stilt House",ll=nil},
    ["ed2a5a17"]={label="Capri Bungalow",ll=nil},
    ["ddd750ea"]={label="Swamp Cabin",ll=nil},
    ["44343283"]={label="Pegassi Penthouse",ll=nil},
    ["abaa5c67"]={label="Y Hotel",ll=nil},
    ["a672b0b2"]={label="Kelly County Bungalow",ll=nil},
    ["c62a382d"]={label="Key Lento Cottage",ll=nil},
}
local hsNames,alias={},{}
for key,entry in pairs(catalog) do
    local id=tonumber(key,16)
    hsNames[id]=entry.label
    alias[id]=entry.ll
end
local acceptHS=homes.register("homestead",hsNames)
local llState
vise.events.on("vicebnb.homes.v1",function(raw)
    if type(raw)~="string" or raw:sub(1,3)~="hs1" then acceptHS(nil) return end
    local rows,checkRaw={},"hs1"
    for row in raw:gmatch(";([^;]+)") do
        local k,o,c,t=row:match("^(%x+),(%-?%d+),(%d+),(%d+)$")
        if not k or #k~=8 or #t>10 then acceptHS(nil) return end
        local id=tonumber(k,16)
        if catalog[k] then
            if rows[id] then acceptHS(nil) return end
            rows[id]={owner=tonumber(o),price=tonumber(c),stamp=t}
        end
        checkRaw=checkRaw..";"..row
    end
    acceptHS(raw==checkRaw and rows or nil)
end)
vise.events.on("vicebnb.deeds.v1",function(raw)
    llState=snapshot(raw)
    accept(llState)
end)
local vl,vlAge,vlBad={},0,true
vise.events.on("vicebnb.living.v1",function(raw)
    vlAge=0
    vlBad=true
    if raw=="absent" then vl={} vlBad=false return end
    if type(raw)~="string" or raw:sub(1,3)~="vl1" then return end
    local nextRows,checkRaw={},"vl1"
    for row in raw:gmatch(";([^;]+)") do
        local key,rented,label=row:match("^(%x*),([01]),([^,;]+)$")
        if not key or (key~="" and not catalog[key]) then return end
        local entry=catalog[key]
        table.insert(nextRows,{id=entry and tonumber(key,16),ll=entry and entry.ll,label=label,rented=rented=="1"})
        checkRaw=checkRaw..";"..row
    end
    if raw~=checkRaw then return end
    vl=nextRows vlBad=false
end)
local function synced() return homes.synced() or (#vl>0 and not vlBad) end
local function blocked(i)
    if vlBad or vlAge>=2.5 then return "Checking Vice Living" end
    for _,v in ipairs(vl) do
        if (v.id==i or v.ll==i) and v.rented then return "Rented via Vice Living" end
    end
end
local function source(i)
    for _,v in ipairs(vl) do
        if v.id==i or v.ll==i then return " + VL" end
    end
    return ""
end
local function external(opts)
    if vlBad or vlAge>=2.5 then
        table.insert(opts,{"Checking Vice Living",nil,"Hosting paused"})
        return
    end
    for _,v in ipairs(vl) do
        if not v.id or not (homes.site(v.id) or (v.ll and homes.site(v.ll))) then
            table.insert(opts,{v.label,nil,v.rented and "Rented via Vice Living" or "Owned via Vice Living"})
        end
    end
end
local function site(i)
    if alias[i] and (not llState or llState[alias[i]]) then return end
    return homes.site(i)
end
local function say(msg)
    vise.log("ViceBnB | "..tostring(msg))
    pcall(ui.notice,"tip","",tostring(msg),nil,4)
end
local function check(ok,msg) if not ok then error(msg,0) end end
local function cash(n)return "$"..tostring(n) end
local balance
function B.owner()
    local h=helpers.player_ped()
    if not h then return nil end
    local id=N("INVENTORY::_INVENTORY_GET_INVENTORY_ID_FROM_PED","h->i32",h)
    if id and id~=0 and id~=-1 then return id end
end
-- Only the two story inventories share management. Preserve the deed owner.
local function protagonist(id) return id==-1073741822 or id==-1073741821 end
function B.canHost(owner)
    return owner==B.account or (protagonist(owner) and protagonist(B.account))
end
local function wallet(delta) return N("VISE::_ADD_CASH","u32,i64->i64",0x545AA73A,delta) end
function B.quote() return B.owner(),wallet(0) end
local function refresh() B.account,balance=B.quote() end
local function freeRoam()
    for _,k in ipairs({"MISC::_IS_SAVE_IN_PROGRESS","VISE::_IS_MISSION_ACTIVE","STREAMING::IS_PLAYER_SWITCH_IN_PROGRESS","ANIMSCENE::_IS_CUTSCENE_PLAYING"}) do
        check(N(k,"->b")==false,"Use in free roam")
    end
end
function B.ready()
    check(synced() and B.account,"Deeds offline")
    freeRoam()
    local id,b=B.quote()
    check(id==B.account and b==balance and type(b)=="number" and b>=0 and b%1==0,"Account changed")
end
function B.write(k,v) return db.set(k,v)==true and db.get(k)==v end
function B.settle(nextRow,amount,k,prior,i)
    B.ready()
    check(not blocked(i) and homes.key(i)==k,"Invalid property")
    local _,_,r=site(i)
    check(r and B.canHost(r.owner) and db.get(k)==prior,"Deed changed")
    local after=balance+amount
    check(amount>0 and amount%1==0 and after<=2147483647,"Bank limit")
    local pending=table.concat({"pending",B.account,balance,after,prior,nextRow},"|")
    check(B.write(k,pending),"Reservation failed")
    B.ready()
    check(db.get(k)==pending,"Reservation changed")
    local observed=wallet(amount)
    local id,b=B.quote()
    check(id==B.account and b==after and observed==after and db.get(k)==pending and B.write(k,nextRow),"Payment needs review")
end
local function charge(k,prior,stay,owner,before,cost)
    freeRoam()
    local id,b=B.quote()
    check(id==owner and b==before and b>=cost and db.get(k)==prior,"Booking changed")
    local hold=table.concat({"pending",owner,b,cost,stay},"|")
    check(B.write(k,hold),"Cannot reserve room")
    local observed=wallet(-cost)
    local who,after=B.quote()
    check(who==owner and observed==b-cost and after==observed and db.get(k)==hold and B.write(k,stay),"Payment needs review")
end
local app,host,tile,pic,queue,guest,menu
local root=true
local lastHome
local properties
local function back()
    queue=nil
    guest.cancel()
    local t=app.title
    if t=="Property details" then properties() return end
    if t=="Properties" then menu() return end
    if t=="Explore" then app.visible=false return end
    if t=="Select area" or t=="Booking" or t=="Review stay" then guest.rent() return end
    if t=="Check out" then guest.stays() return end
    if t=="My stays" or t=="Rent" or root then menu() return end
    local review=app.title=="Review payment"
    host.portfolio()
    if lastHome then
        for i,r in ipairs(app.rows) do
            if r.label==lastHome and r.on_select then
                app.selected=i
                if review then app:activate_selected() end
                break
            end
        end
    end
end
app=Phone.create_app({id="vicebnb",title="ViceBnB",on_back=back,theme={accent={.4,.93,.82,1},header_bg={.08,.2,.29,1}}})
local function page(opts,title)
    if root and title=="ViceBnB" then
        app.photo=app.selected
        local selected=app.rows[app.selected]
        lastHome=selected and selected.label
    end
    root=title=="ViceBnB / Homes"
    local rows={}
    for _,item in ipairs(opts) do
        local cb=item[2]
        if item[1]=="Back" or item[1]=="Cancel" then cb=back end
        table.insert(rows,{kind=cb and "action" or "info",label=item[1],detail=item[3],on_select=cb})
    end
    app.title=title
    app.selected=0
    app:set_rows(rows)
    app.visible=true
end
-- Shared reports are informational only. Never use them for payouts or deeds.
local shared,age,failed=nil,99,false
local tags={ll="LL",hs="HS",vl="VL"}
local function decode(raw)
    if type(raw)~="table" or raw.schema~=1 or type(raw.properties)~="table"
        or type(raw.sources)~="table" or #raw.properties>512 then return end
    for code in pairs(tags) do
        local state=raw.sources[code]
        if state~="ok" and state~="absent" then return end
    end
    local out,seen={},{}
    for _,r in ipairs(raw.properties) do
        if type(r)~="table" or type(r.id)~="string" or r.id=="" or seen[r.id]
            or type(r.name)~="string" or r.name=="" or type(r.ownedBy)~="table" then return end
        seen[r.id]=true
        local h={name=r.name,id=r.id,rented=r.viceLivingRented==true}
        for _,code in ipairs(r.ownedBy) do
            if not tags[code] or h[code] or raw.sources[code]~="ok" then return end
            h[code]=true
        end
        if h.rented and not h.vl then return end
        if h.ll or h.hs or h.vl then table.insert(out,h) end
    end
    if not next(seen) then return end
    return out
end
vise.events.on("vicere.properties.v1",function(raw)
    local ok,result=pcall(decode,raw)
    shared=ok and result or nil
    failed=not shared
    age=0
end)
local function localProperties()
    local out,byId={},{}
    for key,c in pairs(catalog) do
        local id=tonumber(key,16)
        local h={name=c.label,id=key,ll=c.ll and homes.site(c.ll)~=nil,hs=homes.site(id)~=nil}
        byId[id]=h
        if h.ll or h.hs then table.insert(out,h) end
    end
    if not vlBad and vlAge<2.5 then
        for _,v in ipairs(vl) do
            local h=byId[v.id] or {name=v.label}
            if not (h.ll or h.hs or h.vl) then table.insert(out,h) end
            h.vl=true
            h.rented=v.rented
        end
    end
    return out
end
local filters={"All owned","Overlaps","VL rentals","Leonida Local","Homestead","Vice Living"}
local mode=1
properties=function()
    local online=shared and age<7
    local list=online and shared or localProperties()
    local rows={}
    table.sort(list,function(a,b)return a.name<b.name end)
    for _,house in ipairs(list) do
        local h=house
        local namesHere={}
        for _,code in ipairs({"ll","hs","vl"}) do
            if h[code] then table.insert(namesHere,tags[code]) end
        end
        local matches={true,#namesHere>1,h.rented,h.ll,h.hs,h.vl}
        if matches[mode] then
            local summary=table.concat(namesHere," + ")..(h.rented and " / Rented" or "")
            table.insert(rows,{h.name,function()
                page({{h.name,nil,h.id or "Unmatched home"},
                    {"Leonida Local",nil,h.ll and "Owned" or "No claim"},
                    {"Homestead",nil,h.hs and "Owned" or "No claim"},
                    {"Vice Living",nil,h.rented and "Rented" or h.vl and "Owned" or "No claim"},
                    {"Back"}},"Property details")
            end,summary})
        end
    end
    local n=#rows
    local status=online and "ViceRE online" or failed and "Reader / ViceRE invalid" or shared and "Reader / ViceRE stale" or "Built-in reader"
    table.insert(rows,1,{"Filter: "..filters[mode],function() mode=mode%#filters+1 properties() end,n.." of "..#list.." homes"})
    table.insert(rows,2,{"Refresh",properties,status})
    if n==0 then table.insert(rows,{"No matching claims",nil,"Check filters and sources"}) end
    table.insert(rows,{"Back"})
    page(rows,"Properties")
end
local function ask(label,fn,name,i)
    page({{name,nil,"Collect to shared wallet"},{label,function()
        local _,_,receipt,rev=site(i)
        if not queue and receipt then queue={run=fn,rev=rev,ttl=2.5,id=i,key=homes.key(i),owner=receipt.owner,price=receipt.price} end
    end},{"Cancel",back}},"Review payment")
end
host=require("vicebnb_host").new({ids=homes.ids,key=homes.key,bank=B,check=check,cash=cash,say=say,ask=ask,refresh=refresh,
    blocked=blocked,external=external,source=source,idle=function()return not app.visible end,balance=function()return balance end,site=site,synced=synced,page=page})
guest=require("vicebnb_guest").new({owner=B.owner,quote=B.quote,write=B.write,charge=charge,
    visible=function() return app.visible end,page=page,say=say})
menu=function()
    lastHome=nil
    page({{"Rent",guest.rent,"Find a private room"},{"My stays",guest.stays,"Directions and checkout"},
        {"Host",function()
            if synced() then host.portfolio() else page({{"Deeds offline",nil,"Check your property reader"},{"Back"}},"ViceBnB / Homes") end
        end,"Manage your listings"},{"Properties",properties,"Compare ownership across mods"}},"Explore")
end
local retry=0
local function tick(dt)
    dt=math.min(.25,math.max(0,dt))
    age=age+math.max(0,dt)
    vlAge=vlAge+dt
    homes.tick(dt)
    if synced() then host.tick(dt) end
    if not tile or not phone.is_open() then app.visible=false guest.cancel() end
    guest.tick(dt)
    if not tile then
        retry=retry-dt
        if retry>0 then return end
        retry=3
        pic=pic or ui.picture_load("vicebnb.png","vicebnb_icon")
        if pic then tile=phone.app_add("vicebnb","ViceBnB",pic) end
        return
    end
    local event,why=phone.app_poll(tile)
    if why=="not_found" then tile=nil app.visible=false queue=nil return end
    if not phone.is_open() then app.visible=false queue=nil return end
    if event==tile then
        lastHome=nil
        queue=nil
        guest.cancel() menu()
        return
    end
    if not app.visible then return end
    local ready=screen.frame(app,dt)
    local input=vise.input
    if input.just_pressed(0x02) or input.just_pressed("BACKSPACE") or input.pad_just_pressed("B") then
        back()
        return
    end
    if queue then
        local q=queue
        q.ttl=q.ttl-dt
        if q.ttl<=0 or not synced() then queue=nil error("Deeds offline",0) end
        local _,_,receipt,revision=site(q.id)
        if not receipt or homes.key(q.id)~=q.key or receipt.owner~=q.owner or receipt.price~=q.price then queue=nil error("Property changed",0) end
        if revision>q.rev then queue=nil q.run() host.portfolio() end
        return
    end
    if not ready then return end
    if input.just_pressed(0x01) then
        app:activate_selected()
    else
        app:handle_input()
    end
end
local delay=0
vise.on_tick(function(dt)
    if delay>0 then delay=delay-dt return end
    local ok,msg=pcall(tick,dt)
    if not ok or not app.visible then pcall(screen.close) end
    if not ok then guest.cancel() queue=nil app.visible=false delay=2 say(msg) end
end)
vise.on_unload(function() pcall(screen.close) if tile then pcall(phone.app_remove,tile) end end)

