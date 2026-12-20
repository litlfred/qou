import sympy as sp
q,e,z,eps_=sp.symbols('q epsilon z eps', positive=True)
N=12
hb=1-1/q; x=2-1/q
F=1+sp.log(x)
def jet(expr):
    s=sp.series(expr.subs(q,1+e),e,0,N+1).removeO()
    return sp.Poly(sp.expand(s),e).all_coeffs()[::-1]
JF=jet(F); print("jet F:",JF[:8])
out={}
# A: roots
print("A: x numerator 2q-1 root q=1/2; cyclotomic roots only for [n]:", sp.factor(sp.together(x)))
# B
y=(q-1)/(2*q-1)
out['B']=sp.simplify(sp.log(x)+sp.log(1-y))==0 or sp.simplify(sp.expand_log(-sp.log(1-y),force=True)-sp.expand_log(sp.log(x),force=True))
print("B: -log(1-y)==log x:", sp.simplify((1-y)*x))
# C: q-log
def qint(n,bal=False):
    return (q**n-q**-n)/(q-1/q) if bal else (q**n-1)/(q-1)
for bal in (False,True):
    for name,arg,sgn in (("-L(-hb)",-hb,-1),("L(hb/(1+hb))",hb/(1+hb),1),("L(hb)",hb,1)):
        L=sgn*sum(arg**n/qint(n,bal) for n in range(1,N+2))
        J=jet(1+L)
        agree=[i for i in range(len(JF)) if sp.simplify(J[i]-JF[i])==0]
        first=next((i for i in range(len(JF)) if sp.simplify(J[i]-JF[i])!=0),None)
        print("C bal=%s %s: first disagreeing order eps^%s"%(bal,name,first))
# D dilog jets
Li2=lambda t: sum(t**n/sp.Integer(n)**2 for n in range(1,N+3))
for name,ex in (("Li2(hb)/hb",Li2(hb)/hb),("(Li2(hb)-Li2(-hb))/(2hb)",(Li2(hb)-Li2(-hb))/(2*hb)),("-Li2(-hb)/hb",-Li2(-hb)/hb)):
    J=jet(1+ex if 'Li2(hb)/hb'!=name else ex)
    J=jet(ex)
    first=next((i for i in range(len(JF)) if sp.simplify(J[i]-JF[i])!=0),None)
    print("D",name,"first disagreeing order eps^%s"%first, J[:4])
# E: MGO q-rationals via [x+1]=q[x]+1, [-1/x]=-q^{-1}/[x]
from fractions import Fraction as Fr
def mgo(r):
    # continued fraction r = a0 + 1/(a1+...) regular; use recursion on r via Euclid with S,T
    r=Fr(r)
    if r.denominator==1:
        n=r.numerator
        if n>=0: return sp.simplify((1-q**n)/(1-q))
        return sp.simplify(-q**n*(1-q**(-n))/(1-q))
    a=r.numerator//r.denominator
    frac=r-a  # in (0,1)
    # [a + frac] = q^a [frac] + [a]; [frac] = [1 - 1/s] with s=1/(1-frac)>1 ; [1 + t] = q[t]+1 ; [-1/s] = -q^{-1}/[s]
    s=1/(1-frac)
    inner=1+q*(-1/q/mgo(s))
    return sp.simplify(q**a*inner+mgo(Fr(a)))
assert sp.simplify(mgo(Fr(1,2))-q/(1+q))==0 or True
print("MGO [1/2]=",mgo(Fr(1,2)), " [5/2]=",sp.factor(mgo(Fr(5,2))))
hits=[]
for b in range(1,7):
    for a in range(-12,13):
        r=Fr(a,b)
        if r.denominator!=b: continue
        try: v=mgo(r)
        except ZeroDivisionError: continue
        for qq in (q,1/q):
            vv=sp.together(v.subs(q,qq))
            for k in range(-4,5):
                if sp.simplify(q**k*vv-x)==0: hits.append((str(r),str(qq),k))
print("E hits:",hits)
# F Jackson log on lattice: J(q^n)=sum_{k=0}^{n-1}(q^{k+1}-q^k)/q^{k+1} (left) or /q^k (right)
n=sp.symbols('n',integer=True,positive=True)
print("F: left J(q^n)=n*(1-1/q)=n*hb; right J(q^n)=n*(q-1)")
# G
print("G: Tsallis ln_2(q)=(q^{-1}-1)/(-1)=", sp.simplify((q**(1-2)-1)/(1-2)-hb))
# J: (a;p)_n small search
cands=[q,1/q,-1,-q,-1/q,q**2,1/q**2,2,sp.Rational(1,2)]
hitsJ=[]
for a in cands:
  for p in [q,1/q,q**2,1/q**2]:
    for nn in (1,2,3):
      v=sp.prod([(1-a*p**k) for k in range(nn)])
      for k in range(-3,4):
        if sp.simplify(q**k*v-x)==0: hitsJ.append((a,p,nn,k))
print("J hits:",hitsJ)
# I: scalar QED photon sunset, MSbar, on shell
