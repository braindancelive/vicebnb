-- ViceBnB 0.3. Own only the render target allocated by this app.
local D=require("ui_kit_draw")
local helpers=require("vise_helpers")
local N=vise.native.call
local S={}
local screen,art,miss=nil,nil,0
local ink,gray,white,rose,pale,line={32,32,34,1},{91,91,98,1},{255,255,255,1},{232,28,76,1},{255,238,242,1},{232,232,234,1}
local function text(s,x,y,size,color,bold,width)
    if not s then return end
    D.text(s,x,y,{size=size,color=color,bold=bold,max_width=width})
end
local function tile(index,x,y,w,h)
    local n=(index-1)%6
    local u,v=(n%3)/3,math.floor(n/3)/2
    if art then D.image(art,x,y,w,h,white,{u+.001,v+.001,u+.332,v+.499})
    else D.rect(x,y,w,h,pale) end
end
local function draw(a)
    local w=D.width()
    local home=a.title=="ViceBnB / Homes"
    local detail=a.title=="ViceBnB" and #a.rows>3
    D.rect(0,0,w,1080,white)
    text("ViceBnB",32,50,43,rose,true,w-70)
    text((home or a.title=="ViceBnB" or a.title=="Review payment") and "HOST" or "STAY",w-121,64,24,gray,true,100)
    local from=detail and 2 or 1
    local count=home and 5 or 7
    local top=home and 202 or 243
    local pitch=home and 159 or 108
    if detail then
        tile(a.photo or 1,32,116,140,105)
        text(a.rows[1].label,193,124,39,ink,true,w-212)
        text(a.rows[1].detail,193,177,26,gray,false,w-212)
    else
        text(home and "Your listings" or a.title,32,114,52,ink,true,w-68)
    end
    local first=math.max(from,math.min(a.selected-2,#a.rows-count+1))
    for j=first,math.min(#a.rows,first+count-1) do
        local r=a.rows[j]
        local y=top+(j-first)*pitch
        local hot=j==a.selected and r.kind=="action"
        local photo=home and r.label~="Back" and r.kind=="action"
        if hot then
            D.rect(19,y,w-38,pitch-7,pale)
            D.rect(19,y+10,6,pitch-27,rose)
        end
        if photo then tile(j,37,y+21,144,108) end
        local x=photo and 202 or 40
        text(r.label,x,y+(photo and 32 or r.detail and 12 or 29),35,hot and rose or ink,true,w-x-58)
        text(r.detail,x,y+(photo and 83 or 57),25,gray,false,w-x-45)
        if r.kind=="action" then text(">",w-55,y+pitch/2-22,31,hot and rose or gray,true,32) end
        D.rect(35,y+pitch-4,w-70,2,line)
    end
    if #a.rows-from+1>count then D.rect(w-13,top+(first-from)*pitch*count/(#a.rows-from+1),6,pitch*count*count/(#a.rows-from+1),rose) end
    text("Up/Down    LMB / Enter  Select    RMB / Backspace  Back",24,1015,20,gray,false,w-60)
end
local function model(h)
    if not h or not vise.native.handle_valid(h) then return end
    if N("ENTITY::DOES_ENTITY_EXIST","h->b",h) then
        local m=N("ENTITY::GET_ENTITY_MODEL","h->u64",h)
        if type(m)=="string" then return m:lower() end
    end
end
local function handset()
    local p=helpers.player_ped()
    if not p then return end
    local m=N("MOBILE::_GET_MOBILE_PHONE_MODEL_FOR_PED","h->u64",p)
    if type(m)~="string" then return end
    for _,side in ipairs({"RIGHT","LEFT"}) do
        local h=N("ENTITY::_GET_ENTITY_ATTACHED_TO_PED_"..side.."_HAND","h->h",p)
        if model(h)==m:lower() then return h,m:lower() end
    end
end
local function target(h)return N("HUD::_GET_ENTITY_RENDER_TARGET_ID","h,i32->i32",h,0)end
local function bind(h,id)return N("GRAPHICS::_UPDATE_RENDER_TARGET_ON_ENTITY","h,i32,i32->i32",h,0,id)==1 end
function S.close()
    miss=0
    local s=screen
    if not s then return true end
    s.closing=true
    if s.bound and vise.native.handle_valid(s.h) then
        local exists=N("ENTITY::DOES_ENTITY_EXIST","h->b",s.h)
        if exists==nil then return false end
        if exists then
            local current=model(s.h)
            if not current then return false end
            if current==s.m then
                local id=target(s.h)
                if not id or id<=0 then return false end
                if (id==s.id or id==s.old) and not bind(s.h,s.old) then return false end
            end
        end
    end
    N("GRAPHICS::_DEALLOCATE_RENDER_TARGET","i32->",s.id)
    screen=nil
    return true
end
local controls={0x308588E6,0x911CB09E,0x4403F97F,0x43DBF61F,0xAD7FCC5B,0x65F9EC5B,0x156F7119,0x6319DB71,0x05CA7C52,0xC7B5340A,0xA65EBAB4,0xDEB34313}
function S.frame(a,dt)
    for _,id in ipairs(controls) do N("PAD::DISABLE_CONTROL_ACTION","i32,u32,b->",0,id,false) end
    local h,m=handset()
    if not h then miss=miss+1 assert(miss<35,"No handset detected") return false end
    miss=0
    if screen and (screen.closing or h~=screen.h or m~=screen.m) and not S.close() then return false end
    if not screen then
        local old=target(h)
        assert(old and old>0,"Phone display busy")
        local id=N("GRAPHICS::_ALLOCATE_RENDER_TARGET","i32,i32,i32,b->i32",690,1206,28,false)
        assert(id and id>0 and id~=old,"No phone surface")
        screen={h=h,m=m,id=id,old=old,age=0,empty=0}
    end
    local s=screen
    s.age=s.age+1
    if s.rows==a.rows and s.sel==a.selected and s.age~=5 and s.age~=14 then return true end
    local original=N("HUD::GET_DEFAULT_SCRIPT_RENDERTARGET_RENDER_ID","->i32")
    assert(original and original>=0,"No default render target")
    D.begin_frame(dt)
    local ok,err=pcall(function()
        assert(D.backend()=="game","Game graphics needed")
        D.set_screen(690,1206)
        art=art or D.picture("vicebnb_stays.png","vicebnb_stays03")
        N("HUD::SET_TEXT_RENDER_ID","i32->",s.id)
        draw(a)
    end)
    local restored,why=pcall(N,"HUD::SET_TEXT_RENDER_ID","i32->",original)
    D.end_frame()
    assert(restored,why)
    assert(ok,err)
    if D.count()==0 then s.empty=s.empty+1 assert(s.empty<12,"Phone graphics unavailable") return false end
    s.empty=0
    if not s.bound then assert(bind(h,s.id),"Cannot bind handset") s.bound=true end
    s.rows,s.sel=a.rows,a.selected
    return true
end
return S

