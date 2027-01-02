#!/usr/bin/env python3
"""Hueckel (path-graph adjacency) lambda_max ratios of conjugated chains (bean qou-zf1h, milestone qou-zfm0).
Route fixed in computations/benchmarks/PREREGISTRATION_hueckel_zf1h.md (committed before this script). Status: Selected.
Gap of P_N (N even): 4 sin(pi/(2(N+1))) |beta|; lambda_max ratio to butadiene = sin(pi/10) / sin(pi/(2(N+1))).
Exact arithmetic: sin(x) = cos(pi/2 - x), bracketed by rational cuts (exact_cuts.py).

Comparison targets (nm), longest-wavelength strong pi -> pi* maximum. NIST WebBook has no usable UV/Vis maximum for these
four (hexatriene C2235123, octatetraene and beta-carotene C7235407: no UV/Vis; butadiene C106990: one spectrum, of the
allylic cation in acid, peaking at its 200 nm edge). Targets therefore come from one cited textbook source, used as found:
J. McMurry, Organic Chemistry (OpenStax, Houston, 2023, CC BY-NC-SA 4.0), sec. 14.8 (Table 14.2 and text: butadiene 217,
1,3,5-hexatriene 258, 1,3,5,7-octatetraene 290 nm) and sec. 14.9 (beta-carotene 455 nm); no solvent stated there.
https://openstax.org/books/organic-chemistry/pages/14-8-interpreting-ultraviolet-spectra-the-effect-of-conjugation ,
https://openstax.org/books/organic-chemistry/pages/14-9-conjugation-color-and-the-chemistry-of-vision , accessed 2026-12-19.
The range of other reported values is carried in TARGET_RANGE and every sign verdict is checked across it.
"""
from __future__ import annotations
import json
import sys
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from exact_cuts import cos_cut, dec, div, pi_cut  # noqa: E402

PI = pi_cut()


def sin_pi_over(d: int):
    """sin(pi/d) for d >= 2, as cos(pi (d-2)/(2d)); cos decreasing on [0, 2], argument < pi/2."""
    a = (PI[0] * (d - 2) / (2 * d), PI[1] * (d - 2) / (2 * d))
    return (cos_cut(a[1])[0], cos_cut(a[0])[1])


def ratio(N: int):
    return div(sin_pi_over(10), sin_pi_over(2 * (N + 1)))


TARGET = {"butadiene": F(217), "hexatriene": F(258), "octatetraene": F(290), "beta_carotene": F(455)}
TARGET_RANGE = {"butadiene": (F(217), F(217)), "hexatriene": (F(251), F(268)), "octatetraene": (F(290), F(304)),
                "beta_carotene": (F(449), F(455))}
CASES = [("O1_hexatriene/butadiene", 6, "hexatriene"), ("O2_octatetraene/butadiene", 8, "octatetraene"),
         ("O3_beta_carotene/butadiene", 22, "beta_carotene")]
rows = []
for name, N, mol in CASES:
    p = ratio(N)
    o = TARGET[mol] / TARGET["butadiene"]
    o_hi = TARGET_RANGE[mol][1] / TARGET_RANGE["butadiene"][0]
    o_lo = TARGET_RANGE[mol][0] / TARGET_RANGE["butadiene"][1]
    r = (p[0] / o - 1, p[1] / o - 1)
    rows.append(dict(obs=name, N=N, pred=dec(p, 8), target=dec((o, o), 6), rel=dec(r, 4),
                     sign_pass=p[0] > o, sign_pass_whole_range=p[0] > o_hi,
                     magnitude_pass=-F(1, 10) <= r[0] and r[1] <= F(1, 10),
                     magnitude_pass_any_in_range=p[0] / o_hi - 1 <= F(1, 10)))
out = dict(bean="qou-zf1h", preregistration="computations/benchmarks/PREREGISTRATION_hueckel_zf1h.md",
           targets_nm={k: str(v) for k, v in TARGET.items()}, targets_source="McMurry, Organic Chemistry (OpenStax 2023), secs 14.8-14.9",
           rows=rows, sign_test_pass=all(r["sign_pass_whole_range"] for r in rows),
           magnitude_all_pass=all(r["magnitude_pass"] for r in rows))
(HERE / "hueckel-zf1h.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
    reason="reads no value of q0: path-graph adjacency eigenvalues, exact rational cuts"), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
for r in rows: print(r)
print(out["sign_test_pass"], out["magnitude_all_pass"])
