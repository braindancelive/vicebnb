// VI Interiors guest stays only. All property providers live in ViceRE.
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdio.h>
#include <string.h>
#include "vise.h"
static const vise_host_api_v1* host;
static vise_handle_t subscription;
#include "stays.hpp"
static ULONGLONG nextRead;
static void VISE_CALL update(void*,double){
    auto now=GetTickCount64();
    if(now<nextRead)return;
    nextRead=now+1000;
    if(stays::listener.id)stays::poll();
}
VISE_PLUGIN_ENTRY(const vise_host_api_v1* h,vise_plugin_info_v1* info){
    if(!h||!info||h->abi_major!=VISE_ABI_MAJOR||h->size<offsetof(vise_host_api_v1,emit_event)+sizeof(h->emit_event)||!h->emit_event||!h->register_tick||!h->unregister_tick)return VISE_ERR_NOT_SUPPORTED;
    *info={sizeof(*info),VISE_ABI_MAJOR,VISE_ABI_MINOR,{"ViceBnBReader",13},{"0.8.0",5},{"braindancelive",14}};
    host=h;nextRead=0;auto status=h->register_tick(h->ctx,update,nullptr,&subscription);
    if(status==VISE_OK && h->subscribe_event && h->unsubscribe_event)
        h->subscribe_event(h->ctx,{stays::request,sizeof(stays::request)-1},stays::receive,nullptr,&stays::listener);
    return status;
}
VISE_PLUGIN_SHUTDOWN(const vise_host_api_v1* h){
    if(subscription.id)h->unregister_tick(h->ctx,subscription);
    if(stays::listener.id){h->unsubscribe_event(h->ctx,stays::listener);stays::listener={};stays::poll(true);}
    subscription={};host=nullptr;
}


