/* A nucleons on an n^3 FCC torus, last one at the origin (total momentum 0), one per site. psi[config][m].
   H/K = 12A - sum of hops - (V/K) sum over contacts of the pair matrix B. Units K. */
#include <stdlib.h>
#include <math.h>
#include <string.h>
static int n,N,A,m; static long M; static int *nb,*df,*ct; static double *B; static long pw[8]; double W3=0,W4=0;
static int id(int a,int b,int c){return ((a%n+n)%n)+n*((b%n+n)%n)+n*n*((c%n+n)%n);}
long setup(int n_,int A_,int m_,double*B_){int d[12][3]={{1,0,0},{0,1,0},{0,0,1},{1,-1,0},{1,0,-1},{0,1,-1}};
 for(int i=0;i<6;i++)for(int k=0;k<3;k++)d[i+6][k]=-d[i][k];
 n=n_;A=A_;m=m_;N=n*n*n;B=B_;nb=malloc(sizeof(int)*N*12);df=malloc(sizeof(int)*N*N);ct=calloc(N,sizeof(int));
 for(int x=0;x<N;x++)for(int k=0;k<12;k++)nb[x*12+k]=id(x%n+d[k][0],x/n%n+d[k][1],x/n/n+d[k][2]);
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)df[x*N+y]=id(x%n-y%n,x/n%n-y/n%n,x/n/n-y/n/n);
 for(int k=0;k<12;k++)ct[nb[k]]+=1;
 pw[0]=1;for(int i=1;i<8;i++)pw[i]=pw[i-1]*N; M=pw[A-1];return M;}
static inline int dec(long c,int*x){for(int i=0;i<A-1;i++){x[i]=c%N;c/=N;}x[A-1]=0;
 for(int i=0;i<A;i++)for(int j=0;j<i;j++)if(x[i]==x[j])return 0;return 1;}
void apply(double V,const double*p,double*r){
 #pragma omp parallel for schedule(static,4096)
 for(long c=0;c<M;c++){int x[8];double*o=r+c*m;if(!dec(c,x)){for(int a=0;a<m;a++)o[a]=0;continue;}
  const double*q=p+c*m;double s[16];for(int a=0;a<m;a++)s[a]=0;
  for(int i=0;i<A-1;i++)for(int k=0;k<12;k++){const double*z=p+(c+(nb[x[i]*12+k]-x[i])*pw[i])*m;for(int a=0;a<m;a++)s[a]+=z[a];}
  for(int k=0;k<12;k++){long e=0;for(int i=0;i<A-1;i++)e+=nb[x[i]*12+k]*pw[i];const double*z=p+e*m;for(int a=0;a<m;a++)s[a]+=z[a];}
  for(int a=0;a<m;a++)o[a]=12.0*A*q[a]-s[a];
  int t=0;for(int i=0;i<A;i++)for(int j=0;j<i;j++,t++)if(ct[df[x[i]*N+x[j]]]){const double*b=B+(long)t*m*m;
   for(int a=0;a<m;a++){double u=0;for(int l=0;l<m;l++)u+=b[a*m+l]*q[l];o[a]-=V*u;}}
  if(W3!=0||W4!=0){int T=0,Q=0;
#define CT(i,j) ct[df[x[i]*N+x[j]]]
   for(int i=0;i<A;i++)for(int j=0;j<i;j++)if(CT(i,j))for(int k=0;k<j;k++)if(CT(i,k)&&CT(j,k)){T++;for(int l=0;l<k;l++)if(CT(i,l)&&CT(j,l)&&CT(k,l))Q++;}
   for(int a=0;a<m;a++)o[a]-=(W3*T+W4*Q)*q[a];}}}
/* start vector: sum over permutations g of w[g] * f(permuted positions); f positive, decaying, not symmetric */
void start(int G,const int*perm,const double*W,double*r){
 #pragma omp parallel for schedule(static,1024)
 for(long c=0;c<M;c++){int x[8],y[8];double*o=r+c*m;for(int a=0;a<m;a++)o[a]=0;if(!dec(c,x))continue;
  for(int g=0;g<G;g++){for(int i=0;i<A;i++)y[i]=x[perm[g*A+i]];double f=1;
   for(int i=0;i<A;i++)for(int j=0;j<i;j++){int z=df[y[i]*N+y[j]];double s=0;int h[3]={z%n,z/n%n,z/n/n};
     for(int k=0;k<3;k++)s+=1-cos(2*M_PI*h[k]/n);f*=1+(0.37+0.21*i+0.13*j+0.4*i*j*j)*exp(-s)+0.2*(i+1)*sin(2*M_PI*(h[0]+2*h[1]+j*h[2])/n);}
   for(int a=0;a<m;a++)for(int l=0;l<m;l++)o[a]+=W[(g*m+a)*m+l]*f*(1+0.7*l+0.3*l*l);}}}
double dot(const double*a,const double*b){double s=0;
 #pragma omp parallel for reduction(+:s)
 for(long i=0;i<M*m;i++)s+=a[i]*b[i];return s;}
void step(double al,double be,const double*q,double*u,const double*pq){
 #pragma omp parallel for
 for(long i=0;i<M*m;i++)u[i]-=al*q[i]+(pq?be*pq[i]:0);}
void scale(double c,double*u){
 #pragma omp parallel for
 for(long i=0;i<M*m;i++)u[i]*=c;}
void done(){free(nb);free(df);free(ct);}
/* project on the antisymmetric sector: average over all permutations */
void project(int G,const int*perm,const double*W,const double*p,double*r){
 #pragma omp parallel for schedule(static,1024)
 for(long c=0;c<M;c++){int x[8];double*o=r+c*m;for(int a=0;a<m;a++)o[a]=0;if(!dec(c,x))continue;
  for(int g=0;g<G;g++){const int*h=perm+g*A;int z=x[h[A-1]];long e=0;for(int i=0;i<A-1;i++)e+=df[x[h[i]]*N+z]*pw[i];const double*q=p+e*m;
   for(int a=0;a<m;a++)for(int l=0;l<m;l++)o[a]+=W[(g*m+a)*m+l]*q[l]/G;}}}
/* B3 with fermions written as one function of positions, antisymmetric in particles 0 and 1 (same state), the rest in distinct states.
   The internal swap of a pair equals minus the swap of positions, so B3 psi = (psi + psi with the two positions swapped)/2. */
void apply3(double V,const double*p,double*r){
 #pragma omp parallel for schedule(static,4096)
 for(long c=0;c<M;c++){int x[8];if(!dec(c,x)){r[c]=0;continue;} double s=12.0*A*p[c];
  for(int i=0;i<A-1;i++)for(int k=0;k<12;k++)s-=p[c+(nb[x[i]*12+k]-x[i])*pw[i]];
  for(int k=0;k<12;k++){long e=0;for(int i=0;i<A-1;i++)e+=nb[x[i]*12+k]*pw[i];s-=p[e];}
  for(int i=0;i<A;i++)for(int j=0;j<i;j++)if(ct[df[x[i]*N+x[j]]]){long e;
   if(i<A-1)e=c+(x[j]-x[i])*pw[i]+(x[i]-x[j])*pw[j];
   else{e=0;for(int l=0;l<A-1;l++)e+=df[(l==j?0:x[l])*N+x[j]]*pw[l];}
   s-=V*(p[c]+p[e])/2;}
  r[c]=s;}}
void anti(double*p){
 #pragma omp parallel for schedule(static,4096)
 for(long c=0;c<M;c++){long a=c%N,b=c/N%N;if(a<b){long e=c+(b-a)+(a-b)*N;double t=(p[c]-p[e])/2;p[c]=t;p[e]=-t;}else if(a==b)p[c]=0;}}
