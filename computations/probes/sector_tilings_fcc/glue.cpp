// all orientable gluings of nT tetrahedra + nO octahedra in which every edge has angle 360: T=60,O=90. mode 1: every edge exactly 3T+2O
#include <bits/stdc++.h>
using namespace std;
int nT,nO,mode;long limit_;
struct F{int tile;int e[3];int v[3];int isO;}; // edge i from v[i] to v[i+1], oriented outward
vector<F> f; int nE; vector<int> mate,rot_;
// chain ends: side = 3*face+i ; other[side]=other end; chain data on ends; dir: whether the end's edge direction agrees with other end's
vector<int> oth,t_,o_,par_; long nodes=0,sols=0; map<string,long> hist; map<string,vector<array<int,3>>> ex;
vector<pair<int,int>> closed;
bool okc(int t,int o){ if(mode) return t==3&&o==2; return 2*t+3*o==12;}
bool okp(int t,int o){ if(mode) return t<=3&&o<=2; int r=12-2*t-3*o; return r!=1&&r>=0;}
void rec(){
  nodes++; if(sols>=limit_) return;
  int best=-1,ba=-1; for(size_t k=0;k<f.size();k++) if(mate[k]<0){int a=0;for(int i=0;i<3;i++)a=max(a,2*t_[3*k+i]+3*o_[3*k+i]); if(a>ba){ba=a;best=k;}}
  if(best<0){ // connected?
    vector<int> c(nT+nO);iota(c.begin(),c.end(),0);function<int(int)> fd=[&](int x){return c[x]==x?x:c[x]=fd(c[x]);};
    for(size_t k=0;k<f.size();k++)c[fd(f[k].tile)]=fd(f[mate[k]].tile);
    for(int i=0;i<nT+nO;i++)if(fd(i)!=fd(0))return;
    auto cl=closed;sort(cl.begin(),cl.end());string s;for(auto&p:cl)s+=to_string(p.first)+"T"+to_string(p.second)+"O ";
    // cusps: identify vertices
    map<int,int> u;function<int(int)> g=[&](int x){if(!u.count(x))u[x]=x;return u[x]==x?x:u[x]=g(u[x]);};
    for(size_t k=0;k<f.size();k++){int m=mate[k];for(int i=0;i<3;i++){int j=((rot_[k]-i)%3+3)%3; /* edge i ~ edge j reversed: v[i]<->v[j+1] */ int a=g(f[k].v[i]),b=g(f[m].v[(j+1)%3]);u[a]=b;}}
    set<int> r;for(auto&p:u)r.insert(g(p.first)); s+="cusps "+to_string(r.size());
    sols++;hist[s]++; if(!ex.count(s)){for(size_t k=0;k<f.size();k++)if((int)k<mate[k])ex[s].push_back({(int)k,mate[k],rot_[k]});}
    return;}
  for(size_t m=0;m<f.size();m++) if((int)m!=best&&mate[m]<0) for(int r=0;r<3;r++){
    auto so=oth,st=t_,sO=o_,sp=par_;auto sc=closed;bool ok=true;
    for(int i=0;i<3&&ok;i++){int j=((r-i)%3+3)%3;int a=3*best+i,b=3*m+j; // identified with reversed direction
      if(oth[a]!=b && 2*t_[a]+3*o_[a]==12){ok=false;break;} if(oth[a]==b){ // closes: need par consistent
        if(par_[a]!=1||!okc(t_[a],o_[a])){ok=false;break;} closed.push_back({t_[a],o_[a]});
      } else {int x=oth[a],y=oth[b];int T=t_[a]+t_[b],O=o_[a]+o_[b]; if(!okp(T,O)||(2*T+3*O>12)){ok=false;break;}
        int p=(par_[a]+par_[b]+1)&1; oth[x]=y;oth[y]=x;t_[x]=t_[y]=T;o_[x]=o_[y]=O;par_[x]=par_[y]=p;}
    }
    if(ok){mate[best]=m;mate[m]=best;rot_[best]=r;rot_[m]=r;rec();mate[best]=mate[m]=-1;}
    oth=so;t_=st;o_=sO;par_=sp;closed=sc; if(sols>=limit_)return;
  }}
int main(int c,char**v){nT=atoi(v[1]);nO=atoi(v[2]);mode=atoi(v[3]);limit_=atol(v[4]);
  int vb=0;auto add=[&](vector<array<int,3>> fs,int nv,int tile,int isO){map<pair<int,int>,vector<int>> ed;for(auto&q:fs){F x;x.tile=tile;x.isO=isO;for(int i=0;i<3;i++)x.v[i]=vb+q[i];f.push_back(x);int k=f.size()-1;for(int i=0;i<3;i++){int a=q[i],b=q[(i+1)%3];ed[{min(a,b),max(a,b)}].push_back(3*k+i);}}
    oth.resize(3*f.size());t_.resize(3*f.size());o_.resize(3*f.size());par_.resize(3*f.size());
    for(auto&p:ed){assert(p.second.size()==2);int a=p.second[0],b=p.second[1];oth[a]=b;oth[b]=a;t_[a]=t_[b]=!isO;o_[a]=o_[b]=isO;par_[a]=par_[b]=1;}
    vb+=nv;};
  for(int i=0;i<nT;i++)add({{0,1,2},{0,3,1},{0,2,3},{1,3,2}},4,i,0);
  for(int i=0;i<nO;i++)add({{0,2,4},{2,1,4},{1,3,4},{3,0,4},{2,0,5},{1,2,5},{3,1,5},{0,3,5}},6,nT+i,1);
  mate.assign(f.size(),-1);rot_.assign(f.size(),0);rec();
  printf("nT=%d nO=%d mode=%d nodes=%ld labelled solutions=%ld\n",nT,nO,mode,nodes,sols);for(auto&p:hist)printf("  %s : %ld\n",p.first.c_str(),p.second);
  for(auto&p:ex){printf("ex %s:",p.first.c_str());for(auto&q:p.second)printf(" %d-%d:%d",q[0],q[1],q[2]);puts("");break;}
}
