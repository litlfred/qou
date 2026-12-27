"""Weighted surface fraction on the production FCC shell ordering (bean qou-8d6i, lead 2).

Preregistration: PREREGISTRATION.md (committed before this file ran).
Counts are integers, fractions exact (Fraction); distances and decoys in mpmath, no float64 arithmetic.
"""
import json, os, random, sys
from fractions import Fraction as Fr
from itertools import combinations

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path[:0] = [os.path.join(ROOT, "computations"), os.path.join(ROOT, "tools/qou-substrate/python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import tetrahedral_3d_simplicial_binding as TB
from qou_substrate.constants import Q_50_DIGIT_STR
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

NB = [(1,1,0),(1,-1,0),(-1,1,0),(-1,-1,0),(1,0,1),(1,0,-1),(-1,0,1),(-1,0,-1),(0,1,1),(0,1,-1),(0,-1,1),(0,-1,-1)]
BANDS = [28, 65, 120, 200]
TGT = [mp.mpf("25.8"), mp.mpf("56.2"), mp.mpf("71.2"), mp.mpf("69.6")]
pts = TB.build_fcc_shell_ordering(430, layers=False)

def adj(a, b):
    return tuple(x - y for x, y in zip(a, b)) in NB

def counts(A):
    S = [tuple(p) for p in pts[:A]]
    ss = set(S)
    nbrs = {p: [tuple(p[i] + d[i] for i in range(3)) for d in NB] for p in S}
    nbrs = {p: [x for x in v if x in ss] for p, v in nbrs.items()}
    E = sum(len(v) for v in nbrs.values()) // 2
    T = Q = 0
    for p in S:
        for a, b in combinations(sorted(x for x in nbrs[p] if x > p), 2):
            if adj(a, b):
                T += 1
                for c in nbrs[p]:
                    if c > b and adj(a, c) and adj(b, c):
                        Q += 1
    return E, T, Q

rows = {}
for A in BANDS:
    E, T, Q = counts(A)
    rows[A] = dict(E=E, T=T, Q=Q,
                   P=(2 * E, 3 * T, 4 * Q), full=(12 * A, 24 * A, 8 * A))

def dist(s):
    tn = [t / TGT[-1] for t in TGT]
    sn = [x / s[-1] for x in s]
    return sum(abs(a - b) / b for a, b in zip(sn, tn))

def m(x):
    return mp.mpf(x.numerator) / x.denominator if isinstance(x, Fr) else mp.mpf(x)


def fw(w, A):
    P, T = rows[A]["P"], rows[A]["full"]
    return mp.mpf(sum(m(wk) * Pk for wk, Pk in zip(w, P))) / mp.mpf(sum(m(wk) * Tk for wk, Tk in zip(w, T)))

def dist_w(w):
    return dist([fw(w, A) for A in BANDS])

per_type = {}
for k, name in enumerate(["edge", "triangle", "tetrahedron"]):
    fr = [Fr(rows[A]["P"][k], rows[A]["full"][k]) for A in BANDS]
    per_type[name] = dict(fractions=[str(f) for f in fr], decimal=[mp.nstr(mp.mpf(f.numerator) / f.denominator, 6) for f in fr],
                          dist=mp.nstr(dist([mp.mpf(f.numerator) / f.denominator for f in fr]), 6))

# decoys
random.seed(2)
dec = []
for _ in range(2000):
    kk = mp.power(10, mp.mpf(random.randrange(0, 10**9)) / 10**9 * 2 - 1)
    s = [1 / (1 + kk * mp.power(A, mp.mpf(-1) / 3)) for A in BANDS]
    dec.append(dist(s))
dec.sort()
pct = {p: dec[int(p * 2000)] for p in (0.05, 0.5, 0.95)}

# simplex scan, step 1/40
N = 40
best = worst = None
for i in range(N + 1):
    for j in range(N + 1 - i):
        k = N - i - j
        w = (Fr(i, N), Fr(j, N), Fr(k, N))
        if sum(1 for x in w if x > 0) == 0:
            continue
        d = dist_w(w)
        if best is None or d < best[0]:
            best = (d, w)
        if worst is None or d > worst[0]:
            worst = (d, w)

q = mp.mpf(Q_50_DIGIT_STR)
def qi(n):
    return (q ** n - q ** (-n)) / (q - 1 / q)
named = {"[2],[3],[4]": (qi(2), qi(3), qi(4)), "[1],[2],[3]": (qi(1), qi(2), qi(3)), "equal": (1, 1, 1),
         "integers 2,3,4": (2, 3, 4)}
named_d = {k: dist_w(v) for k, v in named.items()}

out = dict(
    probe="weighted_surface_fraction", bands=BANDS, target=[str(t) for t in TGT],
    counts={A: dict(E=rows[A]["E"], T=rows[A]["T"], Q=rows[A]["Q"]) for A in BANDS},
    per_type=per_type,
    decoy_pct={str(k): mp.nstr(v, 6) for k, v in pct.items()},
    simplex_min=dict(dist=mp.nstr(best[0], 6), weights=[str(x) for x in best[1]]),
    simplex_max=dict(dist=mp.nstr(worst[0], 6), weights=[str(x) for x in worst[1]]),
    named={k: mp.nstr(v, 6) for k, v in named_d.items()},
    q0=Q_50_DIGIT_STR,
)
out["W3_route_passes"] = bool(best[0] < pct[0.05])
out["W4_max_named_minus_equal"] = mp.nstr(max(abs(v - named_d["equal"]) for v in named_d.values()), 6)
json.dump(out, open(os.path.join(HERE, "probe.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
