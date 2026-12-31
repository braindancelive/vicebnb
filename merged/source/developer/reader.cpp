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
#if defined(_WIN32) && !defined(BNB_SYNC)
#define WIN32_LEAN_AND_MEAN
#include "homestead.hpp"
#include "bridge_io.hpp"
#include <windows.h>
#include "vise.h"
static const vise_host_api_v1* host;
static vise_handle_t subscription;
#include "stays.hpp"
static wchar_t file[MAX_PATH];
static char bytes[65537];
static ULONGLONG nextRead;
static std::wstring folder;
static std::string root;
static bool readHS(const wchar_t* name,std::string& value){
 auto path=folder+name;
 HANDLE f=CreateFileW(path.c_str(),GENERIC_READ,FILE_SHARE_READ,nullptr,OPEN_EXISTING,FILE_ATTRIBUTE_NORMAL,nullptr);
 if(f==INVALID_HANDLE_VALUE)return false;
 LARGE_INTEGER size{};DWORD n=0;
 bool ok=GetFileSizeEx(f,&size)&&size.QuadPart>0&&size.QuadPart<=4194304;
 if(ok){value.resize((size_t)size.QuadPart);ok=ReadFile(f,value.data(),(DWORD)value.size(),&n,nullptr)&&n==value.size();}
 CloseHandle(f);return ok;
}
static void sendVL(){
 std::string data="\"offline\"";
 try{
  bool installed=false;
  std::vector<bridge::Home> homes;
  if(bridge::living(std::filesystem::path(file).parent_path().parent_path().parent_path(),homes,installed))
    data=installed?bridge::payload(homes):"\"absent\"";
 }catch(...){}
 constexpr char event[]="vicebnb.living.v1";
 host->emit_event(host->ctx,{event,sizeof(event)-1},{data.c_str(),data.size()},0);
}
static void sendHS(){
 if(root.empty())return;
 std::string a,b,c,data;
 if(!readHS(L"homestead-owned.tsv",a)||!readHS(L"homestead-ledger.tsv",b)||!readHS(L"homestead-owned.tsv",c)||a!=c||!hs::parse(a,b,root,data))
    data="\"offline\"";
 constexpr char event[]="vicebnb.homes.v1";
 host->emit_event(host->ctx,{event,sizeof(event)-1},{data.c_str(),data.size()},0);
}
static void VISE_CALL update(void*,double){
    auto now=GetTickCount64();if(now<nextRead)return;nextRead=now+1000;
    if(stays::listener.id)stays::poll();
    sendVL();
    try { sendHS(); } catch (...) { return; }
    char data[1024]={};
    HANDLE f=CreateFileW(file,GENERIC_READ,FILE_SHARE_READ|FILE_SHARE_WRITE|FILE_SHARE_DELETE,nullptr,OPEN_EXISTING,FILE_ATTRIBUTE_NORMAL,nullptr);
    bool ok=false;
    if(f==INVALID_HANDLE_VALUE && GetLastError()==ERROR_FILE_NOT_FOUND){strcpy(data,"\"v2\"");ok=true;}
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
    std::wstring dir(file,slash-file);
    if(dir.size()>4 && !_wcsicmp(dir.c_str()+dir.size()-4,L"\\bin")){
        folder=dir.substr(0,dir.size()-4)+L"\\data";
        char path[MAX_PATH*4];
        if(WideCharToMultiByte(CP_UTF8,0,folder.c_str(),-1,path,sizeof(path),nullptr,nullptr))root=path;
        folder+=L"\\";
    }
    wcscpy(slash+1,L"scripts\\.data\\tc_estates.json");
    *info={sizeof(*info),VISE_ABI_MAJOR,VISE_ABI_MINOR,{"ViceBnBReader",13},{"0.6.0",5},{"braindancelive",14}};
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
#endif

