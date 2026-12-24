"""Block test of E(star) vs triangle in the TL quotient of H_3: TL_3 = M_2 (+) C (trivial rep sigma->q). Exact sympy."""
import sympy as sp, itertools
from hecke import *
from star_vs_triangle import star,tri,n
d=q+1/q
e1=sp.Matrix([[d,0],[0,0]]); dd=d-1/d; a=sp.sqrt(dd/d)
e2=sp.Matrix([[1/d,a],[a,dd]])
assert sp.simplify(e1*e2*e1-e1)==sp.zeros(2) and sp.simplify(e2*e1*e2-e2)==sp.zeros(2)
S=[q*sp.eye(2)-e1,q*sp.eye(2)-e2]
assert sp.simplify(S[0]*S[1]*S[0]-S[1]*S[0]*S[1])==sp.zeros(2)
def rep(el):
    M=sp.zeros(2); t=0
    for w,c in el.items():
        P=sp.eye(2)
        for s in redword(w[:3]+(3,)) if False else redword(w): P=P*S[s]
        M+=c*P; t+=c*q**sp.Integer(len(redword(w)))
    return M.applyfunc(sp.simplify), sp.simplify(t)
if __name__=="__main__":
    zD=q**3/(q**2+1)
    out=[]
    for so in [(0,1,2),(2,1,0),(1,0,2)]:
        Es=E(star(so),n).copy()
        Es={k:v.subs(z,zD) for k,v in Es.items()}
        for to,ts in [(('ab','ac','bc'),(1,1,1)),(('bc','ac','ab'),(1,1,1)),(('ab','bc','ac'),(1,1,1))]:
            M,t=rep(Es); Mt,tt=rep(tri(to,ts))
            # ratio on trivial block and whether M2 prop to Mt2
            lam_triv=sp.simplify(t/tt)
            r=[sp.simplify(M[i,j]/Mt[i,j]) for i in range(2) for j in range(2) if Mt[i,j]!=0]
            allsame=all(sp.simplify(x-r[0])==0 for x in r)
            qq=sp.Rational(11099785956,10**10)  # numeric check at ~q0
            print(so,to,'M2 prop to tri:',allsame,'| triv ratio',sp.N(lam_triv.subs(q,qq),12),'| M2 ratio',sp.N(r[0].subs(q,qq),12), 'same?',sp.simplify(lam_triv-r[0])==0,flush=True)
