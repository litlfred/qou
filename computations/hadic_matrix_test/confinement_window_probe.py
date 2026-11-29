"""R8 probe (pre-registered in PREREG-confinement-window.md): the window of q around q0 on
which every state that passes the reading-2 test at q0 keeps passing.

Exact: at a dyadic rational t = q - 1, each block matrix S_{s,lambda}(t) is evaluated as an
integer matrix (common denominator cleared), and positive definiteness is decided exactly by counting
sign changes of the characteristic polynomial (real-rooted, so Descartes is exact).  The alone
conditions are exact scalar polynomials.  Bisection on t to relative width 2^-40.
Usage: python3 confinement_window_probe.py [nproc]   (needs Sbasis_512.pkl)"""
import os, sys, json, time
from itertools import product
from multiprocessing import Pool
from fractions import Fraction
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
sys.argv = sys.argv[:1] + ["30"] + sys.argv[1:]
import hadic_ladder as H
from flint import fmpz_mat, fmpz_poly, fmpz, fmpq

PBITS = int(os.environ.get('PBITS', '48'))          # dyadic grid for t

def polymats(s, lam):
    k3, m = s[:3], s[3:]
    G0 = {}; GV = {}
    for abc in product(range(3), repeat=3):
        g = H.gamma_t(k3, abc)
        G0[abc], GV[abc] = H.strip_q_scalar(g) if g else ([], 0)
    tot = {abc: GV[abc] + H.VAL[(lam,) + abc + m] for abc in G0}
    vmin = min(tot[abc] for abc in G0 if G0[abc])
    d = H.S[(lam, 0, 0, 0) + m][0].nrows()
    P = {}
    for abc in G0:
        if not G0[abc]: continue
        g = [int(c) for c in (fmpz_poly(G0[abc]) * fmpz_poly(H.QT) ** (tot[abc] - vmin)).coeffs()]
        for i, gi in enumerate(g):
            if gi == 0: continue
            for j, Mj in enumerate(H.S[(lam,) + abc + m]):
                P[i + j] = P.get(i + j, fmpz_mat(d, d)) + Mj * gi
    D = max(P)
    return [P.get(l, fmpz_mat(d, d)) for l in range(D + 1)]

def pd_at(P, a, b):
    """is sum_l P_l (a/b)^l positive definite?  (b > 0)"""
    D = len(P) - 1; d = P[0].nrows()
    N = fmpz_mat(d, d)
    for l in range(D + 1):
        N += P[l] * (a ** l * b ** (D - l))
    return H.count_above(N, fmpq(0)) == d     # exact: N is symmetric, its charpoly is real-rooted

def alone_ok(k3, a, b):
    for k in k3:
        if k == 0: continue
        cs = H.alone_t(k); D = len(cs) - 1
        if sum(c * a ** j * b ** (D - j) for j, c in enumerate(cs)) < 0: return False
    return True

def passes(PS, k3, t):
    a, b = t.numerator, t.denominator
    return alone_ok(k3, a, b) and all(pd_at(P, a, b) for P in PS)

def dyadic(x):
    return Fraction(round(x * (1 << PBITS)), 1 << PBITS)

def window(s):
    PS = [polymats(s, lam) for lam in H.BLOCKS]
    k3 = s[:3]
    t0 = Fraction(int(H.t0.p), int(H.t0.q)); t0d = dyadic(t0)
    assert passes(PS, k3, t0d), "does not pass at q0"
    out = {}
    for sgn in (-1, 1):
        inside = t0d; outside = None
        for delta in [Fraction(1, 10 ** e) for e in (12, 9, 7, 6, 5, 4, 3)] + [Fraction(1, 100) * j for j in (1, 2, 5, 10, 20, 50, 90, 200, 500, 1000)]:
            t = dyadic(t0 * (1 + sgn * delta))
            if t <= 0: break
            if passes(PS, k3, t): inside = t
            else: outside = t; break
        if outside is None:
            out[sgn] = None; continue
        while abs(outside - inside) > t0 / (1 << 40):
            mid = dyadic((inside + outside) / 2)
            if mid in (inside, outside): break
            if passes(PS, k3, mid): inside = mid
            else: outside = mid
        out[sgn] = (str(inside), str(outside))
    return {"state": list(s), "lower": out[-1], "upper": out[1]}

if __name__ == "__main__":
    nproc = int(sys.argv[2]) if len(sys.argv) > 2 else 4
    recs = [json.loads(l) for l in open(os.path.join(HERE, "ladder_K30.jsonl"))]
    pass_states = [tuple(r["state"]) for r in recs
                   if all(b["truth"] == 1 for b in r["blocks"].values()) and len(r["blocks"]) == 5
                   and all(sg == 1 for _, sg in r["alone"])]
    print("states passing at q0:", len(pass_states), flush=True)
    # resume + run without multiprocessing (a Pool deadlocked on a futex, 2026-11-29)
    LOG = os.environ.get("WINDOW_LOG")
    done = {}
    if LOG and os.path.exists(LOG):
        for l in open(LOG):
            if l.startswith("{"):
                r = json.loads(l.rsplit("}", 1)[0] + "}"); done[tuple(r["state"])] = r
    shard, nshard = (int(x) for x in os.environ.get("SHARD", "0/1").split("/"))
    todo = [s for i, s in enumerate(pass_states) if s not in done and i % nshard == shard]
    H.init(); t1 = time.time()
    for s in todo:
        r = window(s); done[s] = r; print(json.dumps(r), round(time.time() - t1), "s", flush=True)
    if len(done) == len(pass_states):
        json.dump([done[s] for s in pass_states], open(os.path.join(HERE, "confinement_window.json"), "w"), indent=1)
