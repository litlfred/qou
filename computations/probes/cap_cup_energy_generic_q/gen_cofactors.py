# Exact (sympy) probe for docs/audits/2027-01-02-cap-cup-energy-generic-q.md. Run from the repo root.
import sympy as sp
q,qi=sp.symbols('q qi')
h=q*qi-1
def cof(lhs,rhs):
    # find c with lhs - rhs = c*h
    e=sp.expand(lhs-rhs)
    Q,r=sp.reduced(e,[h],qi,q)
    assert sp.expand(r)==0,(lhs,rhs,r)
    return sp.expand(Q[0])
def lean(e):
    s=str(sp.expand(e)).replace('**','^')
    return s
S0=sp.Matrix([[q,1],[0,-qi]]); S1=sp.Matrix([[-qi,0],[1,q]]); S1i=sp.Matrix([[-q,0],[1,qi]])
words={'e':[S0,S1,S0],'mu':[S0]*4+[S1i],'tau':[S0]*6+[S1i],'p':[S0,S1i]*3}
Bpoly={'e':(0,0),'mu':(5,-(q**2-1)*(q**2-q+1)*(q**2+q+1)*(q**4-q**2+1)),'tau':(7,-(q**2-1)*(q**4+1)*(q**8+1)),'p':(6,-(q**4-q**2+1)*(q**8-2*q**6-2*q**2+1))}
out=[]
for k,w in words.items():
    M=sp.eye(2)
    for m in w: M=M*m
    tr=sp.expand(M.trace())
    e,P=Bpoly[k]
    c=cof(q**e*tr,P)
    out.append((k,e,lean(P),lean(c)))
for o in out: print(o)
# W
t=q; ti=qi
s3=t**3+t+ti+ti**3; s21=t+ti; s3d=3*t**3+t-ti-3*ti**3; s21d=t-ti
Wl=q**4*(s3d*s21-s3*s21d); Wr=2*(q**2-1)*(q**2+1)**3
print('W',lean(cof(Wl,Wr)))
A={'e':q**3,'mu':q**3,'tau':q**5,'p':1}
Bq={'e':0}
# cross in terms of q^k normalised: q^kp... compute A_p*B_l - A_l*B_p times q^m
import itertools
for l in ['e','mu','tau']:
    # B_l = P_l / q^e_l ; B_p = P_p/q^6 ; use qi powers
    el,Pl=Bpoly[l]; ep,Pp=Bpoly['p']
    cross=A['p']*Pl*qi**el - A[l]*Pp*qi**ep
    m={'e':3,'mu':5,'tau':7}[l]
    rhs=sp.factor(sp.expand(sp.simplify((A['p']*Pl/q**el - A[l]*Pp/q**ep)*q**m)))
    print(l,'rhs',rhs)
    print(l,'cof',lean(cof(sp.expand(q**m*cross),sp.expand(rhs))))
