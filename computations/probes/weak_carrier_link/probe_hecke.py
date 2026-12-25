import sympy as sp
q=sp.symbols('q',positive=True)
h=q-1/q
a,b,d=sp.symbols('a b d')
s0=sp.diag(q,-1/q)
s1=sp.Matrix([[a,b],[b,d]])
sol=sp.solve([a+d-h,a*d-b**2+1,(s0*s1*s0-s1*s0*s1)[0,1],(s0*s1*s0-s1*s0*s1)[0,0]],[a,b,d],dict=True)
# pick the solution
sols=[{k:sp.simplify(v) for k,v in s.items()} for s in sol]
print(len(sols),sols)
S1=s1.subs(sols[1]); S1=sp.simplify(S1)
S0=s0
assert sp.simplify(S0*S1*S0-S1*S0*S1)==sp.zeros(2)
irr={'3':(q,q),'111':(-1/q,-1/q),'21':(S0,S1)}
def word(rep,w):
    A,B=rep; M=sp.eye(A.shape[0]) if hasattr(A,'shape') else 1
    for g in w: M=M*(A if g==1 else B)
    return M
def tr(x): return x.trace() if hasattr(x,'trace') else x
z=q**3/(q**2+1)
dims={'3':1,'21':2,'111':1}
y3,y21,y111=sp.symbols('y3 y21 y111')
Y={'3':y3,'21':y21,'111':y111}
def trM(w):
    return sum(Y[k]*tr(word(irr[k],w)) for k in irr)
eqs=[trM([])-1,trM([1])-z,trM([1,2])-z**2]
ys=sp.solve(eqs,[y3,y21,y111],dict=True)[0]
ys={k:sp.simplify(v) for k,v in ys.items()}
print('y',ys)
print('y111==0?',sp.simplify(ys[y111]))
def val(w): return sp.factor(sp.simplify(trM(w).subs(ys)))
words={'s0^4':[1]*4,'(s0s1)^5':[1,2]*5,'T(2,5) s0^5':[1]*5,'T(3,4) (s0s1)^4':[1,2]*4}
q0=sp.Float('1.10997858275',30)
for k,w in words.items():
    chars={n:sp.factor(sp.simplify(tr(word(irr[n],w)))) for n in irr}
    v=val(w)
    print(k,'\n chars',chars,'\n trM',v,' at q0',sp.N(v.subs(q,q0),15))
diff=sp.factor(sp.simplify(val(words['s0^4'])-val(words['(s0s1)^5'])))
print('difference',diff)
print('roots>1',[sp.N(r) for r in sp.Poly(sp.numer(sp.together(diff)),q).nroots() if abs(sp.im(r))<1e-12 and sp.re(r)>1])
D2=word(irr['21'],[1,2]*3); print('Delta^2 on (2,1):',sp.simplify(D2))
print('(s0s1)^3 on 3,111:',sp.simplify(q**6),sp.simplify(q**-6))
