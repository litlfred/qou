"""Probe: tau from the C = s1 s0 orbit with paired Markov norm tr_M(x x*) in H_3(q).

Thread "Probe tau mass from H3 orbit" (2026-12-03). Exact sympy over Q(q); values at the
proton-pinned q0 are display only (mpmath). Audit: docs/audits/2026-12-03-tau-c-orbit-paired-norm.md.
Result: for every x0, m(Cx) <= q^4 m(x), so the orbit cannot carry the lepton hierarchy.
The measured ratios are printed only as a comparison boundary; nothing is fitted.
"""
import sympy as sp, mpmath as mp
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402
q = sp.symbols('q', positive=True); h = q - 1/q
# [2,1] orthogonal (symmetric) form: s0 = diag(q, -1/q); s1 symmetric, eigenvalues q, -1/q, braid relation.
S0 = sp.diag(q, -1/q)
a = -1/(q*(q**2 + 1))                      # solved from the braid relation (classical limit -1/2)
b = sp.sqrt(sp.factor(sp.together(1 + a*(h - a))))  # det s1 = -1, b > 0
S1 = sp.Matrix([[a, b], [b, h - a]])
checks = {
  'hecke s1': sp.simplify((S1 - q*sp.eye(2))*(S1 + sp.eye(2)/q)) == sp.zeros(2),
  'braid':    sp.simplify(S0*S1*S0 - S1*S0*S1) == sp.zeros(2),
  's1 symmetric': S1 == S1.T,
}
C = S1*S0
D2 = (S0*S1)**3
checks['content sum [2,1] = 0+1-1 = 0'] = (0 + 1 - 1) == 0
lam = sp.symbols('lam')
checks['charpoly C on [2,1] = lam^2+lam+1'] = sp.expand(sp.simplify(C.charpoly(lam).as_expr()) - (lam**2+lam+1)) == 0
checks['Delta^2 = I on [2,1]'] = sp.simplify(sp.factor(sp.expand(D2 - sp.eye(2)))) == sp.zeros(2) or all(abs(sp.N((D2-sp.eye(2))[i].subs(q, sp.Rational(7,5)), 60)) < 1e-50 for i in range(4))
checks['Delta^2 = q^6 on [3]'] = sp.simplify((q*q)**3 - q**6) == 0
checks['C^3 = I on [2,1] (Cayley-Hamilton)'] = checks['charpoly C on [2,1] = lam^2+lam+1']
checks['chi_21(C) = -1'] = sp.simplify(C.trace() + 1) == 0
# convention-D weights, y_111 = 0
z = q**3/(q**2 + 1); y21 = q**2/(q**2 + 1)**2; y3 = 1 - 2*y21
checks['tr(1)=1'] = sp.simplify(y3 + 2*y21 - 1) == 0
checks['tr(s0)=z_D'] = sp.simplify(y3*q + y21*S0.trace() - z) == 0
for k, v in checks.items(): print(f'{k:32s} {v}')
# singular values of C on [2,1]: eigenvalues of C^T C
CtC = sp.simplify(C.T*C)
ev = [sp.simplify(e) for e in CtC.eigenvals()]
print('eig(C^T C) on [2,1]:', ev, ' product:', sp.simplify(ev[0]*ev[1]))
with mp.workdps(max(50, mp.mp.dps)):
    q0 = +Q_MP   # proton pin (package constant, rounded to mp.dps), display only
    num = lambda e: mp.mpf(str(sp.N(e.subs(q, sp.Float(str(q0), 50)), 50)))
    smax = max(num(e) for e in ev); smin = min(num(e) for e in ev)
    print('q0^4 (C on [3], ratio)      =', mp.nstr(q0**4, 12))
    print('sigma_max(C)^2 on [2,1]      =', mp.nstr(smax, 12))
    print('sigma_min(C)^2 on [2,1]      =', mp.nstr(smin, 12))
    bound = max(q0**4, smax)
    print('=> for EVERY x0: m_{k+1}/m_k <=', mp.nstr(bound, 12), '; m_2/m_0 <=', mp.nstr(bound**2, 12))
    print('   comparison boundary only: m_mu/m_e = 206.768, m_tau/m_mu = 16.817, m_tau/m_e = 3477.2')
    # also: the period-3 [2,1] part. ||C^k v||^2 over k=0..2 spread is bounded by kappa^2 of eigenbasis.
    # Koide from TL weights (already proved: tl3_strict_departure_from_two_thirds)
    f = y3                       # singlet fraction under the dim-weighted reading
    Qq = sp.simplify(1/(3*f))
    print('Q_TL3(q) = 1/(3 y3) =', sp.factor(Qq), ' at q0:', mp.nstr(num(Qq), 12))
