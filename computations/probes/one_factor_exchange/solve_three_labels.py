"""Exact at q = 11/10 and 3/2: all 27 blocks, free symmetric numbers; expected only the scalar. Independent check."""
import sympy as sp, itertools
q=sp.symbols('q',positive=True)
b=sp.symbols('b_SSS b_AAS b_ASA b_SAA')
K=sp.kronecker_product
def reps(t):
    return {'triv':(sp.Matrix([[1]]),sp.Matrix([[1]])),'sgn':(sp.Matrix([[-t]]),sp.Matrix([[-t]])),
            'std':(sp.Matrix([[-t,1],[0,1]]),sp.Matrix([[1,0],[t,-t]]))}
def PA(g,t): return (g+t*sp.eye(g.shape[0]))/(1+t)
def PS(g,t): return (sp.eye(g.shape[0])-g)/(1+t)
ts=[q**2,q**2,q**-2]
wmap={(1,1,1):1,(1,0,0):1,(0,1,0):1,(0,0,1):1,(0,0,0):b[0],(1,1,0):b[1],(1,0,1):b[2],(0,1,1):b[3]}
def T3(gs):
    tot=sp.zeros(1,1)*0; tot=None
    for ch in itertools.product([1,0],repeat=3):
        M=None
        for c,g,t in zip(ch,gs,ts):
            P=PA(g,t) if c else PS(g,t); M=P if M is None else K(M,P)
        tot=wmap[ch]*M if tot is None else tot+wmap[ch]*M
    return tot
eqs={}
for names in itertools.product(['triv','sgn','std'],repeat=3):
    R=[reps(t)[n] for t,n in zip(ts,names)]
    A=T3([r[0] for r in R]); B=T3([r[1] for r in R])
    d=(A*B*A-B*A*B)
    eqs[names]=[sp.numer(sp.together(x)) for x in d if sp.simplify(x)!=0]
allE=[e for v in eqs.values() for e in v]
# solve at a generic numeric q to see solution set
for qv in [sp.Rational(11,10), sp.Rational(3,2)]:
    E=[sp.expand(e.subs(q,qv)) for e in allE]
    print(qv, sp.solve(E,b,dict=True))
import pickle; pickle.dump({k:[str(e) for e in v] for k,v in eqs.items()},open('eqs3.pkl','wb'))
