"""M5 (owner 2026-12-05 01:34-01:35Z: "quantum Berry center" = barycentric; divided powers; a trace
with a version of the average). Channel law of a word: pi_J = [J+1] t_J / J_k(W) (barycentric
coordinates on the simplex of channel idempotents); barycentre = Plancherel mu_J = [J+1] d_J / [k+1]^n.
The centre chart is a distance from the barycentre: 1/x^Z = Sum mu (pi/mu)^2 = 1 + chi^2(pi || mu).
This probe tests the Renyi family  R_alpha = (Sum_J mu_J (pi_J/mu_J)^alpha)^(1/(alpha-1)),
alpha -> 1 giving exp KL(pi || mu) (the log / divided-power form), for multiplicativity under braid
connected sum and under stabilisation. Prints sign information (pi_J may be negative).
Run from the repository root:  python3 computations/probes/mtower/m5_barycentric_probe.py [K]
"""
import sys
from pathlib import Path
K = int(sys.argv[1]) if len(sys.argv) > 1 else 2
sys.argv = ["x"]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE)); sys.path.insert(0, str(HERE.parents[1]))
import m5_centre_stab_probe as P  # noqa: E402

E, mp, SIG, SINV, conv, tomp, H = P.E, P.mp, P.SIG, P.SINV, P.conv, P.tomp, P.H
ALPHAS = (mp.mpf("0.5"), 1, 2, 3)


def law(word, n, k):
    ch = E.channel_traces_hecke(conv(word), k, n, H)
    J = sum(tomp(E.qint(Jc + 1) * t) for Jc, (d, t) in ch.items())
    tot = tomp(E.qint(k + 1)) ** n
    pi = {Jc: tomp(E.qint(Jc + 1) * t) / J for Jc, (d, t) in ch.items()}
    mu = {Jc: tomp(E.qint(Jc + 1)) * d / tot for Jc, (d, t) in ch.items()}
    return pi, mu


def renyi(word, n, k, a):
    pi, mu = law(word, n, k)
    if any(v < 0 for v in pi.values()):
        return None
    if a == 1:
        return mp.e ** sum(p * mp.log(p / mu[J]) for J, p in pi.items() if p > 0)
    return sum(mu[J] * (p / mu[J]) ** a for J, p in pi.items()) ** (1 / (a - 1))


def sh(w, m):
    return [(c, d, g + m) for c, d, g in w]


def fmt(v):
    return "n/a (pi<0)" if v is None else mp.nstr(v, 10)


SUMS = {"Hopf # trefoil": ([SIG(0)] * 2, 2, [SIG(0)] * 3, 2),
        "Hopf # Hopf": ([SIG(0)] * 2, 2, [SIG(0)] * 2, 2),
        "trefoil # fig-8": ([SIG(0)] * 3, 2, [SIG(0), SINV(1), SIG(0), SINV(1)], 3)}
for name, (w1, n1, w2, n2) in SUMS.items():
    w = w1 + sh(w2, n1 - 1); n = n1 + n2 - 1
    for k in range(1, K + 1):
        row = []
        for a in ALPHAS:
            r, r1, r2 = renyi(w, n, k, a), renyi(w1, n1, k, a), renyi(w2, n2, k, a)
            row.append(None if None in (r, r1, r2) else r / (r1 * r2))
        print(f"{name:16s} k={k}  #-ratio alpha=1/2,1,2,3: " + "  ".join(fmt(v) for v in row))
for name, (w, n) in {"Hopf s0^2": ([SIG(0)] * 2, 2), "trefoil": ([SIG(0)] * 3, 2)}.items():
    for k in range(1, K + 1):
        row = []
        for a in ALPHAS:
            r0, r1 = renyi(w, n, k, a), renyi(w + [SIG(n - 1)], n + 1, k, a)
            row.append(None if None in (r0, r1) else r1 / r0)
        print(f"{name:12s} k={k}  stab+ ratio alpha=1/2,1,2,3: " + "  ".join(fmt(v) for v in row))
