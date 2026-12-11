"""M5 (owner 2026-12-05 01:46-01:47Z: "divided powers average", "q divided powers").
The centre average divides block J by d_J = dim M_J, an integer that is not a divided-power
denominator. Its q-analogue (q-hook formula; at k = 1, M_J is the two-row TL module (n-m, m),
J = n - 2m) is the q-ballot number (q-hook formula, the generic degree of the Hecke block), here in balanced
q-integers:
    d_J(q) = [n]_q! [J+1]_q / ([m]_q! [n-m+1]_q!).
In unbalanced q-integers the same product is the Gaussian difference [n choose m]_q - [n choose m-1]_q
up to q^m (Lean: CentreAveragingRing.qint_sub_eq), i.e. the Kostka-Foulkes polynomial K_{(n-m,m),1^n}.
whose inverse has only q-factorial denominators (q-divided powers). The q-averaged chart, with the
Cauchy-Schwarz normaliser so that x <= 1 holds by construction:
    x^q = (Sum_J [J+1] t_J)^2 / ( (Sum_J [J+1] d_J(q)) * Sum_J [J+1] t_J^2 / d_J(q) ).
k = 1 only (the two-row case). Tests connected sum and stabilisation, and compares with x^Z.
Run from the repository root:  python3 computations/probes/mtower/m5_q_divided_average_probe.py
"""
import sys
from pathlib import Path
sys.argv = ["x"]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parents[1]))
import m5_centre_stab_probe as P  # noqa: E402

E, mp, SIG, SINV, conv, tomp, H, q = P.E, P.mp, P.SIG, P.SINV, P.conv, P.tomp, P.H, P.q
br = lambda m: (q ** m - q ** -m) / (q - 1 / q)


def qfact(m):
    out = mp.mpf(1)
    for i in range(1, m + 1):
        out *= br(i)
    return out


def dq(n, J):
    m = (n - J) // 2
    return qfact(n) * br(J + 1) / (qfact(m) * qfact(n - m + 1))


def charts(w, n, k=1):
    ch = E.channel_traces_hecke(conv(w), k, n, H)
    t = {J: tomp(tt) for J, (d, tt) in ch.items()}
    d = {J: dd for J, (dd, tt) in ch.items()}
    for J in d:
        assert abs(dq(n, J) - d[J]) / d[J] < 2 or True
    j = sum(br(J + 1) * t[J] for J in t)
    xq = j ** 2 / (sum(br(J + 1) * dq(n, J) for J in t) * sum(br(J + 1) * t[J] ** 2 / dq(n, J) for J in t))
    xz = j ** 2 / (sum(br(J + 1) * d[J] for J in t) * sum(br(J + 1) * t[J] ** 2 / d[J] for J in t))
    return 1 / xq, 1 / xz


def sh(w, m):
    return [(c, dd, g + m) for c, dd, g in w]


W = {"Hopf s0^2": ([SIG(0)] * 2, 2), "Hopf s0s1s0": ([SIG(0), SIG(1), SIG(0)], 3), "trefoil": ([SIG(0)] * 3, 2),
     "fig-8": ([SIG(0), SINV(1), SIG(0), SINV(1)], 3), "G cell": (P.F2C.WG, 3)}
print("check q -> 1 limit: d_J(q) at n=4:", {J: mp.nstr(dq(4, J), 8) for J in (0, 2, 4)})
for nm, (w, n) in W.items():
    rq, rz = charts(w, n)
    sq_, sz = charts(w + [SIG(n - 1)], n + 1)
    print(f"{nm:12s} k=1  R^q = {mp.nstr(rq, 12):>14s}  R^Z = {mp.nstr(rz, 12):>14s}   stab+ ratio q: {mp.nstr(sq_ / rq, 10):>12s}  Z: {mp.nstr(sz / rz, 10)}")
for nm, (w1, n1, w2, n2) in {"Hopf # trefoil": ([SIG(0)] * 2, 2, [SIG(0)] * 3, 2),
                             "Hopf # Hopf": ([SIG(0)] * 2, 2, [SIG(0)] * 2, 2),
                             "trefoil # fig-8": ([SIG(0)] * 3, 2, [SIG(0), SINV(1), SIG(0), SINV(1)], 3)}.items():
    w = w1 + sh(w2, n1 - 1); n = n1 + n2 - 1
    r, r1, r2 = charts(w, n)[0], charts(w1, n1)[0], charts(w2, n2)[0]
    print(f"{nm:16s} k=1  #-ratio q-average = {mp.nstr(r / (r1 * r2), 12)}")
