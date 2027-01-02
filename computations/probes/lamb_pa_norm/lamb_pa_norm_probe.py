#!/usr/bin/env python3
"""Lamb dipole vertex weight kappa = tr_D(e V)/tr_D(e), V = s0 s1^-1, e = s0 s1 s0 in H_3(q).

Preregistration: PREREGISTRATION.md in this directory (committed before this file).
Exact in Q(q) (sympy); the q0 evaluation uses the precision module. H_3(q) blocks and the
convention-D weights are the ones of lepton_charge_channel_probe.py (PR 10977).
"""
import json
import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

q = sp.symbols('q', positive=True)
S = lambda x: sp.factor(sp.simplify(x))
qi = lambda n: (q**n - q**-n) / (q - 1/q)

# [2,1] block in the seminormal basis: s0 diagonal, s1 from Hecke + braid.
s0 = sp.diag(q, -1/q)
a, c = sp.symbols('a c')
s1g = sp.Matrix([[a, 1], [c, (q - 1/q) - a]])
sols = sp.solve([sp.simplify(s1g.det() + 1), *sp.simplify(s0*s1g*s0 - s1g*s0*s1g)], [a, c], dict=True)
s1 = next(s1g.subs(so).applyfunc(S) for so in sols if sp.simplify(s1g.subs(so) - s0) != sp.zeros(2))
blocks = {'3': (sp.Matrix([[q]]), sp.Matrix([[q]])), '21': (s0, s1),
          '111': (sp.Matrix([[-1/q]]), sp.Matrix([[-1/q]]))}
two = q + 1/q
y = {'3': qi(4) / two**3, '21': qi(2) / two**3, '111': sp.Integer(0)}
for k, (A, B) in blocks.items():
    d = A.shape[0]
    assert sp.simplify(A*A - (q - 1/q)*A - sp.eye(d)) == sp.zeros(d)
    assert sp.simplify(A*B*A - B*A*B) == sp.zeros(d)

tr = lambda f: S(sum(y[k] * f(A, B).trace() for k, (A, B) in blocks.items()))
tr_e = tr(lambda A, B: A*B*A)
tr_eV = tr(lambda A, B: A*B*A*A*B.inv())
kappa = S(tr_eV / tr_e)

out = {"preregistration": "computations/probes/lamb_pa_norm/PREREGISTRATION.md",
       "tr_e": str(tr_e), "tr_eV": str(tr_eV), "kappa": str(kappa)}
k1 = sp.limit(kappa, q, 1)
out["P1_kappa_at_1"] = str(k1)
out["P1_held"] = bool(k1 == 1)
bar = S(kappa.subs(q, 1/q) / kappa)
out["P2_kappa_bar_over_kappa"] = str(bar)
out["P2_held"] = bool(sp.simplify(bar - q**sp.degree(sp.numer(bar), q) / q**sp.degree(sp.denom(bar), q)) == 0
                      or sp.simplify(bar - 1) == 0)
set_compute_dps()
q0 = mp.mpf(Q_50_DIGIT_STR)
kv = mp.mpf(str(sp.N(kappa.subs(q, sp.Rational(Q_50_DIGIT_STR)), 40)))
out["kappa_q0"] = mp.nstr(kv, 20)
out["kappa_sq_minus_1_q0"] = mp.nstr(kv**2 - 1, 20)
out["hbar_q0"] = mp.nstr(1 - 1/q0, 20)
out["P3_failed_as_predicted"] = bool(abs(kv**2 - 1) > mp.mpf('0.01'))
for k_, v in out.items():
    print(f"{k_}: {v}")
from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
             "q0AnchorReason": "evaluates kappa at q0 = Q_50_DIGIT_STR (proton pin)"})
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton")
atomic_write_json(Path(__file__).with_name("lamb-pa-norm.witness.json"), out)
