import sympy as sp
q,eps=sp.symbols('q epsilon',positive=True)
d=-(q+1/q); a=q; b=sp.Integer(1)
# TL_3 standard 2-dim module (spin 1/2 cell module)
e0=sp.Matrix([[d,1],[0,0]]); e1=sp.Matrix([[0,0],[1,d]])
I=sp.eye(2)
assert sp.simplify(e0*e0-d*e0)==sp.zeros(2) and sp.simplify(e0*e1*e0-e0)==sp.zeros(2)
bp=sp.simplify(-b/(a*(a+b*d)))
def sig(i,s,ep):
    e=e0 if i==0 else e1
    return a*I+ep*b*e if s>0 else (1/a)*I+ep*bp*e
def word(w,ep):
    M=I
    for i,s in w: M=M*sig(i,s,ep)
    return M
V=[(0,1),(1,-1)]
leps={'e':[(0,1),(1,1),(0,1)],'mu':[(0,1)]*4+[(1,-1)],'tau':[(0,1)]*6+[(1,-1)]}
# check braid relation holds at ep=1
s0=sig(0,1,1);s1=sig(1,1,1)
print('braid',sp.simplify(s0*s1*s0-s1*s0*s1)==sp.zeros(2), 'inv',sp.simplify(sig(0,1,1)*sig(0,-1,1)-I)==sp.zeros(2))
for n,l in leps.items():
    r=(word(l+V,eps)).trace()/(word(l,eps)).trace()
    c=sp.simplify(sp.diff(r,eps).subs(eps,0))
    print(n,'spin-1/2 module C =',sp.factor(c),' at q=1:',c.subs(q,1), ' vs -d^2/2:',sp.simplify(c+d**2/2))
