#!/usr/bin/env python3
"""Noble-gas ionization peaks, ordinal test (bean qou-zf2c, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_noble_ie_zf2c.md (committed before this script). Status: Selected
(rem:noble-gas-ionization-affinity is a remark, not a proved statement), so this run does not close the bean.
Comparison target: NIST Atomic Spectra Database (SRD 78), first ionization energies of the neutral atoms (eV),
https://physics.nist.gov/cgi-bin/ASD/ie.pl?spectra=H-Fr&units=1 , accessed 2026-12-19. One column, cited, comparison only.
The test is ordinal: only comparisons between these values are used, as exact rationals.
"""
from __future__ import annotations
import json
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
IE = {
    1: ("H", "13.598434599702"), 2: ("He", "24.587389011"), 3: ("Li", "5.391714996"), 4: ("Be", "9.322699"),
    5: ("B", "8.298019"), 6: ("C", "11.2602880"), 7: ("N", "14.53413"), 8: ("O", "13.618055"), 9: ("F", "17.42282"),
    10: ("Ne", "21.564541"), 11: ("Na", "5.13907696"), 12: ("Mg", "7.646236"), 13: ("Al", "5.985769"),
    14: ("Si", "8.15168"), 15: ("P", "10.486686"), 16: ("S", "10.3600167"), 17: ("Cl", "12.967633"),
    18: ("Ar", "15.7596119"), 19: ("K", "4.34066373"), 20: ("Ca", "6.1131549210"), 21: ("Sc", "6.56149"),
    22: ("Ti", "6.828120"), 23: ("V", "6.746187"), 24: ("Cr", "6.76651"), 25: ("Mn", "7.4340380"),
    26: ("Fe", "7.9024681"), 27: ("Co", "7.88101"), 28: ("Ni", "7.639878"), 29: ("Cu", "7.726380"),
    30: ("Zn", "9.394197"), 31: ("Ga", "5.9993020"), 32: ("Ge", "7.899435"), 33: ("As", "9.78855"),
    34: ("Se", "9.752368"), 35: ("Br", "11.81381"), 36: ("Kr", "13.9996055"), 37: ("Rb", "4.1771281"),
    38: ("Sr", "5.69486745"), 39: ("Y", "6.21726"), 40: ("Zr", "6.634126"), 41: ("Nb", "6.75885"),
    42: ("Mo", "7.09243"), 43: ("Tc", "7.11938"), 44: ("Ru", "7.36050"), 45: ("Rh", "7.45890"),
    46: ("Pd", "8.336839"), 47: ("Ag", "7.576234"), 48: ("Cd", "8.993820"), 49: ("In", "5.7863558"),
    50: ("Sn", "7.343918"), 51: ("Sb", "8.608389"), 52: ("Te", "9.009808"), 53: ("I", "10.451236"),
    54: ("Xe", "12.1298437"), 55: ("Cs", "3.89390572743"), 56: ("Ba", "5.2116646"), 57: ("La", "5.5769"),
    58: ("Ce", "5.5386"), 59: ("Pr", "5.4702"), 60: ("Nd", "5.52475"), 61: ("Pm", "5.58187"), 62: ("Sm", "5.643722"),
    63: ("Eu", "5.670385"), 64: ("Gd", "6.14980"), 65: ("Tb", "5.8638"), 66: ("Dy", "5.939061"),
    67: ("Ho", "6.0215"), 68: ("Er", "6.1077"), 69: ("Tm", "6.184402"), 70: ("Yb", "6.254160"),
    71: ("Lu", "5.425871"), 72: ("Hf", "6.825070"), 73: ("Ta", "7.549571"), 74: ("W", "7.86403"),
    75: ("Re", "7.83352"), 76: ("Os", "8.43823"), 77: ("Ir", "8.96702"), 78: ("Pt", "8.95883"),
    79: ("Au", "9.225554"), 80: ("Hg", "10.437504"), 81: ("Tl", "6.1082873"), 82: ("Pb", "7.4166799"),
    83: ("Bi", "7.285516"), 84: ("Po", "8.418070"), 85: ("At", "9.31751"), 86: ("Rn", "10.74850"),
    87: ("Fr", "4.0727411"),
}
E = {z: F(v) for z, (_, v) in IE.items()}
NOBLE = [2, 10, 18, 36, 54, 86]
PERIODS = [(1, 2), (3, 10), (11, 18), (19, 36), (37, 54), (55, 86)]
o1 = []
for z in NOBLE:
    left = z - 1 if z > 2 else 1
    ok = E[z] > E[z + 1] and E[z] > E[left]
    o1.append(dict(Z=z, symbol=IE[z][0], IE=IE[z][1], left=IE[left][0], right=IE[z + 1][0], local_max=ok))
o2, o3 = [], []
for (a, b), z in zip(PERIODS, NOBLE):
    zmax = max(range(a, b + 1), key=lambda k: E[k])
    o2.append(dict(period=f"{a}-{b}", period_max_atom=IE[zmax][0], noble=IE[z][0], passed=zmax == z))
    # control: the largest IE among the non-noble atoms of the period, and whether a full-d atom is it
    zc = max((k for k in range(a, b + 1) if k != z), key=lambda k: E[k])
    o3.append(dict(period=f"{a}-{b}", runner_up=IE[zc][0], runner_up_IE=IE[zc][1]))
d_closed = {30: "Zn", 48: "Cd", 80: "Hg"}
o3_control = {s: dict(IE=IE[z][1], period_max=False if z not in [max(range(a, b + 1), key=lambda k: E[k]) for a, b in PERIODS] else True,
                      local_max=E[z] > E[z - 1] and E[z] > E[z + 1]) for z, s in d_closed.items()}
out = dict(bean="qou-zf2c", preregistration="computations/benchmarks/PREREGISTRATION_noble_ie_zf2c.md",
           O1=o1, O1_pass=all(r["local_max"] for r in o1), O2=o2, O2_pass=all(r["passed"] for r in o2),
           O3_unscored=dict(runner_up_per_period=o3, closed_d=o3_control))
(HERE / "noble-ie-zf2c.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
    reason="reads no value of q0: ordinal test on shell closures, integers only"), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
print(json.dumps(out, indent=1))
