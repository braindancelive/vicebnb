-- Stable catalogue keys, never persist the provider's session indices.
local rooms={
 {"Rural Motel",85,-1222.6,3999.9,46.9,"int_home_lo_spl_01_rural_motel_01"},
 {"Motel Room 02",65,-2740.8,4561.6,22.9,"int_home_tw3_10_motel_02"},
 {"Motel Room 03",90,-2736.7,4584.3,22.8,"int_home_tw3_10_motel_03"},
 {"West Trailer",40,-3093.7,4199.6,24.4,"int_home_tw3_06_trailer_056"},
 {"East Trailer",45,-3067.0,3917.0,21.9,"int_home_tw3_08_trailer_42"},
 {"Fishing Cottage",95,-5193.9,-3226.3,5.7,"int_home_tw7_08_fishhouse"},
 {"Two-storey House",150,-1131.0,-179.4,1.3,"int_home_ss_27_house_03a"}
}
local function new(e)
 local G={}
 local absent=string.rep("-",#rooms)
 local now,flags,age,serial=0,absent,99,0
 local pending,heartbeat=nil,0
 local function request(i) vise.events.emit("vicebnb.privacy.v2",tostring(i)) end
 vise.events.on("vicebnb.rooms.v2",function(raw)
    if type(raw)~="string" then return end
    local stamp,status=raw:match("^(%d+),([OLBP%-]+)$")
    if not stamp or #status~=#rooms or #stamp~=10 then return end
    now,flags,age,serial=tonumber(stamp),status,0,serial+1
 end)
 local function read(id)
    local key="vicebnb_guest1_"..tostring(id)
    local raw=vise.storage.get(key)
    if raw==nil or raw=="closed" then return key,raw end
    local name,t=tostring(raw):match("^stay|([%w_]+)|(%d+)$")
    for i,r in ipairs(rooms) do
        if name==r[6] and #t==10 then
            if age<2.5 and now>=tonumber(t) then
                if e.write(key,"closed") then return key,"closed" end
                return key,raw,0
            end
            return key,raw,i,tonumber(t)
        end
    end
    return key,raw,0
 end
 local function available(i) return age<2.5 and flags:sub(i,i) or "-" end
 function G.cancel()
    if pending then pending=nil request(0) end
 end
 function G.tick(dt)
    age=age+dt
    heartbeat=heartbeat-dt
    if pending then
        local p=pending
        p.ttl=p.ttl-dt
        if p.ttl<=0 or not e.visible() then
            G.cancel()
            if e.visible() then e.say("Room unavailable") G.rent() end
        elseif serial>p.serial then
            pending=nil
            local k,prior,active=read(p.id)
            if available(p.i)~="P" or active or prior~=p.prior or k~=p.key then
                request(0) e.say("Availability changed") G.rent() return
            end
            local nextRow="stay|"..rooms[p.i][6].."|"..tostring(now+7200)
            e.charge(k,prior,nextRow,p.id,p.balance,rooms[p.i][2])
            e.say("Stay confirmed") G.stays()
        end
        return
    end
    if heartbeat>0 or age>=2.5 or flags==absent then return end
    heartbeat=1
    local id=e.owner()
    local i=0
    if id then
        local _,_,active=read(id)
        i=active or 0
    end
    request(i)
 end
 local function pin(r)
    return {"Directions",function()
        vise.native.call("HUD::_SET_NEW_WAYPOINT_AT_COORD","f32,f32,f32,i32->",r[3],r[4],r[5],0)
        e.say("Route set")
    end}
 end
 local function review(i)
    local r=rooms[i]
    local id,b=e.quote()
    if not id then e.say("Try again in free roam") return end
    local k,raw,active=read(id)
    if active then G.stays() return end
    e.page({{r[1],nil,"2 real hours including offline"},
        {"Private stay",nil,"Residents away on next visit"},
        {"Room only",nil,"No sleep, save or storage"},
        pin(r),{"Book for $"..r[2],function()
            if pending then return end
            local owner,money=e.quote()
            if available(i)~="O" or owner~=id or money~=b then G.rent() return end
            if b<r[2] then e.say("Insufficient funds") return end
            pending={id=id,balance=b,key=k,prior=raw,i=i,serial=serial,ttl=4}
            request(i)
            e.page({{"Checking room",nil,"No charge until confirmed"},{"Cancel"}}, "Booking")
        end,"Shared wallet"},{"Back"}},"Review stay")
 end
 function G.rent()
    local rows={}
    for i,r in ipairs(rooms) do
        local status=available(i)
        if status~="-" then
            table.insert(rows,{r[1],status=="O" and function() review(i) end or nil,
                status=="O" and ("$"..r[2].." / 2 real hours") or status=="P" and "Reserved" or status=="L" and "Locked" or "Occupied"})
        end
    end
    if #rows==0 then table.insert(rows,{"No rooms available",nil,"Requires VI Interiors + Homes"}) end
    table.insert(rows,{"Refresh",G.rent})
    table.insert(rows,{"Back"})
    e.page(rows,"Rent")
 end
 function G.stays()
    local id=e.owner()
    if not id then e.say("Try again in free roam") return end
    local k,raw,i,expiry=read(id)
    local rows={}
    if i==0 then rows={{"Payment needs review",nil,"No automatic retry"}}
    elseif i then
        local r=rooms[i]
        rows={{r[1],nil,age<2.5 and math.ceil((expiry-now)/60).." real minutes left" or "Time unavailable"},
            {available(i)=="P" and "Private stay" or "Privacy unconfirmed",nil,"Residents away on next visit"},pin(r),
            {"Check out",function()
                e.page({{"End stay",function()
                    if e.owner()==id and vise.storage.get(k)==raw and e.write(k,"closed") then
                        request(0) G.stays()
                    else e.say("Booking changed") end
                end,"No refund"},{"Cancel"}},"Check out")
            end}}
    else rows={{"No active stays",G.rent,"Browse rooms"}} end
    table.insert(rows,{"Refresh",G.stays})
    table.insert(rows,{"Back"})
    e.page(rows,"My stays")
 end
 return G
end
return {new=new}
