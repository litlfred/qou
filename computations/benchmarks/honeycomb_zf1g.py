#!/usr/bin/env python3
"""Carbon colour from the honeycomb spectrum (bean qou-zf1g, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_honeycomb_zf1g.md (committed before this script).
G1 (Proved, graph only): the honeycomb band +-|1 + e^{ik1} + e^{ik2}| vanishes at K = (2pi/3, -2pi/3); checked in Q(sqrt(-3)).
G2 (Conditional): A = pi alpha with alpha from Form C. The Kubo step is not in the corpus (Nair et al. 2008 supplies it).
Comparison target (cited, comparison only): Nair et al., Science 320, 1308 (2008), white-light absorbance 2.3 +- 0.1 %.
"""
from __future__ import annotations
import json
import sys
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exact_cuts import dec, pi_cut  # noqa: E402


class Q3:
    """a + b*s with s^2 = -3, a, b rational."""
    def __init__(self, a, b=0): self.a, self.b = F(a), F(b)
    def __add__(self, o): return Q3(self.a + o.a, self.b + o.b)
    def __mul__(self, o): return Q3(self.a * o.a - 3 * self.b * o.b, self.a * o.b + self.b * o.a)
    def conj(self): return Q3(self.a, -self.b)
    def is_zero(self): return self.a == 0 and self.b == 0


w = Q3(F(-1, 2), F(1, 2))                  # e^{2 pi i/3}
f_K = Q3(1) + w + w.conj()                 # 1 + e^{i 2pi/3} + e^{-i 2pi/3}
f_Gamma = Q3(3)                            # k = 0: band edge at +-3|beta|
assert (w * w * w).a == 1 and (w * w * w).b == 0
G1_gap_zero = f_K.is_zero()

W = json.loads((HERE.parent / "master-atlas-80dps.witness.json").read_text())["data"]
alpha_inv = F(str(W["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]))
PI = pi_cut()
A = (PI[0] / alpha_inv * 100, PI[1] / alpha_inv * 100)   # percent
A_obs, sig = F("2.3"), F("0.1")
G2_pass = abs(A[0] - A_obs) <= sig and abs(A[1] - A_obs) <= sig
out = dict(bean="qou-zf1g", preregistration="computations/benchmarks/PREREGISTRATION_honeycomb_zf1g.md",
           G1=dict(route="Proved (graph only)", f_at_K=[str(f_K.a), str(f_K.b)], band_width_at_Gamma="3|beta|",
                   gap_zero=G1_gap_zero, passed=G1_gap_zero),
           G2=dict(route="Conditional (Form C alpha; Kubo step from literature)", A_pred_percent=dec(A, 8),
                   A_obs_percent="2.3", sigma_percent="0.1", residual_pp=dec((A[0] - A_obs, A[1] - A_obs), 4), passed=G2_pass))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
(HERE / "honeycomb-zf1g.witness.json").write_text(json.dumps(_payload, indent=2) + "\n")
print(out)
