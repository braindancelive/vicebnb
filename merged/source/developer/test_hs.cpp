#include "homestead.hpp"
#include <cassert>
#include <fstream>
using namespace std;
string readfile(const char* p){ifstream f(p,ios::binary);return string(istreambuf_iterator<char>(f),{});}
int main(int argc,char** argv){
 string root="test",out,o="# homestead owned 1: time, key, price, name\n123\t91385dcd\t18000\tGrayson Trailer\n";
 string l="# homestead ledger 2: time, save set, key, item, price, paying inventory, event, transaction\n";
 for(auto e:{"asked to pay","paid","added"})l+="123\ttest\t91385dcd\t00000000\t18000\tffffffffc0000002\t"+string(e)+"\t\n";
 assert(hs::parse(o,l,root,out)&&out=="\"hs1;91385dcd,-1073741822,18000,123\"");
 assert(!hs::parse(o,l,"other",out));
 assert(!hs::parse(o,l.substr(0,l.find_last_of('\n',l.size()-2)+1),root,out));
 l.replace(l.rfind("0002"),4,"0003");assert(!hs::parse(o,l,root,out));
 if(argc==3){
  auto ledger=readfile(argv[2]);istringstream s(ledger);string row;getline(s,row);getline(s,row);
  assert(hs::parse(readfile(argv[1]),ledger,hs::fields(row)[1],out));
  assert(out.find("91385dcd,-1073741822,18000,")!=string::npos);
 }
}
