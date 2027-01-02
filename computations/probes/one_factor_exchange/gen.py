"""Exact (sympy): cleared block operators of the three-label exchange (colour, isospin ratio q^2; spin q^-2, scaled by q^2),
with 1 on sectors antisymmetric as a whole and free bSSS,bAAS,bASA,bSAA on the others. Writes ops.pkl. Run first."""
import sympy as sp, itertools
q=sp.symbols('q'); B=sp.symbols('bSSS bAAS bASA bSAA')
bSSS,bAAS,bASA,bSAA=B
K=sp.kronecker_product; I=lambda n: sp.eye(n)
t=q**2
# reps for colour/isospin (ratio t) and scaled spin (ratio q^-2, g' = q^2 g)
R_t={'triv':(sp.Matrix([[1]]),)*2,'sgn':(sp.Matrix([[-t]]),)*2,'std':(sp.Matrix([[-t,1],[0,1]]),sp.Matrix([[1,0],[t,-t]]))}
R_s={'triv':(sp.Matrix([[t]]),)*2,'sgn':(sp.Matrix([[-1]]),)*2,'std':(sp.Matrix([[-1,t],[0,t]]),sp.Matrix([[t,0],[1,-1]]))}
def A_t(g): return g+t*I(g.shape[0])
def S_t(g): return I(g.shape[0])-g
def A_s(g): return g+I(g.shape[0])
def S_s(g): return t*I(g.shape[0])-g
w={(1,1,1):1,(1,0,0):1,(0,1,0):1,(0,0,1):1,(0,0,0):bSSS,(1,1,0):bAAS,(1,0,1):bASA,(0,1,1):bSAA}
def T(gW,gF,gS):
    tot=None
    for ch in itertools.product([1,0],repeat=3):
        M=K(K(A_t(gW) if ch[0] else S_t(gW), A_t(gF) if ch[1] else S_t(gF)), A_s(gS) if ch[2] else S_s(gS))
        tot=w[ch]*M if tot is None else tot+w[ch]*M
    return tot.applyfunc(sp.expand)
blocks={'b1':('triv','triv','std'),'b2':('triv','sgn','std'),'b3':('sgn','triv','std'),'b4':('sgn','sgn','std'),
        'p1':('triv','std','std'),'p2':('std','triv','std'),'p3':('std','std','triv'),'p4':('sgn','std','std')}
ops={}
for nm,(a,b,c) in blocks.items():
    T1=T(R_t[a][0],R_t[b][0],R_s[c][0]); T2=T(R_t[a][1],R_t[b][1],R_s[c][1])
    D=(T1*T2*T1-T2*T1*T2).applyfunc(sp.expand)
    ops[nm]=(T1,T2,D)
import pickle; pickle.dump(ops,open('ops.pkl','wb'))
for nm,(T1,T2,D) in ops.items():
    nz=[(i,j) for i in range(D.shape[0]) for j in range(D.shape[1]) if D[i,j]!=0]
    syms=set().union(*[D[i,j].free_symbols for i,j in nz])-{q}
    print(nm,T1.shape,len(nz),syms, sp.factor(D[nz[0]]) if nz else None)
