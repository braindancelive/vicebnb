#include "reader.cpp"
#include <cassert>
int main(){
 char a[1024],s[]=R"({"other":"abc","estate_v1":"v2;H,12;H,13,1,2,3,4;R,site_13,-9,10000;C,13,abcd;H,25;R,site_25,1,15000"})";
 assert(snapshot(s,a)&&!strcmp(a,"\"v2;13,-9,10000;25,1,15000\""));
 char b[]=R"({"estate_v1":"pending|a|b"})", c[]=R"({"estate_v1":"v2;R,site_13,1,500"})";
 assert(!snapshot(b,a)&&!snapshot(c,a));
}
