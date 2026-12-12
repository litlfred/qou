"""Markov trace on H_3(q), convention D, exact. Run with python3 -I."""
from fractions import Fraction as F
from itertools import product

def mm(A,B): return [[sum(A[i][k]*B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def eye(n): return [[F(int(i==j)) for j in range(n)] for i in range(n)]
def inv2(A):
    d=A[0][0]*A[1][1]-A[0][1]*A[1][0]; return [[A[1][1]/d,-A[0][1]/d],[-A[1][0]/d,A[0][0]/d]]
def tr(A): return sum(A[i][i] for i in range(len(A)))

def run(q):
    qi=1/q; z=q**3/(q*q+1); h=(q-1)/q; S=h*h/q
    s1=[[q,F(0)],[F(0),-qi]]
    # sigma2 = q P + (-1/q)(1-P), P=[[a,1],[a(1-a),1-a]], pick a so braid relation holds
    sig2=None
    for a in [q**2/(q**2+1)**2]:
        P=[[a,F(1)],[a*(1-a),1-a]]
        s2=[[q*P[i][j]+(-qi)*(int(i==j)-P[i][j]) for j in range(2)] for i in range(2)]
        if mm(mm(s1,s2),s1)==mm(mm(s2,s1),s2): sig2=s2; break
    assert sig2, "no braid-compatible sigma2"
    s2=sig2
    gens={'a':(s1,[1,q],[-qi]),'A':(inv2(s1),None,None)}
    # characters for 1-dim reps
    chi_triv=lambda w: q**sum(1 if g in 'ab' else -1 for g in w)
    chi_sign=lambda w: (-qi)**sum(1 if g in 'ab' else -1 for g in w)
    M={'a':s1,'A':inv2(s1),'b':s2,'B':inv2(s2)}
    def mat(w):
        R=eye(2)
        for g in w: R=mm(R,M[g])
        return R
    # solve y3,y21 with y111=0: y3+2y21=1 ; q y3+(q-1/q) y21 = z
    # y3=1-2y21 -> q-2q y21+(q-1/q)y21=z -> y21=(q-z)/(q+1/q)
    y21=(q-z)/(q+qi); y3=1-2*y21
    chk=q*q*y3+tr(mat('ab'))*y21 - z*z
    def T(w): return y3*chi_triv(w)+y21*tr(mat(w))
    return dict(q=q,z=z,h=h,S=S,y3=y3,y21=y21,chk=chk,T=T,chi_sign=chi_sign,mat=mat)

for q in (F(9,4),F(7,3)):
    d=run(q); T=d['T']; S=d['S']; z=d['z']; h=d['h']
    print(f"== q={q}: z_D={z}, y3={d['y3']}, y21={d['y21']}, y111=0; check tr(s1 s2)-z^2 = {d['chk']}  (T1 {'holds' if d['chk']==0 else 'FAILS'})")
    print(f"   target S_cell = hbar^2/q = {S}")
    for name,w in [("s1","a"),("s1 s2^-1","aB"),("s1^2","aa"),("s1^4","aaaa"),("s1 s2","ab"),("s1 s2^-1 s1 s2^-1","aBaB"),("s1^-1","A")]:
        v=T(w); print(f"   tr({name:18s}) = {str(v):28s} ratio to S = {v/S}")
    # G3 element -s(1+s)^2 = -(s+2s^2+s^3) via linearity
    g3=-(T("a")+2*T("aa")+T("aaa")); print(f"   tr(-s1(1+s1)^2) Markov = {g3}  (ratio to S {g3/S});  sign character value = {-d['chi_sign']('a')*(1+d['chi_sign']('a'))**2}  == S: {-d['chi_sign']('a')*(1+d['chi_sign']('a'))**2==S}")
    targets={}
    for t,tn in ((h*h/q,"h^2/q"),(h*h,"h^2"),(1/q,"1/q")):
        for m,mn in ((1,"1"),(z,"z"),(z*z,"z^2")): targets[t*m]=f"{tn}*{mn}"
    hits=[]
    n=0
    for L in range(1,5):
        for w in product('abAB',repeat=L):
            w=''.join(w)
            if any(w[i]+w[i+1] in ('aA','Aa','bB','Bb') for i in range(L-1)): continue
            n+=1; v=T(w)
            if v in targets: hits.append((w,targets[v]))
    print(f"   T3 search: {n} reduced words of length<=4, {len(hits)} hits: {hits[:12]}")
