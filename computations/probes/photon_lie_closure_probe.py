"""Exact (sympy, Q(q)) checks for docs/audits/2026-12-03-formal-group-pilot-wave-discussion-review.md.

Faithful 4-dim model of H_3(q) = k+ (+) k- (+) M_2, Hecke relation s^2 = h s + 1, h = q - 1/q.
Photon tangent W = span{s0, s1, V}, V = s0 s1^{-1} (def:photon, fourth term s0 s1^{-1}).
No numerical values of q are used."""
import sympy as sp
q,x=sp.symbols('q x',nonzero=True)
def rep(x):
    s0=sp.diag(q,-1/q, sp.Matrix([[q,1],[0,-1/q]]))
    s1=sp.diag(q,-1/q, sp.Matrix([[-1/q,0],[x,q]]))
    return s0,s1
s0,s1=rep(x)
br=sp.simplify(s0*s1*s0-s1*s0*s1)
sol=sp.solve([e for e in br if e!=0],x); print('x',sol)
s0,s1=rep(sol[0][0]); I=sp.eye(4); h=q-1/q
assert sp.simplify(s0**2-h*s0-I)==sp.zeros(4)
V=s0*s1.inv()
# basis of H3 image: 6 words
words=[I,s0,s1,s0*s1,s1*s0,s0*s1*s0]
vec=lambda M: sp.Matrix([sp.simplify(e) for e in M])
B=sp.Matrix.hstack(*[vec(w) for w in words]); print('rank H3',B.rank())
W1=[s0,s1,V]
def span_rank(Ms): return sp.Matrix.hstack(*[vec(m) for m in Ms]).rank(simplify=True)
br=lambda a,b: a*b-b*a
gens=list(W1); comms=[br(a,b) for a in W1 for b in W1]
L=gens+comms; print('dim W1+[W1,W1]',span_rank(L))
L2=L+[br(a,c) for a in W1 for c in comms]; print('dim after 2nd brackets',span_rank(L2))
print('dim [W1,W1]',span_rank(comms), ' dim W1 ∩ [W1,W1] =', 3+span_rank(comms)-span_rank(gens+comms))
print('I in Lie closure?', span_rank(L2+[I])==span_rank(L2))
# minimal polynomial of V
t=sp.symbols('t'); print('charpoly V', sp.factor(V.charpoly(t).as_expr()))
print('claimed (V-1)(V^2+(1-h^2)V+1):', sp.simplify((V-I)*(V*V+(1-h**2)*V+I)))
print('true minpoly check (V-1)(V^2+(1+h^2)V+1)=0:', sp.simplify((V-I)*(V*V+(1+h**2)*V+I))==sp.zeros(4))
# explicit pair w,w' in W1 with [w,w'] in W1 nonzero
a=sp.symbols('a0:3'); b=sp.symbols('b0:3'); c=sp.symbols('c0:3')
w=a[0]*s0+a[1]*s1+a[2]*V; wp=b[0]*s0+b[1]*s1+b[2]*V
for pair in [((1,0,0),(0,1,0)),((1,0,0),(0,0,1)),((0,1,0),(0,0,1))]:
    pass
# find element of W1 ∩ span(comms)
X=sp.Matrix.hstack(*[vec(m) for m in [s0,s1,V]]); Y=sp.Matrix.hstack(*[vec(br(s0,s1)),vec(br(s0,V)),vec(br(s1,V))])
ns=sp.Matrix.hstack(X,-Y).nullspace(simplify=True); print('intersection coeffs (W1 | comm basis [s0,s1],[s0,V],[s1,V]):',[sp.simplify(e) for e in ns[0]])
print('[s0+s1, V-h s1] == s1-s0 :', sp.simplify(br(s0+s1, V-h*s1)-(s1-s0))==sp.zeros(4))
gW=gens+comms
print('W+[s0,s1]+s0s1s0 rank',span_rank(W1+[br(s0,s1),s0*s1*s0]),' equals gW?',span_rank(gW+[br(s0,s1),s0*s1*s0])==span_rank(gW))
print('s0s1s0 in gW?', span_rank(gW+[s0*s1*s0])==span_rank(gW))
