#pragma once
#include <ctime>
#include <cstdint>
// VI Interiors SDK v4+. Never change doors or globally hide markers.
namespace stays {
static vise_handle_t listener{};
static constexpr char request[]="vicebnb.privacy.v3";
static constexpr char report[]="vicebnb.rooms.v3";
static constexpr const char* names[]={
 "int_home_lo_spl_01_rural_motel_01",
 "int_home_tw3_10_motel_02",
 "int_home_tw3_10_motel_03",
 "int_home_tw3_06_trailer_056",
 "int_home_tw3_08_trailer_42",
 "int_home_tw7_08_fishhouse",
 "int_home_ss_27_house_03a",
 "int_bayou_house",
 "int_farmhouse",
 "int_home_ky_29b_smallhouse_01",
 "int_home_ky_29b_smallhouse_02",
 "int_home_ky_33_floating_04",
 "int_home_ky_34_05",
 "int_home_ky_34_07b",
 "int_home_ky_34_08",
 "int_home_ky_34_trailer_04",
 "int_home_ky_40_stilthouse_01",
 "int_home_ky_49_trailer_02",
 "int_home_sn_07_01",
 "int_home_sn_07_05",
 "int_home_sn_12_10",
 "int_home_sn_14_01",
 "int_home_sn_14_04",
 "int_home_sn_17_04",
 "int_home_tw10_06_02",
 "int_home_tw10_07b_04",
 "int_home_tw10_07b_05",
 "int_home_tw10_07b_08",
 "int_home_tw10_07c_01",
 "int_home_tw10_07c_11",
 "int_home_tw10_08b_01",
 "int_home_tw10_08b_02",
 "int_home_tw10_08b_04",
 "int_home_tw10_08d_cabin_01",
 "int_home_tw10_10_04",
 "int_home_tw10_10b_14",
 "int_home_tw10_10d_07",
 "int_orchard_house",
 "int_sn17_house",
 "int_home_ky_24_building_08",
 "int_home_ky_27_build_17",
 "int_home_ky_27b_build_05",
 "int_home_ky_27b_build_12",
 "int_home_ky_27b_house_13",
 "int_home_ky_27b_housestilt_03",
 "int_home_ky_27b_housestilt_031",
 "int_home_ky_29_house01",
 "int_home_ky_29b_bd_shell",
 "int_home_ky_32_build_02",
 "int_home_ky_32_build_04",
 "int_home_ky_32b_build_00",
 "int_home_ky_32b_build_01",
 "int_home_ky_32b_build_03",
 "int_home_ky_33_floating_05",
 "int_home_ky_33_floating_house_01",
 "int_home_ky_33_floating_house_02",
 "int_home_ky_34_house_03",
 "int_home_ky_34_trailer_03",
 "int_home_ky_34_trailer_yellow",
 "int_home_ky_35_builda_02",
 "int_home_ky_35_builda_05",
 "int_home_ky_35_buildb_00",
 "int_home_ky_35_buildb_01",
 "int_home_ky_35_buildb_02",
 "int_home_ky_35_buildb_04",
 "int_home_ky_36_02",
 "int_home_ky_37_structures_00",
 "int_home_ky_37_structures_01",
 "int_home_ky_37_structures_03",
 "int_home_ky_37_structures_11",
 "int_home_ky_37_structures_13",
 "int_home_ky_37_trailer11b",
 "int_home_ky_38_01",
 "int_home_ky_38_02",
 "int_home_ky_40_03",
 "int_home_ky_40_build_01",
 "int_home_ky_40_house_02",
 "int_home_ky_40_structure_01",
 "int_home_ky_41_house_02",
 "int_home_ky_45_build_01",
 "int_home_ky_45_house_green003",
 "int_home_ky_45_structure_01",
 "int_home_ky_45_structure_10",
 "int_home_ky_47_build_01",
 "int_home_ky_47_build_03",
 "int_home_ky_49_build_04",
 "int_home_ky_49_build_07",
 "int_home_ky_51_build_02",
 "int_home_ky_51_house01",
 "int_home_lo_afm_021",
 "int_home_lo_afm_02_mmfarm",
 "int_home_lo_orc_01_citrus_01",
 "int_home_lo_orc_01_citrus_trailer_01",
 "int_home_lo_shc_01",
 "int_home_lo_slv_02_hc_cabin_01",
 "int_home_lo_spl_02_rural01",
 "int_home_ma_cfm_05_01",
 "int_home_ma_sfm_11_frm_02",
 "int_home_ma_sfm_14_frm",
 "int_home_nb_nrb_01_gs01",
 "int_home_nb_tpk_0401",
 "int_home_sb_45_house_02a",
 "int_home_sb_45_house_04",
 "int_home_sb_45_house_06",
 "int_home_sb_45_house_08",
 "int_home_sb_45_house_13",
 "int_home_sn_07_03",
 "int_home_sn_07_06",
 "int_home_sn_10_01",
 "int_home_sn_12_01",
 "int_home_sn_12_03",
 "int_home_sn_13_trailer_25",
 "int_home_sn_13_trailer_27",
 "int_home_sn_15_03",
 "int_home_sn_38_house_010",
 "int_home_ss_20_house_04",
 "int_home_ss_20_house_05",
 "int_home_ss_20_house_07",
 "int_home_ss_20_house_08",
 "int_home_ss_20_house_11",
 "int_home_ss_22_blue_pitched_house",
 "int_home_ss_25_sklhouse",
 "int_home_ss_27_house_03b",
 "int_home_ss_34_house_b",
 "int_home_ss_34_house_d",
 "int_home_ss_40_trailer21",
 "int_home_ss_63_house_03",
 "int_home_ss_63_house_08",
 "int_home_tr_abi_02_house5a",
 "int_home_tr_abi_02_house7a",
 "int_home_tw10_02b_05",
 "int_home_tw10_02c_08",
 "int_home_tw10_07b_07",
 "int_home_tw10_07b_house_010",
 "int_home_tw10_07c_09",
 "int_home_tw10_10_house_06",
 "int_home_tw2_05_05",
 "int_home_tw2_05_09",
 "int_home_tw2_08_04",
 "int_home_tw2_22_02",
 "int_home_tw3_06_house_27b",
 "int_home_tw3_07_04a",
 "int_home_tw3_07_house_27",
 "int_home_tw3_07_trailer_04",
 "int_home_tw3_08_03",
 "int_home_tw3_08_47",
 "int_home_tw3_08_trailer_13",
 "int_home_tw3_08_trailer_38",
 "int_home_tw3_13_house_5",
 "int_home_tw3_13_house_6",
 "int_home_tw3_15_14",
 "int_home_tw4_26_13",
 "int_home_tw4_27_04",
 "int_home_tw4_27_11",
 "int_home_tw4_30",
 "int_home_tw4_30_04_house",
 "int_home_tw4_30_07",
 "int_home_tw4_31_04b",
 "int_home_tw5_07_house_a",
 "int_home_tw5_12_a",
 "int_home_tw5_14_lrghouse_02",
 "int_home_tw5_14_lrghouse_03",
 "int_home_tw7_09_07",
 "int_home_tw7_14_03",
 "int_home_tw7_15_shack",
 "int_home_tw7_19_01",
 "int_home_tw7_24_01",
 "int_home_tw7_24_02",
 "int_home_tw7_26_house_13",
 "int_home_tw7_27_05",
 "int_home_tw7_27_06",
 "int_home_tw7_27_08",
 "int_home_tw7_27_10",
 "int_home_tw7_27_11",
 "int_home_tw7_27_19",
 "int_home_tw7_27_20",
 "int_home_tw7_27_21",
 "int_home_tw7_27_house_15",
 "int_home_tw7_27_house_17"
};
static constexpr int roomCount=sizeof(names)/sizeof(names[0]);
static int wanted=0,held=0;
static ULONGLONG until=0;
static void VISE_CALL receive(void*,vise_str_view_t,vise_str_view_t data){
 if(!data.data || data.len<3 || data.len>5 || data.data[0]!='"' || data.data[data.len-1]!='"')return;
 int n=0;
 for(size_t i=1;i+1<data.len;++i){
    char c=data.data[i];
    if(c<'0'||c>'9')return;
    n=n*10+c-'0';
 }
 if(n<=roomCount){wanted=n; until=GetTickCount64()+5000;}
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
 char data[roomCount+32];
 int len=snprintf(data,sizeof data,"\"%lld,%s\"",(long long)std::time(nullptr),state);
 if(len<=0 || (size_t)len>=sizeof data)return;
 host->emit_event(host->ctx,{report,sizeof(report)-1},{data,(size_t)len},0);
}
}
