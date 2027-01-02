#!/usr/bin/env python3
"""ln k0(1s) of hydrogen from the closed-form 1s->np dipole oscillator strengths.

Not a preregistered probe: a reproduction check of a textbook quantity (Bethe and Salpeter,
Quantum Mechanics of One- and Two-Electron Atoms, section 71; value 2.984128555765... in
Drake and Swainson 1990). It was first run as a scratch script before this file was written.
Inputs: the Coulomb problem only (atomic units, Z = 1). No measured value.

  ln k0 = ln 2 + [ sum_n f_n dE_n^2 ln dE_n + int f(E) E'^2 ln E' dE ] / (4/3),
  f_n = 2^8 n^5 (n-1)^(2n-4) / (3 (n+1)^(2n+4)),   dE_n = (1 - 1/n^2)/2,
  df/dE = 2^8 exp(-(4/k) arctan k) / (3 (1+k^2)^4 (1 - exp(-2 pi/k))),  E' = (1+k^2)/2,
and the denominator 4/3 = sum f dE^2 is the dipole sum rule 2 pi |psi(0)|^2 (times 2/3).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

set_compute_dps()


def f_bound(n):
    n = mp.mpf(n)
    return 2**8 * n**5 * (n - 1)**(2*n - 4) / (3 * (n + 1)**(2*n + 4))


def f_cont(k):
    return 2**8 * mp.exp(-4 / k * mp.atan(k)) / (3 * (1 + k**2)**4 * (1 - mp.exp(-2 * mp.pi / k)))


dEb = lambda n: (1 - 1 / mp.mpf(n)**2) / 2
dEc = lambda k: (1 + k**2) / 2
trk = mp.nsum(f_bound, [2, mp.inf]) + mp.quad(lambda k: f_cont(k) * k, [0, 1, 10, mp.inf])
den = (mp.nsum(lambda n: f_bound(n) * dEb(n)**2, [2, mp.inf])
       + mp.quad(lambda k: f_cont(k) * dEc(k)**2 * k, [0, 1, 10, mp.inf]))
num = (mp.nsum(lambda n: f_bound(n) * dEb(n)**2 * mp.log(dEb(n)), [2, mp.inf])
       + mp.quad(lambda k: f_cont(k) * dEc(k)**2 * mp.log(dEc(k)) * k, [0, 1, 10, mp.inf]))
lnk0 = num / den + mp.log(2)
out = {"trk_sum": mp.nstr(trk, 30), "dipole_sum_rule": mp.nstr(den, 30),
       "ln_k0_1s_Ry": mp.nstr(lnk0, 25), "literature": "2.984128555765 (Drake-Swainson 1990)"}
for k, v in out.items():
    print(f"{k}: {v}")
out.update({"q0Anchor": "independent", "q0AnchorReason": "Coulomb problem in atomic units only; no q0"})
from qou_substrate.witness import WitnessBuilder as _WB
_WB.stamp_staleness_metadata(out, script_path=__file__, engine="mpmath", q0_anchor=False)
atomic_write_json(Path(__file__).with_name("bethe-log-exact.witness.json"), out)
