"""Front G probe (2026-12-04): flavour C1 vs the labelled colour x weak trace.
Independent U_q(sl2) R-matrix on (C^2)^3; exact sympy; no measured values.
Audit: docs/audits/2026-12-04-flavour-c1-labelled-trace.md. Lean: QOU/Nuclear/FlavourC1LabelledTrace.lean.
Run: python3 -I computations/probes/flavour/c1_labelled_trace_probe.py
"""
import sympy as sp
q=sp.symbols('q',positive=True)
h=q-1/q
I2=sp.eye(2)
# basis u=0 (K=q), d=1 (K=1/q); pair index 2*a+b
R=sp.zeros(4,4)
R[0,0]=q; R[3,3]=q
# R(ud)=du ; R(du)=ud + h du   (columns = images)
R[2,1]=1; R[1,2]=1; R[2,2]=h
assert sp.simplify(R*R - h*R - sp.eye(4))==sp.zeros(4,4)
s1=sp.kronecker_product(R,I2); s2=sp.kronecker_product(I2,R)
K=sp.diag(q,1/q); K3=sp.kronecker_product(K,K,K)
assert sp.simplify(K3*s1-s1*K3)==sp.zeros(8,8)
V=s1*s2.inv(); V3=sp.simplify(V**3)
w=lambda i:[(i>>2)&1,(i>>1)&1,i&1].count(0)  # number of u's
def trW(M,nu): return sp.simplify(sum(M[i,i] for i in range(8) if w(i)==nu))
P=q**12-3*q**10+3*q**8-5*q**6+3*q**4-3*q**2+1
tp,tn=trW(V3,2),trW(V3,1)
print('trWp',sp.factor(tp),' trWn-trWp',sp.simplify(tn-tp),' vs -P/q^6',sp.simplify(tp+P/q**6))
chi3=trW(V3,3); chi21=sp.simplify(tp-chi3)
print('chi3',chi3,'chi21',sp.factor(chi21))
br=(q+1/q)**3
epsP=q*tp/br; epsN=tn/q/br
fV3=(q**2-1)*P/(q**4*(q**2+1)**3)
print('C1 = fV3 ?',sp.simplify(epsN-epsP-fV3))
markov=sp.simplify(sp.trace(K3*V3)/br)
print('markov',sp.factor(markov))
# derivative (Cartan H) insertion, full space and nucleon sector
H3=sp.diag(*[w(i)-(3-w(i)) for i in range(8)])  # 2T3
full=sp.simplify(sp.trace(K3*H3*V3)/br)
nuc=sp.simplify(sum((K3*H3*V3)[i,i] for i in range(8) if w(i) in (1,2))/br)
print('nucleon-sector 2T3 insertion + C1 =',sp.simplify(nuc+(epsN-epsP)))
print('full 2T3 insertion',sp.factor(full),' minus nucleon',sp.factor(sp.simplify(full-nuc)))
# check: q d/ds of [d]_{q^s} trick
