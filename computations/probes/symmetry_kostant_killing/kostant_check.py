"""Exact check (rationals) of the Kostant equal-rank identity for g = su(Omega+4), h = s(u(Omega)+u(4)), V trivial:
every h-type of the spinor S of g/h has the same h-Casimir, |rho_g|^2 - |rho_h|^2 (trace form on C^N).
S = Lambda(C^Omega (x) C^4) (x) det^{-1/2}; h-types are [f] (x) [f~] with f in the Omega x 4 box, f~ its conjugate (Howe)."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
def parts_in_box(rows, cols):
    out=[]
    def rec(pref, maxv):
        if len(pref)==rows: out.append(tuple(pref)); return
        for v in range(maxv,-1,-1): rec(pref+[v], v)
    rec([], cols); return out
def conj(l, rows):
    return tuple(sum(1 for x in l if x>j) for j in range(rows))
def content(l): return sum(j-i for i,r in enumerate(l) for j in range(r))
def C2(l, n):  # su(n) Casimir, trace form tr(XY) on C^n
    k=sum(l); return F(2*content(l))+F(n*k)-F(k*k,n)
def dimU(l, n):
    l=list(l)+[0]*(n-len(l)); num=1; den=1
    for i in range(n):
        for j in range(i+1,n): num*=(l[i]-l[j]+j-i); den*=(j-i)
    return num//den
res={}
for Om in range(1,7):
    N=Om+4; const=F(N*(N*N-1),12)-F(Om*(Om*Om-1),12)-5
    vals=set(); tot=0
    for f in parts_in_box(Om,4):
        ft=conj(f,4); k=sum(f)
        u1=F((Om+4)*(k-2*Om)**2, 4*Om)
        vals.add(C2(f,Om)+C2(ft,4)+u1); tot+=dimU(f,Om)*dimU(ft,4)
    res[Om]=(vals=={const}, str(const), tot==2**(4*Om))
    print(Om, "all h-types on one shell:", vals=={const}, "const", const, "dim S ok:", tot==2**(4*Om))
