"""Closed-web step 2 (PREREGISTRATION.md, Step 2 addendum): bond graphs G = path + subset of K_A
loop edges, loop bonds as Birman-Ko-Lee band words on the strand triple (i, j, j+1); q-ILP cost =
crossings. Usage: closed_web_qilp_probe.py A mask K  -> writes state-A-mask.json.
mask bit e (over the non-path edges of K_A in lexicographic order) adds that edge."""
import os, sys, json, time, itertools
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..")))
import mtower_colour_fidelity as MC  # noqa: E402
mp, E, X, F2C, arb = MC.mp, MC.E, MC.X, MC.F2C, MC.arb
A, MASK = int(sys.argv[1]), int(sys.argv[2]); K = int(sys.argv[3]) if len(sys.argv) > 3 else 6
q = MC.load_q_50dps()[0]
E.set_q(mp.nstr(q, MC.WORK_DPS)); H = E.Q() - 1 / E.Q()
qi = 1 / q; h = q - qi
br = lambda m: (q ** m - q ** -m) / h
f = lambda x: MC.slot_f_commring_mpf(x, q, qi, eps=mp.mpf(10) ** -(MC.WORK_DPS + 5))
f1 = f(mp.mpf(1)); tau = MC.colour_weight_ladder_mpf(q, K)
SIG, SINV = F2C.SIG, F2C.SINV


def band(t, s, inv=False):
    """a_{t,s} (t > s) or its inverse, as Hecke letters."""
    conj = list(range(t - 1, s, -1))
    mid = SINV(s) if inv else SIG(s)
    return [SIG(g) for g in conj] + [mid] + [SINV(g) for g in reversed(conj)]


def bond_triple(a, b, c):
    return (band(b, a) + band(c, b, inv=True)) * 3


def loop_edges(A):
    return [(i, j) for i, j in itertools.combinations(range(A), 2) if j > i + 1]


def word(A, mask):
    w = list(F2C.WG)
    for i in range(1, A):
        w += F2C.bond(i - 1) + F2C.shifted(F2C.WG, i)
    edges = [e for b, e in enumerate(loop_edges(A)) if mask >> b & 1]
    for i, j in edges:
        w += bond_triple(i, j, j + 1)
    return w, edges


def conv(w):
    return [(1, arb(mp.nstr(d, MC.WORK_DPS)), g) for c, d, g in X.shift(w)[0]]


def M(w, n):
    tot = mp.mpf(0); out = []
    cw, cdw = conv(w), conv(X.dag(w) + w)
    for k in range(1, K + 1):
        a = MC.to_mp(E.J_hecke(cw, k, n, H)); b = MC.to_mp(E.J_hecke(cdw, k, n, H))
        r = br(k + 1) ** n * b / a ** 2
        tot += tau[k] * (f(1 / r) - f1); out.append(tot)
    return out


# sanity: the band bond on a consecutive triple is bond(i) letter for letter
assert bond_triple(0, 1, 2) == F2C.bond(0)
t0 = time.time()
MG = M(F2C.WG, 3)
w, edges = word(A, MASK); n = A + 2
MA = M(w, n)
B = [A * MG[j] - MA[j] for j in range(K)]
res = {"A": A, "mask": MASK, "loop_edges": edges, "n": n, "cost": len(w), "K": K,
       "B_by_K": [mp.nstr(x, 15) for x in B], "seconds": round(time.time() - t0)}
print(json.dumps(res), flush=True)
json.dump(res, open(os.path.join(HERE, "states", f"state-{A}-{MASK}.json"), "w"), indent=1)
