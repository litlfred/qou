#!/usr/bin/env python3
"""Score the remaining preregistered blind-27 molecules from the raw NIST pages
(computations/data/nist-blind27-rest/*.html). Prediction r = a0*(|Q|/alpha)*(1+(pbar-1)/r_q),
fixed in docs/audits/diatomic/2026-12-12-qspiral-catalogue-preregistration.md before any data.
Cross-check r_e against B_e and atomic masses where B_e is printed."""
import sys, pathlib
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2] / "tools/qou-substrate/python"))
from mpmath import mp, mpf, sqrt
from qou_substrate.constants import Q_50_DIGIT_STR
from qou_substrate.codata import value_str
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # canonical compute precision, not a typed dps
# q (proton pin), alpha and a0 come from the corpus constants, not typed literals.
# a0 is the CODATA 2022 value (metres -> angstrom); the earlier typed 0.529177210903 was CODATA 2018 (7e-10 relative shift).
q = mpf(Q_50_DIGIT_STR); alpha = 1/mpf(value_str("inverse fine-structure constant")); a0 = mpf(value_str("Bohr radius"))*mpf(10)**10
Q = (q-1)**2/q; r = sqrt(q+1+1/q)
def pred(pbar): return a0*(Q/alpha)*(1+(pbar-1)/r)
# (name, stratum, pbar, r_e from raw page, B_e, masses)
rows = [
 ("P2",  "A", "3.0", "1.8934", "0.30362", ("30.973762", "30.973762")),
 ("Se2", "A", "4.0", "2.166", "0.08992", ("79.9165", "79.9165")),
 ("Te2", "A", "5.0", "2.5574", "0.039681", ("129.9062", "129.9062")),
 ("ClF", "A", "2.5", "1.628313", "0.516478", ("34.968853", "18.998403")),
 ("BF",  "B", "2.0", "1.2625", "1.507235", ("11.009305", "18.998403")),
 ("B2",  "B", "2.0", "1.590", None, None),
 ("KBr", "B", "4.0", "2.82078", "0.08122109", ("38.963707", "78.918338")),
 ("Si2", "B", "3.0", "2.246", "0.2390", ("27.976927", "27.976927")),
]
for n, s, p, re_, B, m in rows:
    P = pred(mpf(p)); re_ = mpf(re_); err = (P-re_)/re_*100
    chk = ""
    if B:
        m0, m1 = mpf(m[0]), mpf(m[1]); mu = m0*m1/(m0+m1); chk = " Bcheck " + mp.nstr(sqrt(mpf('16.85763')/(mu*mpf(B)))/re_, 5)
    print(f"{n:4s} {s} pbar {p} pred {mp.nstr(P, 5)} r_e {mp.nstr(re_, 8)} err {mp.nstr(err, 3)}% {'PASS' if abs(err)<15 else 'FAIL'}{chk}")
print("IBr: NIST page has no constants table -> UNTESTED")
