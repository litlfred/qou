import snappy, warnings, itertools, sys
warnings.filterwarnings("ignore")
from mpmath import mp, mpc, matrix, mpf
import sympy as sp
mp.dps=30
def setup(M,perm):
    N=M.num_tetrahedra(); c=M.num_cusps()
    rows=[list(map(int,r)) for r in M.gluing_equations().data]; ne=len(rows)-2*c
    z=[complex(s) for s in M.tetrahedra_shapes('rect')]
    def rot(r):
        out=[]
        for j in range(N):
            t=list(r[3*j:3*j+3]); k=perm[j]; out+=t[k:]+t[:k]
        return out
    zz=[]
    for j in range(N):
        s=[z[j],1/(1-z[j]),1-1/z[j]]; zz.append(mpc(s[perm[j]]))
    use=[rot(rows[i]) for i in range(ne-c)]+[rot(rows[ne+2*i]) for i in range(c)]
    tgt=[2]*(ne-c)+[0]*c
    A=[[0]*N for _ in range(N)];B=[[0]*N for _ in range(N)];nu=[0]*N
    for i,r in enumerate(use):
        sb=0
        for j in range(N):
            a,b,cc=r[3*j:3*j+3]; A[i][j]=a-b; B[i][j]=cc-b; sb+=b
        nu[i]=tgt[i]-sb
    return N,A,B,nu,zz
def flats(A,B,nu,N,lim=2,maxn=6):
    Mx=sp.Matrix(A).row_join(sp.Matrix(B)); x=sp.symbols('x0:%d'%(2*N))
    (s0,)=list(sp.linsolve((Mx,sp.Matrix(nu)),*x))
    free=sorted(set().union(*[sp.sympify(e).free_symbols for e in s0]),key=str)
    out=[]
    for vals in itertools.product(range(-lim,lim+1),repeat=len(free)):
        v=[sp.sympify(e).subs(dict(zip(free,vals))) for e in s0]
        if all(q.is_integer for q in v): out.append([int(q) for q in v])
        if len(out)>=maxn: break
    return out
def S2(N,A,B,nu,zz,fl,nus=1,cs=1):
    Am=matrix(A);Bm=matrix(B);Binv=Bm**-1
    H=-Binv*Am
    for j in range(N): H[j,j]+=1/(1-zz[j])
    G=H**-1; w=[1/q for q in zz]
    Li0=[q/(1-q) for q in w]; Lm1=[q/(1-q)**2 for q in w]; Lm2=[q*(1+q)/(1-q)**3 for q in w]
    Bn=Binv*matrix([nus*v for v in nu]); f=matrix(fl[:N])
    c3=[-Lm1[j]/6 for j in range(N)]; L=[-Li0[j]/2-Bn[j]/2 for j in range(N)]
    S=cs*(f.T*Binv*Am*f)[0]/8
    for i in range(N): S+=Lm2[i]/24*3*G[i,i]**2+Lm1[i]/4*G[i,i]+Li0[i]/12
    T=0
    for i in range(N):
        for j in range(N):
            T+=c3[i]*c3[j]*(9*G[i,i]*G[i,j]*G[j,j]+6*G[i,j]**3)+6*c3[i]*L[j]*G[i,i]*G[i,j]+L[i]*L[j]*G[i,j]
    return S+T/2
M=snappy.Manifold(sys.argv[1]); N=M.num_tetrahedra()
for nus in (1,-1):
  for cs in (1,-1,0):
    res=set()
    for perm in itertools.product(range(3),repeat=N):
        N_,A,B,nu,zz=setup(M,perm)
        if abs(sp.Matrix(B).det())==0: continue
        for fl in flats(A,B,nu,N):
            s=S2(N,A,B,nu,zz,fl,nus,cs); res.add((round(float(s.real),9),round(float(s.imag),9)))
    print(nus,cs,sorted(res)[:8],len(res))
