#define TEST_SYNC
#include "sync.cpp"
#include <cassert>
#include <chrono>
int main(){
 string row="a|home|Grayson|A|B|-5625|6302|88|0|0|0|0|1|50|999|trailer\n";
 string ini="Vice Living: own.<id>=1\nown.a=1\nrent.a=1\n";
 vector<Home> h;
 assert(parse(row,ini,h)&&payload(h)=="\"vl1;91385dcd,1,Grayson\"");
 assert(parse(row,ini+"test.a=1\n",h)&&h.empty());
 assert(!parse(row,ini+"own.a=0\n",h));
 assert(parse(row+"b"+row,ini,h)&&h.front().key.empty());
 assert(!world("../x")&&world("a0bc0123"));
 auto b=fs::temp_directory_path()/("vb-test-"+to_string(chrono::steady_clock::now().time_since_epoch().count()));
 assert(fs::create_directory(b));
 auto v=b/"bin/plugins/ViceLiving",d=b/"data",l=b/"bin/scripts/.data",w=v/"worlds/abcdef01";
 fs::create_directories(w);fs::create_directories(d);fs::create_directories(l);
 ofstream(v/"homes.txt")<<row;
 ofstream(v/"worlds/active.txt")<<"abcdef01\n";
 ofstream(w/"homes.ini")<<ini;
 ofstream(l/"tc_estates.json")<<R"({"estate_v1":"v2;H,13;R,site_13,-9,10000"})";
 auto f=d/"homestead-offers.tsv";string s;
 assert(!syncOffers(b,false,false)&&!fs::exists(f));
 assert(!syncOffers(b,true,false)&&read(f,s)&&s==offers({"91385dcd","4c4e5260"}));
 ofstream(w/"homes.ini")<<"own.a=0\n";
 assert(!syncOffers(b,true,false)&&read(f,s)&&s==offers({"4c4e5260"}));
 assert(!syncOffers(b,false,true)&&!fs::exists(f));
 ofstream(f)<<"custom";
 assert(syncOffers(b,true,false)==3&&syncOffers(b,false,true)==3&&read(f,s)&&s=="custom");
 fs::remove_all(b);
}
