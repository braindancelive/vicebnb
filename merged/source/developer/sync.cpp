#define BNB_SYNC
#include "reader.cpp"
#include "bridge_io.hpp"
#include <iostream>
#ifdef _WIN32
#include <windows.h>
#endif
using namespace bridge;
int syncOffers(fs::path base,bool apply,bool undo){
 auto data=base/"data",bin=base/"bin",file=data/"homestead-offers.tsv",stamp=data/"vicebnb-generated.txt";
 if(!fs::is_directory(data)||!fs::is_directory(bin))return 2;
 string previous,ours;
 if(fs::exists(file)&&(!read(file,previous)||!fs::exists(stamp)||!read(stamp,ours)||previous!=ours)){
  cerr<<"Existing custom offers left untouched.\n";return 3;
 }
 if(undo){
  if(fs::exists(stamp)&&fs::exists(file)&&!previous.empty()){fs::remove(file);fs::remove(stamp);}
  return 0;
 }
 vector<Home> homes;bool installed=false;
 if(!living(bin,homes,installed)){cerr<<"Vice Living unavailable. No changes.\n";return 4;}
 set<string> keys;
 for(auto& h:homes){
  cout<<h.label<<(h.rented?" (rented)":" (owned)")<<(h.key.empty()?" - no match":" - matched")<<"\n";
  if(!h.key.empty())keys.insert(h.key);
 }
 auto ll=bin/"scripts"/".data"/"tc_estates.json";
 if(fs::exists(ll)){
  string json;char output[1024]={};
  if(!read(ll,json)||json.size()>65536||!snapshot(json.data(),output))return 5;
  for(auto& a:sites)if(a.ll&&string(output).find(";"+to_string(a.ll)+",")!=string::npos)keys.insert(a.key);
 }else if(!installed)return 6;
 for(auto& a:sites)if(keys.count(a.key))cout<<"Hide offer: "<<a.label<<"\n";
 if(!apply||(!fs::exists(file)&&keys.empty()))return 0;
 string content=offers(keys);
 if(previous==content)return 0;
 auto temp=data/"vicebnb-offers.tmp";
 if(fs::exists(temp)||fs::is_symlink(temp)||fs::is_symlink(stamp)||fs::is_symlink(file))return 7;
 {ofstream f(temp,ios::binary);f<<content;f.close();if(!f)return 8;}
 if(fs::exists(file)){string now;if(previous.empty()||!read(file,now)||now!=previous)return 9;}
 else if(!previous.empty())return 9;
 fs::rename(temp,file);
 {ofstream f(stamp,ios::binary);f<<content;f.close();if(!f)return 10;}
 return 0;
}
#ifndef TEST_SYNC
int main(int argc,char** argv){
 try{
 if(argc<2||argc>3){cerr<<"ViceBnBSync LARP-folder [--apply|--undo] (close game first)\n";return 1;}
 string mode=argc==3?argv[2]:"";
 if(argc==3&&mode!="--apply"&&mode!="--undo")return 1;
 if(argc==2){
  int result=syncOffers(fs::path(argv[1]),false,false);
  if(result){cerr<<"Unable to preview ("<<result<<"). Press Enter.";string line;getline(cin,line);return result;}
  cout<<"With the game closed, type APPLY to update Homestead offers or press Enter to cancel: ";
  string answer;getline(cin,answer);if(answer!="APPLY")return 0;
  mode="--apply";
 }
 int result=syncOffers(fs::path(argv[1]),mode=="--apply",mode=="--undo");
 if(argc==2){cout<<"Result "<<result<<" (0 = success). Press Enter.";string line;getline(cin,line);}
 return result;
 }catch(const exception& e){cerr<<e.what()<<"\n";return 11;}
}
#endif
