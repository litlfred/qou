#!/usr/bin/env python3
"""Score the remaining preregistered blind-27 molecules from the raw NIST pages
(computations/data/nist-blind27-rest/*.html). Prediction r = a0*(|Q|/alpha)*(1+(pbar-1)/r_q),
fixed in docs/audits/diatomic/2026-12-12-qspiral-catalogue-preregistration.md before any data.
Cross-check r_e against B_e and atomic masses where B_e is printed."""
from mpmath import mp, mpf, sqrt
mp.dps = 30
q = mpf('1.1099785827513808'); alpha = 1/mpf('137.035999177'); a0 = mpf('0.529177210903')
Q = (q-1)**2/q; r = sqrt(q+1+1/q)
def pred(pbar): return a0*(Q/alpha)*(1+(pbar-1)/r)
# (name, stratum, pbar, r_e from raw page, B_e, masses)
rows = [
 ("P2",  "A", 3.0, 1.8934, 0.30362, (30.973762, 30.973762)),
 ("Se2", "A", 4.0, 2.166, 0.08992, (79.9165, 79.9165)),
 ("Te2", "A", 5.0, 2.5574, 0.039681, (129.9062, 129.9062)),
 ("ClF", "A", 2.5, 1.628313, 0.516478, (34.968853, 18.998403)),
 ("BF",  "B", 2.0, 1.2625, 1.507235, (11.009305, 18.998403)),
 ("B2",  "B", 2.0, 1.590, None, None),
 ("KBr", "B", 4.0, 2.82078, 0.08122109, (38.963707, 78.918338)),
 ("Si2", "B", 3.0, 2.246, 0.2390, (27.976927, 27.976927)),
]
for n, s, p, re_, B, m in rows:
    P = pred(mpf(p)); err = (P-re_)/re_*100
    chk = ""
    if B:
        mu = m[0]*m[1]/(m[0]+m[1]); chk = " Bcheck %.4f" % float(sqrt(mpf('16.85763')/(mu*B))/re_)
    print(f"{n:4s} {s} pbar {p} pred {float(P):.4f} r_e {re_} err {float(err):+.1f}% {'PASS' if abs(err)<15 else 'FAIL'}{chk}")
print("IBr: NIST page has no constants table -> UNTESTED")
