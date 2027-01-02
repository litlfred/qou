#!/usr/bin/env python3
"""Pre-registration C: does the rank-one projection of the three-strand magnetic/axial
operators change when spectator strands are added (n = 4, 5)?

Checks, exactly over Q (q^{1/2} = 21/20, sympy Rational), for every elementary matrix Y of
End(V^{(x)3}) and x in {E, F, K}: ad^(n)_x(Y (x) 1) == ad^(3)_x(Y) (x) 1, with the same
coproduct and adjoint formulas as rank_projected_moment_probe.py. If all hold, the Casimir of
the n-strand adjoint action restricts to the three-strand one on span{Y (x) 1}, so the rank-one
part of Y (x) 1 is P1(Y) (x) 1 and S', G', mu_p/mu_n, g_A are those of probe A at every n.
"""
import json, sys
import sympy as sp
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from qou_substrate.witness import atomic_write_json  # noqa: E402
from functools import reduce

s = sp.Rational(21, 20)  # q^{1/2}, exact
E = sp.Matrix([[0, 1], [0, 0]]); F = E.T
Kh = sp.diag(s, 1/s); Khi = sp.diag(1/s, s)
kp = lambda *m: reduce(sp.kronecker_product, m)

def gens(n):
    cop = lambda X: sum((kp(*([Khi]*i + [X] + [Kh]*(n-i-1))) for i in range(n)), sp.zeros(2**n))
    dKh, dKhi = kp(*[Kh]*n), kp(*[Khi]*n)
    return cop(E), cop(F), dKh, dKhi

def ads(n):
    dE, dF, dKh, dKhi = gens(n)
    dK, dKi = dKh*dKh, dKhi*dKhi
    return {
        'E': lambda Y: dE*Y*dKhi - dKhi*Y*(dKh*dE*dKhi),
        'F': lambda Y: dF*Y*dKhi - dKhi*Y*(dKh*dF*dKhi),
        'K': lambda Y: dK*Y*dKi,
    }

a3 = ads(3)
out = {"preregistration": "PREREGISTRATION_C_whole_tower.md", "q_half": "21/20", "results": {}}
allok = True
for n in (4, 5):
    an = ads(n); I = sp.eye(2**(n-3)); bad = 0; tested = 0
    for i in range(8):
        for j in range(8):
            Y = sp.zeros(8); Y[i, j] = 1
            for x in ('E', 'F', 'K'):
                lhs = an[x](kp(Y, I)); rhs = kp(a3[x](Y), I)
                tested += 1
                if lhs != rhs: bad += 1
    ok = bad == 0; allok &= ok
    out["results"][f"n{n}"] = {"tested": tested, "mismatches": bad, "pass": ok}
    print(f"n = {n}: {tested} identities ad^(n)_x(Y(x)1) = ad^(3)_x(Y)(x)1, mismatches {bad} ->", "PASS" if ok else "FAIL")

out["conclusion"] = ("rank-one parts of the nucleon operators are level-independent; S', G', "
                     "mu_p/mu_n and g_A equal probe A at n = 4, 5" if allok else "identity fails; see mismatches")
out["q0Anchor"] = "independent"
out["q0AnchorReason"] = "exact over Q at the test point q^(1/2) = 21/20; never reads q0"
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor=False)
atomic_write_json("tower-moment.witness.json", out, indent=1, ensure_ascii=True)
sys.exit(0 if allok else 1)
