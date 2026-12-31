package.preload.vicebnb_guest=function()return dofile("scripts/lib/vicebnb_guest.luau")end
local report,requested,registry,catalog
package.preload.vicebnb_properties=function()return dofile("scripts/lib/vicebnb_properties.luau")end
local key,pad,hsEvent,vlEvent,vlRaw
vlRaw="absent"
local store,app,tick,event,open={},nil,nil,nil,false
local money,owner,credits,fail,mission=100,-9,0,false,false
package.preload.phone_app=function()return {create_app=function(a)
 app=a
 a.set_rows=function(self,rows)self.rows=rows
 for i,r in ipairs(rows) do if r.on_select then self.selected=i break end end end
 a.activate_selected=function(self) self.rows[self.selected].on_select() end
 a.handle_input=function()end
 return a end} end
package.preload.vise_helpers=function()return {player_ped=function()return 1 end} end
package.preload.vicebnb_host=function()return dofile("scripts/lib/vicebnb_host.luau")end
vise={input={just_pressed=function(k)return k==key end,pad_just_pressed=function(k)return k==pad end},on_tick=function(f)tick=f end,on_unload=function()end,ui={on_hud=function()end},log=print,
 events={emit=function(n,v)requested=v end,on=function(name,f)if name=="vicere.catalog.v1" then catalog=f elseif name=="vicere.portfolio.v1" then registry=f elseif name=="vicebnb.rooms.v3" then report=f end end},
 storage={get=function(k)return store[k]end,set=function(k,v)assert(k:match("^vicebnb_guest1_") or k=="vicebnb1_13" or k:match("^vicebnb1_homestead_%d+_123$"))store[k]=v return true end},
 gameui={picture_load=function()return 1 end,phone={app_add=function()return 4 end,is_open=function()return true end,
 app_poll=function()if open then open=false return 4 end end}},
 native={call=function(k,s,p,d)
 if k:match("INVENTORY") then return owner end
 if k:match("_ADD_CASH") then
 if d~=0 then credits=credits+1 money=money+d if fail then error("interrupt") end end
 return money end
 return mission end}}
dofile("developer/fixture.lua")
local raw="v2;13,-9,10000"
local hsRaw="hs1"
hsEvent=function(s) hsRaw=s end
local snapshot={schema=1,sources={ll="ok",hs="ok",vl="ok"},properties={
 {id="4c4e5260",name="10th Ave Apartment",llSite=13,ownedBy={"ll","hs","vl"},viceLivingRented=true},
 {id="91385dcd",name="Grayson Trailer",llSite=0,ownedBy={"hs"}},
 {id="d320f240",name="Star Island Mansion",llSite=16,ownedBy={}},
 {id="vl-62",name="Unmapped",llSite=0,ownedBy={"vl"}}}}
event=function(s) registry({registry=snapshot,ll=s,hs=hsRaw,vl=vlRaw}) end
local function step(str)event(str or raw)for i=1,4 do tick(.25)end end
local function run(n) for i=1,n do step()end end
local function find(s)for _,row in ipairs(app.rows) do if row.label==s then return row.on_select end end end
local function hit(s)assert(find(s),s)()end
local function home()open=true step()hit("Host")hit("10th Ave")end
dofile("scripts/vicebnb.luau")
local function click(k,b)
 key,pad=k,b
 tick(.016)
 key,pad=nil,nil
end
step()
open=true tick(.016)
hit("Host")
click(1)
assert(app.title=="ViceBnB")
click(2)
assert(app.title=="ViceBnB / Homes" and app.selected==1)
click(nil,"B")
assert(app.title=="Explore") click(nil,"B")
assert(not app.visible)
open=true tick(.016)
click("BACKSPACE")
assert(not app.visible)
home()hit("List this home")
local k="vicebnb1_13"
local start=store[k]
mission=true run(200) mission=false
owner=7 run(200)home()assert(not find("Pause listing") and store[k]==start)
owner=-9 home()run(250)home()
hit("Collect $43")
click(1)
event(raw)
click(2)
assert(app.title=="ViceBnB" and credits==0)
hit("Collect $43")hit("Collect $43")
step("v2")assert(credits==0)
run(3)home()hit("Collect $43")hit("Collect $43")step()
assert(money==143 and credits==1)
home()assert(not find("Collect $43"))
run(185)home()hit("Collect $43")hit("Collect $43")fail=true step()
assert(store[k]:match("^pending|") and credits==2)
run(200)home()assert(not find("Collect $43") and credits==2)
fail=false
local receipt="hs1;91385dcd,-1073741822,18000,123;4c4e5260,-1073741822,12000,124"
local function grayson()
 hsEvent(receipt) open=true step()hit("Host")
 assert(not find("10th Ave Apartment"))
 hit("Grayson Trailer")
end
grayson() assert(not find("List this home"))
owner=-1073741821
grayson() hit("List this home")
assert(store["vicebnb1_homestead_"..tonumber("91385dcd",16).."_123"]:match("^b1,%-1073741822,"))
owner=-1073741822
grayson() assert(find("Pause listing"))
for i=1,245 do hsEvent(receipt) step() end
grayson() hit("Collect $77") hit("Collect $77")
for i=1,4 do tick(.25) end assert(credits==2)
hsEvent("hs1") step() assert(credits==2)
run(3)
owner=-1073741821
grayson() hit("Collect $77") hit("Collect $77")
hsEvent(receipt) step() assert(credits==3)
owner=-1073741822
grayson() assert(not find("Collect $77"))
vlRaw="vl1;91385dcd,1,Grayson;d320f240,0,Island;,1,Unmapped"
local saved=store["vicebnb1_homestead_"..tonumber("91385dcd",16).."_123"]
assert(saved)
for i=1,250 do hsEvent(receipt) step() end
assert(saved==store["vicebnb1_homestead_"..tonumber("91385dcd",16).."_123"])
grayson() assert(not find("List this home") and not find("Collect $77"))
vlRaw="vl1;91385dcd,0,Grayson"
grayson() assert(find("Pause listing"))
print("PASS Grayson: buyer, overlap, stale and missing purchase, single payout")
print("PASS")
local homes=require("vicebnb_properties").new()
local ll=homes.register("ll",{[13]="House"})
local hs=homes.register("homestead",{[101]="Example"})
local row={owner=-9,price=10000}
assert(ll({[13]=row}) and hs({[101]=row}))
assert(homes.key(13)=="vicebnb1_13" and homes.key(101)=="vicebnb1_homestead_101")
assert(not pcall(homes.register,"duplicate",{[13]="Bad"}))
local _,_,_,rev=homes.site(101)
assert(ll({[13]=row}) and select(4,homes.site(101))==rev)
homes.tick(2)
assert(ll({[13]=row}))
homes.tick(.6)
assert(homes.synced() and homes.site(13) and not homes.site(101))
assert(not hs({[13]=row}) and not hs({[101]={owner=0,price=1}}))
assert(hs({[101]=row}) and hs({}) and not homes.site(101))
assert(not ll(nil) and not homes.site(13))
print("PASS independent snapshots, stable keys, invalid deeds, expiration and sale")

owner=91 money=100 credits=0
local function launch(s) open=true step() hit(s) end
launch("Rent") assert(not find("Rural Motel"))
report("1900000000,OLB----"..string.rep("-",172))
launch("Rent") assert(not find("Motel Room 02"))
hit("Rural Motel") hit("Book for $85")
assert(requested=="1" and credits==0)
report("1900000001,PLO----"..string.rep("-",172)) tick(.1)
assert(money==15 and credits==1 and find("Check out"))
report("1900000002,PLO----"..string.rep("-",172)) tick(.1)
assert(credits==1)
owner=92 launch("My stays") assert(not find("Check out"))
owner=91 report("1900000004,PLO----"..string.rep("-",172)) launch("My stays") assert(find("Check out"))
report("1900007201,OOO----"..string.rep("-",172)) launch("My stays") assert(not find("Check out"))
launch("Rent") hit("Rural Motel") hit("Book for $85") assert(credits==1)
money=200 report("1900007210,OOO----"..string.rep("-",172))
launch("Rent") hit("Motel Room 03") hit("Book for $90")
report("1900007211,OOP----"..string.rep("-",172)) tick(.1)
assert(credits==2 and money==110)
hit("Check out") hit("End stay") assert(requested=="0" and not find("Check out"))
report("1900007213,OOO----"..string.rep("-",172)) launch("Rent") hit("Motel Room 02") hit("Book for $65")
fail=true report("1900007214,OPO----"..string.rep("-",172)) tick(.1)
assert(credits==3 and store.vicebnb_guest1_91:match("^pending"))
fail=false run(4) launch("My stays") assert(not find("Check out") and credits==3)
print("PASS guest privacy, billing, checkout, expiry, interrupted payment and player switch")
owner=93 money=200
report("1900007220,LLLOOOO"..string.rep("-",172)) launch("Rent")
assert(not find("Rural Motel") and not find("Motel Room 02"))
hit("Fishing Cottage") hit("Book for $95") assert(requested=="6")
report("1900007221,LLLOOPO"..string.rep("-",172)) tick(.1)
assert(money==105 and find("Check out"))
hit("Check out") hit("End stay") assert(requested=="0")
print("PASS default locks and cottage checkout")


owner=94 money=500
local native=vise.native.call
vise.native.call=function(k,...)
 if k=="ENTITY::GET_ENTITY_COORDS" then return -4732,-3184,6 end
 return native(k,...)
end
report("1900007222,L"..string.rep("O",178))
launch("Rent")
assert(#app.rows==184 and app.rows[5].label=="House TW7-27-17")
hit("Area: All") hit("Within 2 km")
assert(#app.rows<184 and find("House TW7-27-17"))
hit("Area: Within 2 km") hit("Southwest")
assert(find("House TW7-27-17") and not find("West Trailer"))
hit("Area: Southwest") hit("All") hit("All statuses")
assert(#app.rows==183)
hit("Sort: Distance")
for j=6,182 do assert(app.rows[j-1].label<app.rows[j].label) end
hit("Sort: Name")
local cheap=app.rows[5].detail
hit("Sort: Price low")
assert(tonumber(cheap:match("%d+"))<tonumber(app.rows[5].detail:match("%d+")))
hit("House TW7-27-17") hit("Book for $250") assert(requested=="179")
report("1900007223,"..string.rep("O",178).."P") tick(.1)
assert(money==250 and find("Check out"))
print("PASS 179 homes, distance, area, availability, name, rates and booking #179")

vlRaw="vl1;4c4e5260,1,10th Ave;,0,Unmapped"
hsEvent(receipt)
launch("Properties")
assert(app.rows[2].detail=="ViceRE online")
assert(find("Unmapped") and find("Grayson Trailer"))
hit("Filter: All owned")
assert(#app.rows==5 and app.rows[4].detail=="LL + HS + VL / Rented")
hit("10th Ave Apartment")
assert(app.rows[4].detail=="Rented")
click(nil,"B") assert(app.title=="Properties")
click(nil,"B") assert(app.title=="Explore")
launch("Properties")
hit("Filter: Overlaps") assert(find("10th Ave Apartment"))
hit("Filter: VL rentals") hit("Filter: Leonida Local") hit("Filter: Homestead")
assert(find("Unmapped"))
for j=1,12 do tick(.25) end
hit("Refresh") assert(not find("Unmapped") and app.rows[2].detail=="ViceRE stale")
registry({error="too_large"}) hit("Refresh")
assert(app.rows[2].detail=="ViceRE invalid")
step() hit("Refresh") assert(find("Unmapped"))
print("PASS shared bridge, overlap, stale and invalid snapshots, recovery")


local a={"a","Alpha","LL+HS+VL",150000,345000,"County",10,20,30,"",0}
local b={"b","Beta","VL",0,25000,"Town",11,12,13,"Neighbor",4}
catalog({sequence=1,part=2,total=2,rows={b}})
hit("Browse catalogue") assert(not find("Beta"))
catalog({sequence=1,part=1,total=2,rows={a}})
hit("Refresh") assert(app.rows[4].label=="Beta")
hit("Sort: Base price") assert(app.rows[4].label=="Alpha")
hit("Show: All homes") assert(find("Alpha") and not find("Beta"))
hit("Show: All three") assert(find("Beta") and not find("Alpha"))
hit("Beta") assert(app.rows[5].label=="Nearby only") hit("Set waypoint")
click(nil,"B") assert(app.title=="Catalogue")
for j=1,12 do tick(.25) end
hit("Refresh") assert(not find("Beta"))
click(nil,"B") assert(app.title=="Properties")
print("PASS catalogue paging, filters, sorting, waypoint and expiry")
verifyScreen(app)
