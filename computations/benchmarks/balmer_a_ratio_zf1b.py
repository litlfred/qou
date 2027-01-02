#!/usr/bin/env python3
"""Balmer Einstein-A ratio A(3->2)/A(4->2) (bean qou-zf1b, observable O2, milestone qou-zfm0).

Route fixed in computations/benchmarks/PREREGISTRATION_balmer_a_ratio_zf1b.md (committed before
this script). Route D: the exact Coulomb dipole table (radial integrals in closed form, the same
formulas as computations/probes/hydrogen_oscillator_strengths_predict.py of PR 15815), recomputed
here in Fraction arithmetic, with the 1/n^2 ladder. Status: Selected. Infinite nuclear mass,
nonrelativistic. The time unit cancels in the ratio.

Comparison target: NIST ASD (SRD 78), Lines form, H I, summed rows 2-3 and 2-4, column Aki,
https://physics.nist.gov/cgi-bin/ASD/lines1.pl?spectra=H+I&limits_type=0&low_w=&upp_w=&unit=1&format=3&line_out=0&en_unit=1&output=0&page_size=15&show_obs_wl=1&A_out=0&intens_out=on&allowed_out=1&forbid_out=1&conf_out=on&term_out=on&enrg_out=on&J_out=on&g_out=on
accessed 2026-12-19 (the live form returned a server error at run time; the two summed rows were read from the NIST ASD export committed by PR 15815, computations/data/nist-asd-h1/h1-lines.tsv, rows 656.2819 nm and 486.1333 nm). Two numbers, comparison only.
"""
from __future__ import annotations
import json
import sys
from fractions import Fraction as F
def factorial(n: int) -> int:
    r = 1
    for _i in range(2, n + 1):
        r *= _i
    return r


def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    r = 1
    for _i in range(1, k + 1):
        r = r * (n - k + _i) // _i
    return r
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent


def radial_poly(n, l):
    k = n - l - 1
    c = [F((-1) ** j * comb(k + 2 * l + 1, k - j)) * F(2, n) ** j / factorial(j) for j in range(k + 1)]
    a = F(2, n)
    norm = sum(x * y * factorial(2 * l + i + j + 2) / a ** (2 * l + i + j + 3)
               for i, x in enumerate(c) for j, y in enumerate(c))
    return 1 / norm, c


def R2(n, l, n2, l2):
    na, ca = radial_poly(n, l)
    nb, cb = radial_poly(n2, l2)
    a = F(1, n) + F(1, n2)
    tot = sum(x * y * factorial(l + i + l2 + j + 3) / a ** (l + i + l2 + j + 4)
              for i, x in enumerate(ca) for j, y in enumerate(cb))
    return tot ** 2 * na * nb


def f_line(n, l, n2, l2):  # absorption oscillator strength, lower nl to upper n2 l2
    dE = (F(1, n * n) - F(1, n2 * n2)) / 2
    return F(2, 3) * dE * F(max(l, l2), 2 * l + 1) * R2(n, l, n2, l2)


def f_shell(n, n2):
    return sum(F(2 * l + 1, n * n) * f_line(n, l, n2, l2)
               for l in range(n) for l2 in (l - 1, l + 1) if 0 <= l2 < n2)


def dec(x, k=8):
    s = "-" if x < 0 else ""
    x = abs(x)
    i = int(x)
    return f"{s}{i}.{int((x - i) * 10 ** k + F(1, 2)):0{k}d}"


nu = {n: F(1, 4) - F(1, n * n) for n in (3, 4)}
g = {n: 2 * n * n for n in (2, 3, 4)}
f23, f24 = f_shell(2, 3), f_shell(2, 4)
# A(n -> 2) = const * nu^2 * (g_2 / g_n) * f(2 -> n)
O2 = (nu[3] / nu[4]) ** 2 * F(g[4], g[3]) * f23 / f24
out = dict(bean="qou-zf1b", observable="O2 = A(3->2)/A(4->2)",
           preregistration="computations/benchmarks/PREREGISTRATION_balmer_a_ratio_zf1b.md",
           route="D: exact Coulomb dipole table + 1/n^2 ladder (Selected)",
           f_2_3=str(f23), f_2_4=str(f24), f_2_3_dec=dec(f23), f_2_4_dec=dec(f24),
           O2_pred_exact=str(O2), O2_pred=dec(O2))
# NIST summed-row Aki (s^-1), filled in after the prediction above was committed
NIST_A = {3: "4.4101e7", 4: "8.4193e6"}
if all(NIST_A.values()):
    O2_nist = F(NIST_A[3]) / F(NIST_A[4])
    rel = O2 / O2_nist - 1
    out.update(NIST_Aki_3_2=NIST_A[3], NIST_Aki_4_2=NIST_A[4], O2_nist=dec(O2_nist), rel=dec(rel, 6),
               bar="0.05", passed=abs(rel) <= F(5, 100))
(HERE / "balmer-a-ratio-zf1b.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
    reason="reads no value of q0: exact Coulomb dipole radial integrals in closed form, rationals only"), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
print(json.dumps(out, indent=1))
