"""M1: does concentrating the whole nucleus on one channel act as a many-body coupler? SHADOW ONLY.

In the centre chart 1/x_k(W) = 1 + chi^2(pi_W || mu). If the whole web W_A (A+2 strands) is read in one channel
J* (a channel rule like N30's colour-singlet rule), pi_W = delta_{J*} and x_k(W) = mu_{J*}(A+2): the chart no longer
sees the coupler at all, only the strand count and the channel. This probe scores
  B_A^conc = A M_{A+2}(G (x) 1^{A-1}) - Sum_k tau_k [f(mu_{J*}) - f(1)]
for J* = lowest and highest channel, and prints the connected Ursell parts u3 = B3 - 3 B2 and
u4' = B4 - 6 B2 - 4 u3 (symmetric bookkeeping, B({i}) = 0). Nothing is chosen or wired.
Run from computations/: python3 -I probes/mtower/m1_channel_concentration_probe.py [K]
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..")))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 8
sys.argv = sys.argv[:1]
import mtower_colour_fidelity as MC  # noqa: E402
mp, E, X, F2C, arb = MC.mp, MC.E, MC.X, MC.F2C, MC.arb
q = MC.load_q_50dps()[0]; E.set_q(mp.nstr(q, MC.WORK_DPS)); H = E.Q() - 1 / E.Q()
qi = 1 / q; h = q - qi
br = lambda m: (q ** m - q ** -m) / h
f = lambda x: MC.slot_f_commring_mpf(x, q, qi, eps=mp.mpf(10) ** -(MC.WORK_DPS + 5))
tau = MC.colour_weight_ladder_mpf(q, K)
G = X.shift(F2C.WG)[0]


def dist(word, k, n):
    cw = [(1, arb(mp.nstr(d, MC.WORK_DPS)), g) for c, d, g in word]
    ch = E.channel_traces_hecke(cw, k, n, H)
    t = {J: MC.to_mp(v) for J, (d, v) in ch.items()}
    Jk = sum(br(J + 1) * t[J] for J in t)
    return ({J: br(J + 1) * t[J] / Jk for J in t}, {J: br(J + 1) * ch[J][0] / br(k + 1) ** n for J in t})


def push(d, k):
    out = {}
    for J, v in d.items():
        for Jp in range(abs(J - k), J + k + 1, 2):
            out[Jp] = out.get(Jp, 0) + v * br(Jp + 1) / (br(J + 1) * br(k + 1))
    return out


x = lambda pi, mu: 1 / sum(pi[J] ** 2 / mu[J] for J in pi)
res = {}
for A in (2, 3, 4):
    n = A + 2
    ref = conc_lo = conc_hi = mp.mpf(0)
    for k in range(1, K + 1):
        pi, mu = dist(G, k, 3)
        for _ in range(A - 1):
            pi, mu = push(pi, k), push(mu, k)
        ref += tau[k] * (f(x(pi, mu)) - f(1))
        lo, hi = min(mu), max(mu)
        conc_lo += tau[k] * (f(mu[lo]) - f(1)); conc_hi += tau[k] * (f(mu[hi]) - f(1))
    res[A] = (A * ref - conc_lo, A * ref - conc_hi)
    print(f"A={A} n={n}: B(lowest channel)={mp.nstr(res[A][0], 8)}  B(highest channel)={mp.nstr(res[A][1], 8)}")
for i, nm in enumerate(("lowest", "highest")):
    B2, B3, B4 = res[2][i], res[3][i], res[4][i]
    u3 = B3 - 3 * B2; u4 = B4 - 6 * B2 - 4 * u3
    print(f"{nm}: B3/B2={mp.nstr(B3/B2, 6)} B4/B2={mp.nstr(B4/B2, 6)}  u3={mp.nstr(u3, 6)}  u4={mp.nstr(u4, 6)}")
