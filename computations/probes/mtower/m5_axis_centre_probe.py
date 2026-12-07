"""M5 (owner 2026-12-05 01:34Z, "try a quantum Berry center"; read as the Drinfeld centre / braid-axis
(Berry holonomy) average). The channel traces t_J of the centre average are the annular (solid-torus)
closure of W: closure = Sum_J t_J (core coloured V_J). Encircling the braid axis with a meridian
coloured V_a gives the axis-augmented invariant
    G_a(W) = Sum_J [(a+1)(J+1)] t_J,   G_0 = J_k(W),
a link invariant of closure(W) u axis (Drinfeld-centre / S-matrix pairing). Normalise by the
one-strand value Gt_a = G_a / [(a+1)(k+1)]. This probe tests whether Gt_a is multiplicative under
braid connected sum (one shared strand) and how it moves under stabilisation, k = 1..K, a = 0..A.
Run from the repository root:  python3 computations/probes/mtower/m5_axis_centre_probe.py [K] [A]
"""
import sys
from pathlib import Path
K = int(sys.argv[1]) if len(sys.argv) > 1 else 2
A = int(sys.argv[2]) if len(sys.argv) > 2 else 3
sys.argv = ["x"]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parents[1]))
import m5_centre_stab_probe as P  # noqa: E402

E, mp, SIG, SINV, conv, tomp, H = P.E, P.mp, P.SIG, P.SINV, P.conv, P.tomp, P.H


def Gt(word, n, k, a):
    ch = E.channel_traces_hecke(conv(word), k, n, H)
    g = sum(tomp(E.qint((a + 1) * (J + 1)) * t) for J, (d, t) in ch.items())
    return g / tomp(E.qint((a + 1) * (k + 1)))


def sh(w, m):
    return [(c, d, g + m) for c, d, g in w]


SUMS = {"Hopf # trefoil": ([SIG(0)] * 2, 2, [SIG(0)] * 3, 2),
        "trefoil # fig-8": ([SIG(0)] * 3, 2, [SIG(0), SINV(1), SIG(0), SINV(1)], 3)}
for name, (w1, n1, w2, n2) in SUMS.items():
    w = w1 + sh(w2, n1 - 1); n = n1 + n2 - 1
    for k in range(1, K + 1):
        for a in range(0, A + 1):
            r = Gt(w, n, k, a) / (Gt(w1, n1, k, a) * Gt(w2, n2, k, a))
            print(f"{name:16s} k={k} a={a}  Gt(W1#W2)/(Gt1 Gt2) = {mp.nstr(r, 14)}")
for name, (w, n) in {"Hopf s0^2": ([SIG(0)] * 2, 2), "trefoil": ([SIG(0)] * 3, 2)}.items():
    for k in range(1, K + 1):
        for a in range(0, A + 1):
            r = Gt(w + [SIG(n - 1)], n + 1, k, a) / Gt(w, n, k, a)
            print(f"{name:12s} k={k} a={a}  stab+ ratio = {mp.nstr(r, 14)}")
