#!/usr/bin/env python3
"""m_K/m_pi, route "define K and pi from strands" (bean qou-mk34, owner tap 2026-12-05).

Exact symbolic (sympy, no floats). K and pi are the corpus clasp words
beta(n1,n2) = s1^n1 s2^-n2 s1 s2^-1 in H_3(q), pion (3,3), kaon (3,5).
Mass functional: the convention-D Markov (Jones) trace, which kills the (1^3)
block, so tr = [4] chi_(3) + [2] chi_(2,1) (unnormalised). Energy U = -q d/dq log T.
Tests whether T_K/T_pi or its square/inverse equals [3]_q[4]_q, and prints U(1).
"""
import sympy as sp
q=sp.symbols('q',positive=True)
def qi(n): return sp.cancel((q**n-q**-n)/(q-1/q))
# Hecke (s-q)(s+1/q)=0. Irrep (2,1) seminormal
s1=sp.Matrix([[q,0],[0,-1/q]])
# seminormal s2 from the braid relation with s1 = diag(q, -1/q)
xv=-1/(q*(q**2+1)); wv=(q-1/q)-xv; yv=sp.sqrt(sp.expand(xv*wv+1)); s2=sp.Matrix([[xv,yv],[yv,wv]])
print('s2',s2)
assert sp.simplify(s2*s2-(q-1/q)*s2-sp.eye(2))==sp.zeros(2)
def word(gs):
    M=sp.eye(2); one=1
    for g,e in gs:
        B={1:s1,2:s2}[g]; Bi=B.inv()
        M=M*(B**e if e>=0 else Bi**(-e)); one=one*q**e
    return sp.simplify(M.trace()), sp.simplify(one)
def clasp(n1,n2): return [(1,n1),(2,-n2),(1,1),(2,-1)]
res={}
for name,(n1,n2) in {'pi':(3,3),'K':(3,5),'(3,7)':(3,7),'(5,5)':(5,5)}.items():
    chi21,chi3=word(clasp(n1,n2))
    T=sp.simplify(qi(4)*chi3+qi(2)*chi21)  # TL/Jones-weighted, unnormalised (conv D kills (1^3))
    wr=n1-n2+1-1
    J=sp.simplify(T*(-q**-3)**0)  # framing-free variant below
    res[name]=(T,wr)
    print(name,'writhe',wr,'T=',sp.factor(T),' T(1)=',sp.limit(T,q,1))
TK,Tp=res['K'][0],res['pi'][0]
R=sp.factor(sp.simplify(TK/Tp)); print('T_K/T_pi =',R,' at q=1:',sp.limit(R,q,1))
P=qi(3)*qi(4)
for lab,expr in [('ratio',R),('ratio^2',R**2),('ratio^-1',1/R),('ratio^-2',1/R**2)]:
    print(lab,'==[3][4]?',sp.simplify(expr-P)==0)
# energies U=-q d/dq log|T|
for name in res:
    T=res[name][0]; U=sp.simplify(-q*sp.diff(sp.log(T),q)); print(name,'U(1)=',sp.limit(U,q,1),' U(q) factor:',sp.factor(U))
