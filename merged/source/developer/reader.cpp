#include <string.h>
#include <stdio.h>
#include <stdlib.h>
// Only forward residence receipt rows from an unescaped RC6 ledger.
static bool snapshot(char* json,char* output){
    char* s=strstr(json,"\"estate_v1\"");
    if(!s || strstr(s+11,"\"estate_v1\""))return false;
    s+=11;s+=strspn(s," \r\n\t");if(*s!=':')return false;
    ++s;s+=strspn(s," \r\n\t");
    if(strncmp(s,"\"v2",3)||(s[3]!=';'&&s[3]!='"'))return false;
    auto end=strchr(s+3,'"');if(!end)return false;
    *end=0;
    bool home[26]={},receipt[26]={};
    strcpy(output,"\"v2");
    for(char* row=strtok(s+3,";");row;row=strtok(nullptr,";")){
        bool h=!strncmp(row,"H,",2),r=!strncmp(row,"R,site_",7);
        if(!h&&!r)continue;
        char* next=nullptr;
        long id=strtol(row+(h?2:7),&next,10);
        if(id<13||id>25)continue;
        if(*next && *next!=',')return false;
        if(h){if(home[id])return false;home[id]=true;continue;}
        if(!home[id]||receipt[id]||strlen(row)>48||strspn(row+7,"0123456789,-")!=strlen(row+7))return false;
        receipt[id]=true;strcat(output,";");strcat(output,row+7);
    }
    strcat(output,"\"");return true;
}
#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include "vise.h"
static const vise_host_api_v1* host;
static vise_handle_t subscription;
static wchar_t file[MAX_PATH];
static char bytes[65537];
static ULONGLONG nextRead;
static void VISE_CALL update(void*,double){
    auto now=GetTickCount64();if(now<nextRead)return;nextRead=now+1000;
    char data[1024]={};
    HANDLE f=CreateFileW(file,GENERIC_READ,FILE_SHARE_READ|FILE_SHARE_WRITE|FILE_SHARE_DELETE,nullptr,OPEN_EXISTING,FILE_ATTRIBUTE_NORMAL,nullptr);
    bool ok=false;
    if(f!=INVALID_HANDLE_VALUE){
        DWORD n=0;
        if(ReadFile(f,bytes,sizeof(bytes),&n,nullptr)&&n&&n<sizeof(bytes)){
            bytes[n]=0;ok=snapshot(bytes,data);
        }
        CloseHandle(f);
    }
    if(!ok)strcpy(data,"\"offline\"");
    constexpr char event[]="vicebnb.deeds.v1";
    host->emit_event(host->ctx,{event,sizeof(event)-1},{data,(uint32_t)strlen(data)},0);
}
VISE_PLUGIN_ENTRY(const vise_host_api_v1* h,vise_plugin_info_v1* info){
    if(!h||!info||h->abi_major!=VISE_ABI_MAJOR||h->size<offsetof(vise_host_api_v1,emit_event)+sizeof(h->emit_event)||!h->emit_event||!h->register_tick||!h->unregister_tick)return VISE_ERR_NOT_SUPPORTED;
    auto n=GetModuleFileNameW(nullptr,file,MAX_PATH);
    if(!n||n>=MAX_PATH-48)return VISE_ERR_NOT_SUPPORTED;
    auto slash=wcsrchr(file,L'\\');if(!slash)return VISE_ERR_NOT_SUPPORTED;
    wcscpy(slash+1,L"scripts\\.data\\tc_estates.json");
    *info={sizeof(*info),VISE_ABI_MAJOR,VISE_ABI_MINOR,{"ViceBnBReader",13},{"0.2.0",5},{"braindancelive",14}};
    host=h;nextRead=0;return h->register_tick(h->ctx,update,nullptr,&subscription);
}
VISE_PLUGIN_SHUTDOWN(const vise_host_api_v1* h){
    if(subscription.id)h->unregister_tick(h->ctx,subscription);
    subscription={};host=nullptr;
}
#endif
