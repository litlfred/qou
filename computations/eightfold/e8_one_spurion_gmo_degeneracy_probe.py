"""E8 preregistered probe: do GMO / Coleman-Glashow relations discriminate one-spurion breakings?
Preregistration (written before running): at leading order every single-spurion breaking
m_s = r*mhat gives mass^2 matrix entries linear in (mhat, m_s). Claim (scope-a): GMO
4mK^2 = 3 m_eta^2 + m_pi^2 holds identically in r, so it cannot select r; the only
discriminant is the ratio mK^2/mpi^2 = (1+r)/2 itself. Exact sympy, no floats, no measured input."""
import sympy as sp
B,mh,r=sp.symbols('B mhat r',positive=True)
ms=r*mh
mpi2=2*B*mh
mK2=B*(mh+ms)
meta2=sp.Rational(2,3)*B*(mh+2*ms)   # LO eta_8
gmo=sp.simplify(4*mK2-(3*meta2+mpi2))
ratio=sp.simplify(mK2/mpi2)
checks=[
 ("GMO identity independent of r", gmo==0),
 ("mK2/mpi2 = (1+r)/2", sp.simplify(ratio-(1+r)/2)==0),
 ("ratio determines r uniquely", sp.solve(sp.Eq(ratio,sp.Symbol('x')),r)==[2*sp.Symbol('x')-1]),
]
for n,ok in checks: print(("PASS " if ok else "FAIL ")+n)
raise SystemExit(0 if all(ok for _,ok in checks) else 1)
