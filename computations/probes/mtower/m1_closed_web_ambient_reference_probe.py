"""M1: the closed-web bindings of PR #11366 in the centre chart, re-read with every nucleon's mass
evaluated on the whole web's strand space (the ambient reference). SHADOW ONLY, nothing wired.

The closed-web probe scores B_A = A M_3(G) - M_{A+2}(W_A): the nucleon mass is read on its own 3
strands and the web on A+2 strands. The Markov trace is compatible with the inclusion
H_n into H_{n+1} (Markov property), so in the herm chart M_{n+m}(G (x) 1^m) = M_n(G) and the two readings
agree. The centre projection E_Z is not: Z(H_n) is not inside Z(H_{n+1}), and each idle strand pushes the
channel distribution through the fusion kernel, which can only shrink its chi-square distance from
Plancherel (Lean CentreFusionDataProcessing.chiSq_push_le). So the closed-web B_A carries a dilution
term -A D_A, D_A = Sum_k tau_k [f(x_k(G (x) 1^{A-1})) - f(x_k(G))] >= 0, that comes from the strand count
alone. The ambient reading is B_A^amb = A M_{A+2}(G (x) 1^{A-1}) - M_{A+2}(W_A) = B_A + A D_A.

x_k(G (x) 1^m) is computed by pushing G's channel distribution through m fusion kernels (exact, cheap),
and checked against the engine on the padded word at k <= 3.
Inputs: B_by_K from the #11366 closed-web state files, copied to m1_inputs/ (branch
claude/nuclear-binding-conjecture-tests-2026-12-04, computations/probes/mtower_closed_web/states/).
Run from computations/: python3 -I probes/mtower/m1_closed_web_ambient_reference_probe.py
"""
import os, sys, json, glob
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..")))
sys.argv = sys.argv[:1]
import mtower_colour_fidelity as MC  # noqa: E402
mp, E, X, F2C, arb = MC.mp, MC.E, MC.X, MC.F2C, MC.arb
q = MC.load_q_50dps()[0]
E.set_q(mp.nstr(q, MC.WORK_DPS)); H = E.Q() - 1 / E.Q()
qi = 1 / q; h = q - qi
br = lambda m: (q ** m - q ** -m) / h
f = lambda x: MC.slot_f_commring_mpf(x, q, qi, eps=mp.mpf(10) ** -(MC.WORK_DPS + 5))
KMAX = int(os.environ.get("M1_KMAX", "12"))
tau = MC.colour_weight_ladder_mpf(q, KMAX)


def dist(word, k, n):
    cw = [(1, arb(mp.nstr(d, MC.WORK_DPS)), g) for c, d, g in word]
    ch = E.channel_traces_hecke(cw, k, n, H)
    t = {J: MC.to_mp(v) for J, (d, v) in ch.items()}
    Jk = sum(br(J + 1) * t[J] for J in t)
    pi = {J: br(J + 1) * t[J] / Jk for J in t}
    mu = {J: br(J + 1) * ch[J][0] / br(k + 1) ** n for J in t}
    return pi, mu


def push(d, k):
    out = {}
    for J, v in d.items():
        for Jp in range(abs(J - k), J + k + 1, 2):
            out[Jp] = out.get(Jp, 0) + v * br(Jp + 1) / (br(J + 1) * br(k + 1))
    return out


x = lambda pi, mu: 1 / sum(pi[J] ** 2 / mu[J] for J in pi)
G = X.shift(F2C.WG)[0]
# x_k(G (x) 1^m), m = 0..3, k = 1..KMAX
xs = {}
for k in range(1, KMAX + 1):
    pi, mu = dist(G, k, 3)
    for m in range(4):
        xs[k, m] = x(pi, mu)
        pi, mu = push(pi, k), push(mu, k)
# engine cross-check on padded words (idle strands at the top), k <= 3
for m in (1, 2):
    for k in (1, 2, 3):
        pi, mu = dist(G, k, 3 + m)
        assert abs(x(pi, mu) - xs[k, m]) < mp.mpf(10) ** -30, (m, k)
D = {}
for m in range(4):
    acc, row = mp.mpf(0), []
    for k in range(1, KMAX + 1):
        acc += tau[k] * (f(xs[k, m]) - f(xs[k, 0]))
        row.append(acc)
    D[m] = row
print("x_k(G (x) 1^m):")
for k in range(1, KMAX + 1):
    print(f"  k={k:2d} " + "  ".join(mp.nstr(xs[k, m], 10) for m in range(4)))
print("cumulative D_A(K) (A = m+1):", {m + 1: mp.nstr(D[m][-1], 8) for m in range(1, 4)})

out = {}
for path in sorted(glob.glob(os.path.join(HERE, "m1_inputs", "state-centre-*.json"))):
    s = json.load(open(path)); A, K, mask = s["A"], s["K"], s["mask"]
    assert s["n"] == A + 2
    B = [mp.mpf(v) for v in s["B_by_K"]]
    Bamb = [B[j] + A * D[A - 1][j] for j in range(K)]
    out[(A, mask, K, os.path.basename(path))] = (B, Bamb)
    print(f"A={A} mask={mask} K={K}: B_web={mp.nstr(B[-1], 8)}  B_amb={mp.nstr(Bamb[-1], 8)}  "
          f"(A D_A = {mp.nstr(A * D[A - 1][K - 1], 8)})")


def pick(A, mask, K):
    for (a, m, kk, nm), v in out.items():
        if a == A and m == mask and kk >= K:
            return v
    return None


print("\nRatios on a common K (path webs, mask 0):")
for K in range(1, 9):
    b2, b3, b4 = pick(2, 0, K), pick(3, 0, K), pick(4, 0, K)
    if not (b2 and b3 and b4):
        continue
    r = lambda b: (b[0][K - 1] / b2[0][K - 1], b[1][K - 1] / b2[1][K - 1])
    (w3, a3), (w4, a4) = r(b3), r(b4)
    print(f"  K={K}: web B3/B2={mp.nstr(w3, 6)} B4/B2={mp.nstr(w4, 6)}   ambient B3/B2={mp.nstr(a3, 6)} "
          f"B4/B2={mp.nstr(a4, 6)}   B2: web {mp.nstr(b2[0][K-1], 6)} amb {mp.nstr(b2[1][K-1], 6)}")
