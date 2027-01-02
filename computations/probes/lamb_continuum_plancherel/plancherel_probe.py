#!/usr/bin/env python3
"""Probe for PREREGISTRATION.md in this directory (pushed before this file)."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps()
dfdE = lambda k: 2**8 * mp.exp(-4 / k * mp.atan(k)) / (3 * (1 + k**2)**4 * (1 - mp.exp(-2 * mp.pi / k)))
mu = lambda b, s: 4 * mp.sinh(2 * mp.pi * b * s) * mp.sinh(2 * mp.pi * s / b)
ks = [mp.mpf(x) for x in ('0.2', '0.5', '1', '2', '5', '10', '20')]

# H_A: grid over b and c (s = c/k); spread of dfdE/mu*(1+k^2)^4 over k
best = None
for bi in range(1, 21):
    b = mp.mpf(bi) / 20
    for ci in range(1, 41):
        c = mp.mpf(ci) / 20
        vals = [dfdE(k) / mu(b, c / k) * (1 + k**2)**4 for k in ks]
        spread = (max(vals) - min(vals)) / abs(sum(vals) / len(vals))
        if best is None or spread < best[0]:
            best = (spread, b, c)
H_A_fails = best[0] > mp.mpf('0.10')

# H_B: Sommerfeld factor identities
errB = mp.mpf(0)
for k in ks:
    eta = 1 / k
    som = 2 * mp.pi * eta / (1 - mp.exp(-2 * mp.pi * eta))
    g2 = abs(mp.gamma(1 + 1j * eta))**2
    errB = max(errB, abs(som - g2 * mp.exp(mp.pi * eta)) / som,
               abs(g2 - mp.pi * eta / mp.sinh(mp.pi * eta)) / g2)
H_B_holds = errB < mp.mpf(10)**(-30)

# H_C: b^2 = -i ln(q0)/pi
q0 = mp.mpf(Q_50_DIGIT_STR)
b2 = -1j * mp.log(q0) / mp.pi
b = mp.sqrt(b2)
H_C_holds = (abs(mp.im(b)) > mp.mpf('1e-6')) and (abs(abs(b) - 1) > mp.mpf('1e-6'))

out = {"H_A_best_spread": mp.nstr(best[0], 6), "H_A_best_b": mp.nstr(best[1], 4),
       "H_A_best_c": mp.nstr(best[2], 4), "H_A_fails_as_predicted": bool(H_A_fails),
       "H_B_max_rel_err": mp.nstr(errB, 5), "H_B_holds": bool(H_B_holds),
       "H_C_b": mp.nstr(b, 12), "H_C_abs_b": mp.nstr(abs(b), 12),
       "H_C_holds_q0_outside_modular_double": bool(H_C_holds)}
for k_, v in out.items():
    print(f"{k_}: {v}")
from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
             "q0AnchorReason": "evaluates at q0 = Q_50_DIGIT_STR (proton pin)"})
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor="proton")
atomic_write_json(Path(__file__).with_name("plancherel.witness.json"), out)
