#pragma once
#include <string>
#include <sstream>
#include <map>
#include <set>
#include <vector>
#include <cmath>
#include <cstdlib>
namespace bridge {
using namespace std;
struct Address {string key,label;int ll;double x,y,z;};
inline const Address sites[]={
{"4c4e5260","10th Ave Apartment",13,-1001.5,1070.5,6.1},
{"fdbe4eb2","9th Ave House",14,-778.7,1470.7,4.0},
{"7dbeff7e","Capri Mansion",15,-6661.0,-263.7,5.7},
{"d320f240","Star Island Mansion",16,595.1,378.9,4.8},
{"b577b050","Leaf Links Mansion",17,537.4,2288.2,4.3},
{"73d16432","Belville House",18,-1444.0,2986.4,15.2},
{"a3291a6f","Lake Bonner House",19,-15.9,3507.9,3.7},
{"0ce641d5","Salton House",20,-1355.2,-727.7,3.6},
{"d12694f8","Hamlet Cottage",21,-2668.8,-3226.7,6.7},
{"7260b9a4","Lake Tallaloko Cabin",22,-1958.5,7047.4,44.8},
{"3bd46e8b","Watson Lake House",23,-4578.9,-2939.8,6.3},
{"bf423ee1","Kelly County House",24,-2585.3,4244.0,23.2},
{"28f9b969","Southside House",25,-1874.5,-2074.7,5.8},
{"7778f46e","Vespucci Mansion",0,497.0,1214.0,2.9},
{"5cdf19a0","Peacock Bay Houseboat",0,-780.2,-1972.6,2.2},
{"41b30a9c","Waning Sands Trailer",0,-916.5,4019.7,29.3},
{"255caea2","Ocean Beach Condo",0,1484.2,1173.3,15.9},
{"d59b8dd5","Capri House",0,-7075.5,442.5,6.3},
{"91385dcd","Grayson Trailer",0,-5625.1,6302.0,88.4},
{"7b9a700e","Stilt House",0,80.4,-3046.3,5.8},
{"ed2a5a17","Capri Bungalow",0,-6642.2,75.6,9.3},
{"ddd750ea","Swamp Cabin",0,-3956.7,-4101.5,3.3},
{"44343283","Pegassi Penthouse",0,-13.5,-954.7,184.2},
{"abaa5c67","Y Hotel",0,1999.6,1585.0,25.8},
{"a672b0b2","Kelly County Bungalow",0,-2684.7,4305.5,23.1},
{"c62a382d","Key Lento Cottage",0,-2855.8,-6243.1,6.2},
};
inline string trim(string s){
 auto a=s.find_first_not_of(" \t\r\n");
 return a==string::npos?"":s.substr(a,s.find_last_not_of(" \t\r\n")-a+1);
}
inline bool world(string s){return s.empty()||(s.size()==8&&s.find_first_not_of("0123456789abcdef")==string::npos);}
inline bool number(string s,double& v){
 char* end=nullptr;v=strtod(s.c_str(),&end);
 return end!=s.c_str()&&!*end&&isfinite(v);
}
struct Home {string key,label;bool rented;};
inline bool parse(string catalog,string ini,vector<Home>& out){
 if(catalog.empty()||ini.empty()||ini.back()!='\n'||ini.find('\0')!=string::npos)return false;
 map<string,string> flags;string line;
 istringstream state(ini);
 while(getline(state,line)){
  line=trim(line);if(line.empty()||line[0]=='#'||line[0]==';'||line.rfind("Vice Living:",0)==0)continue;
  auto p=line.find('=');if(p==string::npos)return false;
  auto k=trim(line.substr(0,p)),v=trim(line.substr(p+1));
  if(k.rfind("own.",0)&&k.rfind("rent.",0)&&k.rfind("test.",0))continue;
  if((!v.empty()&&v!="0"&&v!="1")||!flags.emplace(k,v).second)return false;
 }
 istringstream data(catalog);
 map<string,Home> all;map<string,int> counts;
 while(getline(data,line)){
  line=trim(line);if(line.empty()||line[0]=='#')continue;
  istringstream row(line);vector<string> f;string cell;
  while(getline(row,cell,'|'))f.push_back(trim(cell));
  if(f.size()<16||f[0].empty()||all.count(f[0]))return false;
  double x,y,z;
  if(!number(f[5],x)||!number(f[6],y)||!number(f[7],z))return false;
  string key;
  for(auto& a:sites){
   double dx=x-a.x,dy=y-a.y;
   if(dx*dx+dy*dy<=4&&abs(z-a.z)<=2){
    if(!key.empty())return false;
    key=a.key;counts[key]++;
   }
  }
  string name;
  for(unsigned char c:f[2])if(c>=32&&c<127&&c!=';'&&c!=','&&c!='"'&&c!='\\'&&name.size()<38)name+=c;
  all[f[0]]={key,name.empty()?"Vice Living home":name,flags["rent."+f[0]]=="1"};
 }
 if(all.empty())return false;
 out.clear();
 for(auto& [k,v]:flags)if(k.rfind("own.",0)==0&&v=="1"){
  auto id=k.substr(4);if(flags["test."+id]=="1")continue;
  if(!all.count(id))return false;
  auto h=all[id];if(counts[h.key]!=1)h.key.clear();out.push_back(h);
 }
 return true;
}
inline string payload(const vector<Home>& homes){
 string s="\"vl1";
 for(auto& h:homes)s+=";"+h.key+","+(h.rented?"1":"0")+","+h.label;
 return s+"\"";
}
inline string offers(const set<string>& keys){
 string s="# homestead offers 1\n";for(auto& k:keys)s+=k+"\t0\n";return s+"# end\n";
}
}
