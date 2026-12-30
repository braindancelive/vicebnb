#pragma once
#include "bridge.hpp"
#include <filesystem>
#include <fstream>
namespace bridge {
namespace fs=std::filesystem;
inline bool read(const fs::path& p,string& s){
 auto n=fs::file_size(p);if(n>4194304)return false;
 ifstream in(p,ios::binary);s.resize(n);
 return in.read(s.data(),n)&&in.peek()==EOF;
}
inline bool living(fs::path bin,vector<Home>& out,bool& installed){
 fs::path base;
 for(auto d:{bin/"plugins"/"ViceLiving",bin/"mods"/"ViceLiving",bin.parent_path()/"mods"/"ViceLiving"}){
  if(!fs::exists(d/"homes.txt"))continue;
  if(!base.empty())return false;
  base=d;
 }
 installed=!base.empty();
 if(!installed)return true;
 string marker,after,data,ini;
 auto active=base/"worlds"/"active.txt";
 if(fs::exists(active)&&!read(active,marker))return false;
 auto id=trim(marker);
 if(!world(id))return false;
 auto save=(id.empty()?base:base/"worlds"/id)/"homes.ini";
 if(!fs::exists(save)){installed=false;return true;}
 if(!read(save,ini)||!read(base/"homes.txt",data))return false;
 if(fs::exists(active)&&!read(active,after))return false;
 return marker==after&&parse(data,ini,out);
}
}
