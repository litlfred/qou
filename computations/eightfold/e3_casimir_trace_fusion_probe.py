# E3 backup construction: Casimir trace on the sl2 fusion V_3 (x) V_4, divided by dim_q V_3.
# Preregistered target form 2[3][4]-1 enters ONLY as the comparison, not in the construction.
from sympy import symbols, simplify, Rational, expand
q=symbols('q',positive=True)
qn=lambda n:(q**n-q**-n)/(q-q**-1)
def cas(d):       # d = module dimension; classical j(j+1)=(d^2-1)/4 ; q-version: [d]-type Casimir c_d=(q^d+q^-d-2)/(q-q^-1)^2 *? use symmetric form
    return (q**d+q**-d-2)/(q-q**-1)**2
for name,Cf in (("classical (d^2-1)/4",lambda d:Rational(d*d-1,4)),("q: (q^d+q^-d-2)/(q-1/q)^2",cas)):
    for (a,b) in [(3,4),(3,3),(2,3),(4,5),(2,4)]:
        chans=[a+b-1-2*k for k in range(min(a,b))]
        tr=sum(qn(d)*Cf(d) for d in chans) if name[0]=='q' else sum(d*Cf(d) for d in chans)
        val=tr/(qn(a) if name[0]=='q' else a)
        tgt=(2*qn(a)*qn(b)-1) if name[0]=='q' else 2*a*b-1
        diff=simplify(val-tgt)
        print(name,(a,b),"match" if diff==0 else "no", (val.subs(q,2) if name[0]=="q" else val), "tgt", (tgt.subs(q,2) if name[0]=="q" else tgt))
