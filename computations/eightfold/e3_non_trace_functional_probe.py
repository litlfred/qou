# PREREGISTERED (written before evaluation). Exact sympy, no floats, no measured values.
# Backup route 2 of E3: NON-TRACE basis-independent functionals of the vertex word on the 3-dim Burau module.
# Candidate vertices: same nine as e3_vertex_trace_ratio_probe.py. Words W_g = s0^{2g} G, g=1,2,3.
# Functionals (fixed here): e2(W) = second elementary symmetric function of eigenvalues (trace of Lambda^2),
#   det(W), and e2/det. Ratios between g=2 (or 3) and g=1 for e2, and for e2/det.
# Search space does not contain the target by construction (no [3][4] form is built in).
# Success (Conditional only): a ratio equals 2[3][4]-1 as a rational function of q. Weaker: value 23 at q=1.
# Selection hazard counted: 9 vertices x 4 ratios = 36 forms; value-23 coincidence at q=1 alone is not credited.
from sympy import Matrix, symbols, simplify, cancel, limit
q=symbols('q',positive=True); t=q**2
s0=Matrix([[1-t,t,0],[1,0,0],[0,0,1]]); s1=Matrix([[1,0,0],[0,1-t,t],[0,1,0]])
qn=lambda n:(q**n-q**-n)/(q-q**-1)
target=cancel(2*qn(3)*qn(4)-1)
V=s0*s1.inv()
C={'V':V,'Vinv':V.inv(),'s0':s0,'s1':s1,'s0inv':s0.inv(),'s1inv':s1.inv(),'s0s1':s0*s1,'s1s0':s1*s0,'s0s1s0':s0*s1*s0}
def e2(W): return cancel(((W.trace())**2-(W*W).trace())/2)
hits=0;total=0;q1=0
for k,G in C.items():
    W={g:(s0**(2*g))*G for g in (1,2,3)}
    E={g:e2(W[g]) for g in W}; D={g:cancel(W[g].det()) for g in W}
    forms={'e2(2)/e2(1)':(E[2],E[1]),'e2(3)/e2(1)':(E[3],E[1]),
           'e2/det(2)/(1)':(cancel(E[2]/D[2]),cancel(E[1]/D[1])),'e2/det(3)/(1)':(cancel(E[3]/D[3]),cancel(E[1]/D[1]))}
    for n,(a,b) in forms.items():
        total+=1
        if simplify(b)==0: print(k,n,"den=0"); continue
        r=cancel(a/b); ex=simplify(r-target)==0; v=simplify(r.subs(q,1)) if True else None
        hits+=ex; q1+=(v==23)
        print(k,n,"exact:",ex,"| q=1:",v)
print("forms",total,"exact matches",hits,"value-23 at q=1",q1)
raise SystemExit(0)
