"""M5 (N18 lead): is the chart multiplicative under connected sum?

For braids W1 on strands 0..a-1 and W2 on strands a-1..a+b-2 (sharing one strand) the closure of
W1 W2 is the connected sum of the closures. The herm chart R^_k is multiplicative under # (the
coloured trace is, up to [k+1]). This probe tests the centre chart R^Z_k = [k+1]^n Sum_J [J+1]
t_J^2/d_J / J_k(W)^2 on three sums, k = 1..K, at q0, and prints R(W1 W2) / (R(W1) R(W2)).
Run from the repository root:  python3 computations/probes/mtower/m5_connected_sum_probe.py [K]
"""
import sys
from pathlib import Path
K = int(sys.argv[1]) if len(sys.argv) > 1 else 3
sys.argv = ["x"]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parents[1]))
import m5_centre_stab_probe as P  # noqa: E402
import f10l_probe as L  # noqa: E402

SIG, SINV, mp = P.SIG, P.SINV, P.mp


def sh(w, m):
    out = []
    for c, d, g in w:
        out.append((c, d, g + m))
    return out


SUMS = {"Hopf # trefoil": ([SIG(0)] * 2, 2, [SIG(0)] * 3, 2),
        "Hopf # Hopf": ([SIG(0)] * 2, 2, [SIG(0)] * 2, 2),
        "trefoil # fig-8": ([SIG(0)] * 3, 2, [SIG(0), SINV(1), SIG(0), SINV(1)], 3)}
for name, (w1, n1, w2, n2) in SUMS.items():
    w = w1 + sh(w2, n1 - 1)
    n = n1 + n2 - 1
    for k in range(1, K + 1):
        rz = P.rz(w, n, k) / (P.rz(w1, n1, k) * P.rz(w2, n2, k))
        rh = L.rhat(w, n, k) / (L.rhat(w1, n1, k) * L.rhat(w2, n2, k))
        print(f"{name:16s} k={k}  centre R(W1#W2)/(R1 R2) = {mp.nstr(rz, 12):>16s}   herm = {mp.nstr(rh, 12):>16s}")
