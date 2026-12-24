import sympy as sp, itertools, sys
k=int(sys.argv[1]) if len(sys.argv)>1 else 4
labels=[int(x) for x in sys.argv[2].split(',')] if len(sys.argv)>2 else [0,2,4]
s=sp.sqrt(3)
q=sp.exp(sp.I*sp.pi/(k+2))
def qi(n): return sp.nsimplify(sp.simplify(sp.sin(n*sp.pi/(k+2))/sp.sin(sp.pi/(k+2))))
QI={n:sp.radsimp(qi(n)) for n in range(0,2*k+4)}
def qf(n):
    r=sp.Integer(1)
    for i in range(1,n+1): r*=QI[i]
    return r
def tri(a,b,c): return (a+b+c)%2==0 and abs(a-b)<=c<=a+b and a+b+c<=2*k
def delta2(a,b,c): return qf((a+b-c)//2)*qf((a-b+c)//2)*qf((-a+b+c)//2)/qf((a+b+c)//2+1)
def S(a,b,e,d,c,f):
    t1=(a+b+e)//2;t2=(a+c+f)//2;t3=(b+d+f)//2;t4=(d+c+e)//2
    p1=(a+b+c+d)//2;p2=(a+d+e+f)//2;p3=(b+c+e+f)//2
    tot=0
    for z in range(max(t1,t2,t3,t4),min(p1,p2,p3)+1):
        tot+=(-1)**z*qf(z+1)/(qf(z-t1)*qf(z-t2)*qf(z-t3)*qf(z-t4)*qf(p1-z)*qf(p2-z)*qf(p3-z))
    return tot
def F(j1,j2,j3,j,j12,j23):
    if not(tri(j1,j2,j12) and tri(j12,j3,j) and tri(j2,j3,j23) and tri(j1,j23,j)): return 0
    ph=(-1)**((j1+j2+j3+j)//2)
    return sp.radsimp(sp.expand(ph*QI[j23+1]*delta2(j2,j3,j23)*delta2(j1,j23,j)*S(j1,j2,j12,j3,j,j23)))
L=labels
Fs={}
for j1,j2,j3,j,a,b in itertools.product(L,repeat=6):
    v=F(j1,j2,j3,j,a,b)
    if tri(j1,j2,a) and tri(a,j3,j) and tri(j2,j3,b) and tri(j1,b,j): Fs[(j1,j2,j3,j,a,b)]=v
print("admissible F entries",len(Fs), "nonzero", sum(1 for v in Fs.values() if v!=0))
print(sorted(set(Fs.values()),key=str)[:40])
# pentagon: sum_h F(a,b,c,g;f,h)F(a,h,d,e;g,k)F(b,c,d,k;h,l) = F(f,c,d,e;g,l)F(a,b,l,e;f,k)
def G(*x): return Fs.get(x,0)
bad=0;cnt=0
for a,b,c,d,e,f,g,kk,l in itertools.product(L,repeat=9):
    lhs=G(f,c,d,e,g,l)*G(a,b,l,e,f,kk)
    rhs=sum(G(a,b,c,g,f,h)*G(a,h,d,e,g,kk)*G(b,c,d,kk,h,l) for h in L)
    if lhs==0 and rhs==0: continue
    cnt+=1
    if sp.simplify(sp.expand(lhs-rhs))!=0: bad+=1
print("pentagon nontrivial",cnt,"bad",bad)
import pickle; pickle.dump((k,L,Fs),open(f'F{k}.pkl','wb'))
