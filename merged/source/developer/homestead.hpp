#pragma once
#include <string>
#include <map>
#include <vector>
#include <cstdint>
#include <sstream>
namespace hs {
using namespace std;
struct Receipt { string time,price; string payer; int step=0; };
inline vector<string> fields(const string& s){
 vector<string> f;
 size_t a=0;
 for(;;){auto b=s.find('\t',a);f.push_back(s.substr(a,b-a));if(b==string::npos)return f;a=b+1;}
}
inline bool digits(const string& s){return !s.empty()&&s.size()<=10&&s.find_first_not_of("0123456789")==string::npos;}
inline bool parse(const string& owned,const string& ledger,const string& folder,string& out){
 if(owned.empty()||ledger.empty()||owned.back()!='\n'||ledger.back()!='\n')return false;
 map<string,Receipt> homes;
 for(int k=0;k<2;k++){
  istringstream stream(k?ledger:owned);
  string line;
  bool first=true;
  while(getline(stream,line)){
   if(!line.empty()&&line.back()=='\r')line.pop_back();
   if(first){
    if(line!=(k?"# homestead ledger 2: time, save set, key, item, price, paying inventory, event, transaction":"# homestead owned 1: time, key, price, name"))return false;
    first=false;continue;
   }
   if(line.find('\0')!=string::npos)return false;
   auto f=fields(line);
   if(!k){
    if(line.rfind("# retired\t",0)==0||line.rfind("# credit\t",0)==0)return false;
    if(f.size()!=4||!digits(f[0])||!digits(f[2])||f[1].size()!=8||f[1].find_first_not_of("0123456789abcdef")!=string::npos||homes.count(f[1]))return false;
    homes[f[1]]={f[0],f[2]};
   }else{
    if(f.size()!=8)return false;
    if(f[3]!="00000000"||!homes.count(f[2]))continue;
    auto& r=homes[f[2]];
    if(f[0]!=r.time){if(digits(f[0])&&strtoull(f[0].c_str(),nullptr,10)<strtoull(r.time.c_str(),nullptr,10))continue;return false;}
    if(f[1]!=folder||r.price!=f[4]||(!r.payer.empty()&&r.payer!=f[5]))return false;
    if(f[5]!="ffffffffc0000002"&&f[5]!="ffffffffc0000003")return false;
    const char* events[]={"asked to pay","paid","added"};
    if(r.step>=3||f[6]!=events[r.step])return false;
    r.payer=f[5];r.step++;
   }
  }
 }
 out="\"hs1";
 for(auto& e:homes){
  auto& r=e.second;
  if(r.step!=3)return false;
  out+=";"+e.first+","+(r.payer.back()=='2'?"-1073741822":"-1073741821")+","+r.price+","+r.time;
 }
 out+="\"";
 return out.size()<4000;
}
}
