"""Colour-fidelity tower on the whole cluster word W_A (drop bond premise P), preregistered in
PREREGISTRATION.md. Chart-free ratios B3/B2, B4/B2 only; nothing wired."""
import os, sys, json, time
HERE = os.path.dirname(os.path.abspath(__file__))
COMP = os.path.normpath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMP)
import mtower_colour_fidelity as MC  # noqa: E402  (sets paths, dps, engine)
mp, E, X, F2C, arb = MC.mp, MC.E, MC.X, MC.F2C, MC.arb
K = int(sys.argv[1]) if len(sys.argv) > 1 else 8
q = MC.load_q_50dps()[0]
E.set_q(mp.nstr(q, MC.WORK_DPS)); H = E.Q() - 1 / E.Q()
qi = 1 / q; h = q - qi
br = lambda m: (q ** m - q ** -m) / h
f = lambda x: MC.slot_f_commring_mpf(x, q, qi, eps=mp.mpf(10) ** -(MC.WORK_DPS + 5))
f1 = f(mp.mpf(1)); tau = MC.colour_weight_ladder_mpf(q, K)
def conv(w):
    return [(1, arb(mp.nstr(d, MC.WORK_DPS)), g) for c, d, g in X.shift(w)[0]]
def M(w):
    n = X.strands(X.shift(w)[0]); tot = mp.mpf(0); out = []
    cw, cdw = conv(w), conv(X.dag(w) + w)
    for k in range(1, K + 1):
        a = MC.to_mp(E.J_hecke(cw, k, n, H)); b = MC.to_mp(E.J_hecke(cdw, k, n, H))
        r = br(k + 1) ** n * b / a ** 2
        tot += tau[k] * (f(1 / r) - f1); out.append(tot)
    return out, n
t0 = time.time()
def W(A):
    w = list(F2C.WG)
    for i in range(1, A):
        w += F2C.bond(i - 1) + F2C.shifted(F2C.WG, i)
    return w
MG, _ = M(F2C.WG); print("M(G) done", time.time() - t0, flush=True)
res = {}
for A in (2, 3, 4):
    MA, n = M(W(A)); res[A] = [A * MG[j] - MA[j] for j in range(K)]
    print(f"A={A} n={n} B_K={mp.nstr(res[A][-1], 12)} [{time.time()-t0:.0f}s]", flush=True)
out = {"K": K, "by_K": []}
for j in range(K):
    r3, r4 = res[3][j] / res[2][j], res[4][j] / res[2][j]
    out["by_K"].append({"K": j + 1, "B3_over_B2": mp.nstr(r3, 10), "B4_over_B2": mp.nstr(r4, 10)})
out["final"] = out["by_K"][-1]; out["ame"] = {"B3_over_B2": "3.81", "B4_over_B2": "12.72"}
out["piece_local_P"] = {"B3_over_B2": "2", "B4_over_B2": "3"}
print(json.dumps(out["final"]))
json.dump({"description": __doc__, "exploratory": True, "q0Anchor": "proton", "data": out},
          open(os.path.join(HERE, "closed-web.witness.json"), "w"), indent=1)
