/* A nucleons in all fermion states with given proton number and spin-up number. One function per filling (p-up,p-down,n-up,n-down),
   particles ordered by state, last one at the origin, total momentum 0. H/K = hops - (V/K) sum over contacts of
   [ (1+r)(1 - PsPt) + (1-r)(Ps - Pt) ]/4. flavour f = 2*(neutron) + (spin down). */
#include <stdlib.h>
#include <math.h>
static int n1,n2,n3,N,A,F,*nb,*df,*ct,fl[16][8]; static long M,pw[8];
static int id(int a,int b,int c){return ((a%n1+n1)%n1)+n1*((b%n2+n2)%n2)+n1*n2*((c%n3+n3)%n3);}
static double wt[16]; double W3=0,W4=0;
long setup(int a1,int a2,int a3,int A_,int Z,int U){int d[12][3]={{1,0,0},{0,1,0},{0,0,1},{1,-1,0},{1,0,-1},{0,1,-1}};
 for(int i=0;i<6;i++)for(int k=0;k<3;k++)d[i+6][k]=-d[i][k];
 n1=a1;n2=a2;n3=a3;A=A_;N=n1*n2*n3;nb=malloc(sizeof(int)*N*12);df=malloc(sizeof(int)*N*N);ct=calloc(N,sizeof(int));
 for(int x=0;x<N;x++)for(int k=0;k<12;k++)nb[x*12+k]=id(x%n1+d[k][0],x/n1%n2+d[k][1],x/n1/n2+d[k][2]);
 for(int x=0;x<N;x++)for(int y=0;y<N;y++)df[x*N+y]=id(x%n1-y%n1,x/n1%n2-y/n1%n2,x/n1/n2-y/n1/n2);
 for(int k=0;k<12;k++)ct[nb[k]]+=1;
 pw[0]=1;for(int i=1;i<8;i++)pw[i]=pw[i-1]*N;M=pw[A-1];F=0;
 for(int a=0;a<=Z;a++){int b=Z-a,c=U-a,e=A-a-b-c;if(c<0||e<0)continue;int v[4]={a,b,c,e},i=0;for(int f=0;f<4;f++)for(int k=0;k<v[f];k++)fl[F][i++]=f;wt[F]=1;for(int f=0;f<4;f++)for(int k=2;k<=v[f];k++)wt[F]/=k;F++;}
 return M*F;}
static inline int dec(long c,int*x){for(int i=0;i<A-1;i++){x[i]=c%N;c/=N;}x[A-1]=0;
 for(int i=0;i<A;i++)for(int j=0;j<i;j++)if(x[i]==x[j])return 0;return 1;}
static inline double val(const double*p,const int*f0,const int*x0){int f[8],x[8],s=1;for(int i=0;i<A;i++){f[i]=f0[i];x[i]=x0[i];}
 for(int i=1;i<A;i++)for(int j=i;j>0&&f[j-1]>f[j];j--){int t=f[j];f[j]=f[j-1];f[j-1]=t;t=x[j];x[j]=x[j-1];x[j-1]=t;s=-s;}
 int g=0;for(;g<F;g++){int ok=1;for(int i=0;i<A;i++)if(fl[g][i]!=f[i]){ok=0;break;}if(ok)break;}
 long e=0;int z=x[A-1];for(int i=0;i<A-1;i++)e+=df[x[i]*N+z]*pw[i];return s*p[g*M+e];}
#define CT(i,j) ct[df[x[i]*N+x[j]]]
/* (1 - Pt) on a pair */
static inline double tsw(const double*p,const int*f,const int*x,int i,int j,double a){int ti=f[i]>>1,tj=f[j]>>1;if(ti==tj)return 0;int h[8];for(int l=0;l<A;l++)h[l]=f[l];h[i]^=2;h[j]^=2;return a-val(p,h,x);}
/* projector on isospin 0 of four: 2/3*4/... from (S^2-4S)/12 with S = sum of (1-Pt): 1/3 on the state and its mirror, -1/6 on the other four */
static inline double quad(const double*p,const int*f,const int*x,int a,int b,int c,int d){int v[4]={a,b,c,d},n1=0,m0=0;for(int i=0;i<4;i++){int t=f[v[i]]>>1;n1+=t;m0|=t<<i;}if(n1!=2)return 0;
 double s=0;for(int m=0;m<16;m++){if(__builtin_popcount(m)!=2)continue;int h[8];for(int l=0;l<A;l++)h[l]=f[l];for(int i=0;i<4;i++)h[v[i]]=2*((m>>i)&1)+(f[v[i]]&1);s+=((m==m0||m==(15^m0))?1./3:-1./6)*val(p,h,x);}return s;}
void apply(double V,double r,const double*pp,double*rr){
 for(int g=0;g<F;g++){const double*p=pp+g*M;double*o=rr+g*M;const int*f=fl[g];
 #pragma omp parallel for schedule(static,4096)
 for(long c=0;c<M;c++){int x[8];if(!dec(c,x)){o[c]=0;continue;}int sk=0;for(int i=0;i+1<A&&f[i+1]!=f[A-1];i++)if(f[i]==f[i+1]&&x[i]>x[i+1])sk=1;if(sk)continue;double s=12.0*A*p[c];
  for(int i=0;i<A-1;i++)for(int k=0;k<12;k++)s-=p[c+(nb[x[i]*12+k]-x[i])*pw[i]];
  for(int k=0;k<12;k++){long e=0;for(int i=0;i<A-1;i++)e+=nb[x[i]*12+k]*pw[i];s-=p[e];}
  for(int i=0;i<A;i++)for(int j=0;j<i;j++)if(ct[df[x[i]*N+x[j]]]){int h[8];for(int l=0;l<A;l++)h[l]=f[l];
    int si=f[i]&1,sj=f[j]&1,ti=f[i]>>1,tj=f[j]>>1; double a=p[c],b,u,t;
    h[i]=f[j];h[j]=f[i];b=(f[i]==f[j])?a:val(pp,h,x);                       /* PsPt */
    if(si==sj){u=a;t=b;}else if(ti==tj){u=b;t=a;}
    else{h[i]=2*ti+sj;h[j]=2*tj+si;u=val(pp,h,x);h[i]=2*tj+si;h[j]=2*ti+sj;t=val(pp,h,x);}
    s-=V*(r<0?-r*a+(1+r)*(a-t)/2:((1+r)*(a-b)+(1-r)*(u-t))/4); /* r<0: B5 with ratio -r */}
  if(W3!=0||W4!=0)for(int i=0;i<A;i++)for(int j=0;j<i;j++)if(CT(i,j))for(int k=0;k<j;k++)if(CT(i,k)&&CT(j,k)){
    s-=W3*(tsw(pp,f,x,i,j,p[c])+tsw(pp,f,x,i,k,p[c])+tsw(pp,f,x,j,k,p[c]))/3;
    if(W4!=0)for(int l=0;l<k;l++)if(CT(i,l)&&CT(j,l)&&CT(k,l))s-=W4*quad(pp,f,x,i,j,k,l);}
  o[c]=s;}
 #pragma omp parallel for schedule(static,4096)
 for(long c=0;c<M;c++){int x[8];if(!dec(c,x))continue;int s=1,sk=0;for(int i=1;i<A&&f[i]!=f[A-1];i++)for(int j=i;j>0&&f[j]==f[j-1]&&x[j-1]>x[j];j--){int t=x[j];x[j]=x[j-1];x[j-1]=t;s=-s;sk=1;}
  if(sk){long e=0;for(int i=0;i<A-1;i++)e+=x[i]*pw[i];o[c]=s*o[e];}}}}
/* antisymmetrise inside each group of equal states */
void anti(const double*pp,double*rr){for(int g=0;g<F;g++){const double*p=pp+g*M;double*o=rr+g*M;const int*f=fl[g];
 int P[720][8],S[720],G=0,q[8];for(int i=0;i<A;i++)q[i]=0;long tot=1;for(int i=0;i<A;i++)tot*=A;
 for(long w=0;w<tot;w++){long z=w;int ok=1;for(int i=0;i<A;i++){q[i]=z%A;z/=A;if(f[q[i]]!=f[i])ok=0;}int s=1;
  for(int i=0;i<A&&ok;i++)for(int j=0;j<i;j++){if(q[i]==q[j])ok=0;if(q[j]>q[i])s=-s;}if(ok){for(int i=0;i<A;i++)P[G][i]=q[i];S[G++]=s;}}
 #pragma omp parallel for schedule(static,4096)
 for(long c=0;c<M;c++){int x[8];if(!dec(c,x)){o[c]=0;continue;}double s=0;for(int k=0;k<G;k++){int z=x[P[k][A-1]];long e=0;for(int i=0;i<A-1;i++)e+=df[x[P[k][i]]*N+z]*pw[i];s+=S[k]*p[e];}o[c]=s/G;}}}
double dot(const double*a,const double*b){double s=0;
 #pragma omp parallel for reduction(+:s)
 for(long i=0;i<M*F;i++)s+=wt[i/M]*a[i]*b[i];return s;}
void step(double al,double be,const double*q,double*u,const double*pq){
 #pragma omp parallel for
 for(long i=0;i<M*F;i++)u[i]-=al*q[i]+(pq?be*pq[i]:0);}
void scale(double c,double*u){
 #pragma omp parallel for
 for(long i=0;i<M*F;i++)u[i]*=c;}
void done(){free(nb);free(df);free(ct);}
