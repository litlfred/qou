"""q-ring energy probe R1-R3 (preregistration docs/audits/2026-12-06-q-ring-energy-preregistration.md).
Exact sympy; no measured values. Candidates for the q-log in E = (1/2) rho G^2 R (L - kappa)."""
import sympy as sp
q, x, p, a, R, kap = sp.symbols('q x p a R kappa', positive=True)
# Candidate logs
logA = (x**(1-q) - 1)/(1-q)            # Tsallis q-log
logB = sp.log(x)                        # classical log, cutoff a_q = a*(q-1)**p
# R1: limit q->1
limA = sp.limit(logA, q, 1)
assert sp.simplify(limA - sp.log(x)) == 0
print("R1 A: ln_q(x) -> ln x  (limit exists, kappa unchanged)")
# cutoff-tied: L = ln(8R/(a (q-1)^p))
LB = sp.log(8*R/a) - p*sp.log(q-1)
print("R1 B: log divergence at q=1 unless p=0:", sp.limit(LB.subs({R:1,a:1}), q, 1, '+'))
# R2: pole order at q=1 of E/(rho G^2 R) with L-kappa
for name, L in (("A", logA.subs(x, 8*R/a)), ("B(p=1)", LB.subs(p, 1))):
    Lval = sp.simplify(L)
    try:
        lim = sp.limit(Lval.subs({R:3,a:1}), q, 1, '+')
    except Exception as e:
        lim = repr(e)
    print("R2", name, "limit q->1+:", lim)
# B has only a log singularity, not a simple pole 1/(q-1)
print("R2 B: singularity is log, not 1/(q-1): ratio L*(q-1) ->", sp.limit((LB.subs({p:1,R:3,a:1}))*(q-1), q, 1, '+'))
# R3: dimension: [rho]=M L^-3, [G]=L^2 T^-1, [R]=L -> M L^2 T^-2 (energy)
M,Lc,T = sp.symbols('M L T', positive=True)
dim = (M*Lc**-3)*(Lc**2/T)**2*Lc
assert sp.simplify(dim - M*Lc**2/T**2) == 0
print("R3: rho G^2 R has energy dimension iff [G]=L^2/T: OK")
# the pole: a 1/(q-1) arises only from c_q prefactor, not from the log
cq = 1/(q-1)
print("R2 c_q*(L-kappa) pole order:", sp.limit((q-1)*cq*(logA.subs(x,8*3)-sp.Rational(7,4)), q, 1, '+') != 0)
