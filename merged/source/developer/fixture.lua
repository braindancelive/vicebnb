local active,render,allocated=12,1,0
local calls,failDraw=0,false
local noop=function()end
local D={width=function()return 618 end,begin_frame=noop,end_frame=noop,set_screen=noop,backend=function()return "game"end,picture=function()return 2 end,
 text=function()assert(render==90)if failDraw then error("draw interrupted") end calls=calls+1 end,
 rect=noop,image=noop,count=function()return calls end}
package.preload.ui_kit_draw=function()return D end
package.preload.vicebnb_screen=function()return dofile("scripts/lib/vicebnb_screen.luau")end
local old=vise.native.call
vise.native.handle_valid=function(h)return h==3 end
vise.native.call=function(k,s,p,a,b,...)
 if k:match("PHONE_MODEL") or k:match("ENTITY_MODEL") then return "0xABC" end
 if k:match("ATTACHED_TO") then return 3 end
 if k:match("DOES_ENTITY_EXIST") then return true end
 if k:match("GET_ENTITY_RENDER_TARGET_ID") then return active end
 if k:match("_ALLOCATE_RENDER_TARGET") then allocated=allocated+1 return 90 end
 if k:match("GET_DEFAULT_SCRIPT") then return 1 end
 if k:match("SET_TEXT_RENDER_ID") then render=p return end
 if k:match("UPDATE_RENDER_TARGET") then active=b return 1 end
 if k:match("DEALLOCATE") then assert(active==12) allocated=allocated-1 return end
 return old(k,s,p,a,b,...)
end
function verifyScreen(a)
 local S=require("vicebnb_screen")
 assert(active==90 and render==1 and allocated==1 and calls>0)
 assert(S.close() and active==12 and allocated==0)
 failDraw=true
 assert(not pcall(S.frame,a,.016))
 assert(render==1 and S.close() and allocated==0)
 print("Screen restoration passed")
end
