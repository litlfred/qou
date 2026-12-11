"""M5 (owner 2026-12-05 01:46Z: "divided powers average"). Under E_Z each channel block of W is
replaced by its first moment t_J/d_J. The divided-power moments of the block are E_Z(gamma_m(W)) =
tr(W_J^m)/(m! d_J), power sums of the spectrum, each conjugation invariant. The herm chart uses
tr(W_J^T W_J) (not conjugation invariant), the centre chart (tr W_J)^2/d_J (first moment only).
The second divided-power moment gives the candidate
    R^dp_k = [k+1]^n J_k(W^2) / J_k(W)^2      (J_k(W^2) = Sum_J [J+1] tr(W_J^2) = 2 Sum_J [J+1] d_J E_Z(gamma_2(W))_J),
conjugation invariant because J_k(W^2) is a trace. This probe prints R^dp, checks x <= 1, and tests
connected sum and stabilisation.  Run from the repository root:
    python3 computations/probes/mtower/m5_dp_moment_chart_probe.py [K]
"""
import sys
from pathlib import Path
K = int(sys.argv[1]) if len(sys.argv) > 1 else 2
sys.argv = ["x"]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parents[1]))
import m5_centre_stab_probe as P  # noqa: E402

E, mp, SIG, SINV, conv, tomp, H = P.E, P.mp, P.SIG, P.SINV, P.conv, P.tomp, P.H


def rdp(w, n, k):
    a = tomp(E.J_hecke(conv(w), k, n, H)); b = tomp(E.J_hecke(conv(w + w), k, n, H))
    return tomp(E.qint(k + 1)) ** n * b / a ** 2


def sh(w, m):
    return [(c, d, g + m) for c, d, g in w]


W = {"Hopf s0^2": ([SIG(0)] * 2, 2), "Hopf s0s1s0": ([SIG(0), SIG(1), SIG(0)], 3), "trefoil": ([SIG(0)] * 3, 2),
     "fig-8": ([SIG(0), SINV(1), SIG(0), SINV(1)], 3), "G cell": (P.F2C.WG, 3)}
for nm, (w, n) in W.items():
    for k in range(1, K + 1):
        r = rdp(w, n, k)
        rs = rdp(w + [SIG(n - 1)], n + 1, k) / r
        print(f"{nm:12s} k={k}  R^dp = {mp.nstr(r, 12):>16s}  x<=1: {r >= 1}   stab+ ratio = {mp.nstr(rs, 10)}")
for nm, (w1, n1, w2, n2) in {"Hopf # trefoil": ([SIG(0)] * 2, 2, [SIG(0)] * 3, 2),
                             "trefoil # fig-8": ([SIG(0)] * 3, 2, [SIG(0), SINV(1), SIG(0), SINV(1)], 3)}.items():
    w = w1 + sh(w2, n1 - 1); n = n1 + n2 - 1
    for k in range(1, K + 1):
        print(f"{nm:16s} k={k}  #-ratio = {mp.nstr(rdp(w, n, k) / (rdp(w1, n1, k) * rdp(w2, n2, k)), 12)}")
