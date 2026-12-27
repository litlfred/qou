"""A4 of PREREGISTRATION.md (bean qou-078y): exact check, convention-D Markov weights on H_2.

tr(1) = 1, tr(sigma) = z_D = q^3/(q^2+1). Write tr = A chi_(2) + B chi_(1,1), chi_(2)(sigma) = q,
chi_(1,1)(sigma) = -1/q. Then t_k = tr(sigma^k) = A q^k + B (-1/q)^k. Prints A, B and t0 t2 - t1^2
as rational functions of q (sympy, exact), and checks the Lean identity AB(q + 1/q)^2.
The value at q0 is printed only to show the sign; it enters no proof.
"""
import json, os
import sympy as sp
from qou_substrate.precision import set_compute_dps
from qou_substrate.constants import Q_50_DIGIT_STR

set_compute_dps(30)
q = sp.symbols("q", positive=True)
A, B = sp.symbols("A B")
z = q**3 / (q**2 + 1)
sol = sp.solve([A + B - 1, A*q - B/q - z], [A, B], dict=True)[0]
Aq, Bq = sp.factor(sol[A]), sp.factor(sol[B])
t = lambda k: Aq*q**k + Bq*(-1/q)**k
disc = sp.factor(sp.simplify(t(0)*t(2) - t(1)**2))
lean_form = sp.factor(Aq*Bq*(q + 1/q)**2)
assert sp.simplify(disc - lean_form) == 0
q0 = sp.Rational(Q_50_DIGIT_STR) if "." not in Q_50_DIGIT_STR else sp.nsimplify(sp.Float(Q_50_DIGIT_STR, 50), rational=True)
vals = {k: sp.N(e.subs(q, q0), 30) for k, e in [("A", Aq), ("B", Bq), ("disc", disc)]}
zeros_B = sp.solve(sp.numer(Bq), q)
out = {
  "A": str(Aq), "B": str(Bq), "t0t2_minus_t1sq": str(disc),
  "equals_lean_AB_q_plus_qinv_sq": True,
  "B_numerator_positive_real_zeros": [str(r) for r in zeros_B if r.is_positive],
  "at_q0": {k: str(v) for k, v in vals.items()},
  "q0_source": "qou_substrate.constants.Q_50_DIGIT_STR (proton pin)",
}
print(json.dumps(out, indent=1))
json.dump(out, open(os.path.join(os.path.dirname(__file__), "probe.out.json"), "w"), indent=1)
