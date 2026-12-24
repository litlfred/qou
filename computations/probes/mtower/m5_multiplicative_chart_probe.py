"""M5 (owner 2026-12-05 01:32Z: "we need one that is multiplicative, or at least search for one").

Search space: charts built from the normalised coloured Jones values Jt_j(L) = J_j(L)/[j+1]. Each
Jt_j is multiplicative under connected sum and a link invariant, so every Laurent monomial
R = Prod_j Jt_j^{e_j} is too (both Markov moves, conjugation, and #), with R(unknot) = 1.
Candidate tested here: the top-fusion chart R^top_k = Jt_{2k}(L) / Jt_k(L)^2 (V_{2k} is the top
channel of V_k (x) V_k). Prints R^top, checks link invariance (Hopf as sigma0^2 and as
sigma0 sigma1 sigma0) and multiplicativity on connected sums, and reports x = 1/R in (0,1] or not.
Run from the repository root:  python3 computations/probes/mtower/m5_multiplicative_chart_probe.py [K]
"""
import sys
from pathlib import Path
K = int(sys.argv[1]) if len(sys.argv) > 1 else 3
sys.argv = ["x"]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parents[1]))
import m5_centre_stab_probe as P  # noqa: E402

E, mp, SIG, SINV, conv, tomp, H = P.E, P.mp, P.SIG, P.SINV, P.conv, P.tomp, P.H


def Jt(word, n, j):
    if not word:
        return mp.mpf(1)
    return tomp(E.J_hecke(conv(word), j, n, H) / E.qint(j + 1))


def rtop(word, n, k):
    return Jt(word, n, 2 * k) / Jt(word, n, k) ** 2


def sh(w, m):
    return [(c, d, g + m) for c, d, g in w]


WORDS = {"Hopf s0^2": ([SIG(0)] * 2, 2), "Hopf s0s1s0": ([SIG(0), SIG(1), SIG(0)], 3),
         "trefoil": ([SIG(0)] * 3, 2), "fig-8": ([SIG(0), SINV(1), SIG(0), SINV(1)], 3),
         "T(2,4)": ([SIG(0)] * 4, 2), "G cell": (P.F2C.WG, 3)}
for name, (w, n) in WORDS.items():
    for k in range(1, K + 1):
        r = rtop(w, n, k)
        print(f"{name:12s} k={k}  R^top = {mp.nstr(r, 14):>20s}   x = 1/R = {mp.nstr(1 / r, 10):>14s}")
SUMS = {"Hopf # trefoil": ([SIG(0)] * 2, 2, [SIG(0)] * 3, 2),
        "trefoil # fig-8": ([SIG(0)] * 3, 2, [SIG(0), SINV(1), SIG(0), SINV(1)], 3)}
for name, (w1, n1, w2, n2) in SUMS.items():
    w = w1 + sh(w2, n1 - 1); n = n1 + n2 - 1
    for k in range(1, K + 1):
        ratio = rtop(w, n, k) / (rtop(w1, n1, k) * rtop(w2, n2, k))
        print(f"{name:16s} k={k}  R^top(W1#W2)/(R1 R2) = {mp.nstr(ratio, 14)}")
