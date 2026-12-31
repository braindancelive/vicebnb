#pragma once
#include <ctime>
#include <cstdint>
// VI Interiors SDK v4+. Never change doors or globally hide markers.
namespace stays {
static vise_handle_t listener{};
static constexpr char request[]="vicebnb.privacy.v2";
static constexpr char report[]="vicebnb.rooms.v2";
static constexpr const char* names[]={
 "int_home_lo_spl_01_rural_motel_01","int_home_tw3_10_motel_02","int_home_tw3_10_motel_03",
 "int_home_tw3_06_trailer_056","int_home_tw3_08_trailer_42",
 "int_home_tw7_08_fishhouse","int_home_ss_27_house_03a"
};
static constexpr int roomCount=sizeof(names)/sizeof(names[0]);
static int wanted=0,held=0;
static ULONGLONG until=0;
static void VISE_CALL receive(void*,vise_str_view_t,vise_str_view_t data){
 if(data.len!=3 || !data.data || data.data[0]!='"' || data.data[2]!='"')return;
 int n=data.data[1]-'0';
 if(n>=0 && n<=roomCount){wanted=n; until=GetTickCount64()+5000;}
}
static void poll(bool closing=false){
 if(closing || GetTickCount64()>until) wanted=0;
 char state[roomCount+1]={};
 memset(state,'-',roomCount);
 HMODULE m=nullptr;
 if(GetModuleHandleExW(0,L"addon-packs.asi",&m)){
    using Zero=int(WINAPI*)();
    using One=int(WINAPI*)(int);
    using Away=int(WINAPI*)(int,int);
    using Name=int(WINAPI*)(int,char*,int);
    using People=int(WINAPI*)(int,void*,int);
    auto api=(Zero)GetProcAddress(m,"ViInteriorsApi");
    auto count=(Zero)GetProcAddress(m,"ViInteriorCount");
    auto name=(Name)GetProcAddress(m,"ViInteriorName");
    auto locked=(One)GetProcAddress(m,"ViInteriorLocked");
    auto away=(Away)GetProcAddress(m,"ViInteriorPeopleAway");
    auto people=(People)GetProcAddress(m,"ViInteriorPeople");
    auto inside=(Zero)GetProcAddress(m,"ViPlayerInterior");
    if(api && count && name && locked && away && people && inside && api()>=4){
        int ids[roomCount];
        for(auto& id:ids)id=-1;
        int total=count();
        for(int i=0;i<total && total<=4096;i++){
            char id[128]={};
            int len=name(i,id,sizeof id);
            if(len<0 || len>=127) continue;
            for(int j=0;j<roomCount;j++)if(!strcmp(id,names[j]))ids[j]=i;
        }
        if(held && held!=wanted){
            int index=ids[held-1];
            if(index>=0 && away(index,0))held=0;
        }
        int current=inside();
        for(int j=0;j<roomCount;j++){
            int index=ids[j];
            if(index<0)continue;
            uint64_t ped[2]={};
            if(locked(index)){state[j]='L';continue;}
            if(people(index,ped,1)!=0 || (current==index && held!=j+1)){state[j]='B';continue;}
            state[j]='O';
            if(wanted==j+1 && (!held || held==wanted) && away(index,1)){
                held=wanted;
                state[j]='P';
            }
        }
    }
    FreeLibrary(m);
 }else held=0;
 if(closing)return;
 char data[80];
 int len=snprintf(data,sizeof data,"\"%lld,%s\"",(long long)std::time(nullptr),state);
 host->emit_event(host->ctx,{report,sizeof(report)-1},{data,(size_t)len},0);
}
}
