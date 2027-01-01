"""N12 / O1 genus-budget probe 1: ramification data of every quotient of Bring's curve.

PREREGISTRATION (written before the first run, 2026-12-18).
Question: does any quotient map  Bring -> Bring/H  (H <= S5 = Aut) have ramification
divisor whose coefficients are {1, 2, 3}, each on exactly one point?  That would read the
electroweak genera as ramification orders of a symmetric cover whose total ramification
is -chi(Sigma_4) = 6 (genus-1 target).
Prediction: NO.  For a Galois cover the ramification divisor is a union of H-orbits, so a
coefficient carried by a single point needs that point fixed by all of H, and then every
such coefficient equals |H| - 1.  Pass = prediction confirmed on all subgroups.
Method (exact, integers only): H^0(K) of Bring's curve is the S5-rep V (x) sgn, character
chi(h) = (fix(h) - 1) sgn(h)  (V = standard rep; canonical model = linear forms on
{sum x = 0}, twisted by sgn, the twist being forced by Lefschetz positivity below).
Lefschetz: #Fix(h) = 2 - 2 chi(h) for h != 1.  Point stabilisers are cyclic; Moebius
inversion over cyclic subgroups gives the number of points with stabiliser exactly C.
Genus of Bring/H = <chi|_H, 1>.  Riemann-Hurwitz is checked for every H.
No measured value enters.
"""
from itertools import permutations
from fractions import Fraction
from collections import Counter
from pathlib import Path
import json, sys

HERE = Path(__file__).resolve().parent
_SUBSTRATE_PY = HERE.parents[2] / "tools" / "qou-substrate" / "python"
if _SUBSTRATE_PY.is_dir() and str(_SUBSTRATE_PY) not in sys.path:
    sys.path.insert(0, str(_SUBSTRATE_PY))
from qou_substrate.witness import WitnessBuilder, atomic_write_json, q0_stamped  # noqa: E402

N = 5
ELTS = list(permutations(range(N)))
ID = tuple(range(N))
def mul(a, b):  # (a*b)(i) = a(b(i))
    return tuple(a[b[i]] for i in range(N))
def sgn(p):
    s, seen = 1, [False]*N
    for i in range(N):
        if not seen[i]:
            j, L = i, 0
            while not seen[j]:
                seen[j] = True; j = p[j]; L += 1
            if L % 2 == 0: s = -s
    return s
def fix(p): return sum(1 for i in range(N) if p[i] == i)
def chi(p): return (fix(p) - 1) * sgn(p)          # character of H^0(K)
def curve_fix(p):                                  # Lefschetz
    assert p != ID
    return 2 - 2 * chi(p)
def gen(gens):
    S = {ID}; frontier = [ID]
    while frontier:
        new = []
        for x in frontier:
            for g in gens:
                y = mul(g, x)
                if y not in S: S.add(y); new.append(y)
        frontier = new
    return frozenset(S)

# Lefschetz positivity check for both candidate 4-dim reps
for h in ELTS:
    if h != ID:
        assert curve_fix(h) >= 0, h
bad_V = [h for h in ELTS if h != ID and 2 - 2*(fix(h)-1) < 0]
assert bad_V, "untwisted V would also be consistent"   # V gives Fix(transposition) = -2

cyclic = {gen([g]) for g in ELTS if g != ID}
cyc = sorted(cyclic, key=len, reverse=True)
exact = {}
for C in cyc:  # larger first
    g = next(x for x in C if len(gen([x])) == len(C))
    tot = curve_fix(g)                     # points with stabiliser containing C
    exact[C] = tot - sum(exact[D] for D in exact if C < D)
    assert exact[C] >= 0
special = Counter()
for C, n in exact.items():
    if n: special[len(C)] += n
# orbit structure of special points (orbit size 120/|C|)
orbit_sizes = {o: special[o] for o in special}

subgroups = set()
for a in ELTS:
    for b in ELTS:
        subgroups.add(gen([a, b]))
subgroups.add(frozenset({ID}))
rows = []
for H in subgroups:
    n = len(H)
    gsum = sum(chi(h) for h in H) + 4 - chi(ID)  # chi(ID) = 4 anyway
    gsum = sum(chi(h) for h in H)
    assert gsum % n == 0
    gq = gsum // n
    coeffs = Counter()
    for C, cnt in exact.items():
        if cnt == 0: continue
        e = len(C & H)
        if e > 1: coeffs[e - 1] += cnt
    R = sum(c * m for c, m in coeffs.items())
    assert 2*4 - 2 == n * (2*gq - 2) + R, (n, gq, R)
    singles = sorted(c for c, m in coeffs.items() if m == 1)
    rows.append(dict(order=n, genus=gq, ram_total=R,
                     profile=dict(sorted(coeffs.items())), singleton_coeffs=singles))
# conjugacy dedupe by (order, genus, profile)
uniq = {}
for r in rows:
    key = (r['order'], r['genus'], json.dumps(r['profile']))
    uniq.setdefault(key, r)
table = sorted(uniq.values(), key=lambda r: (r['genus'], r['order']))
hit = [r for r in table if all(r['profile'].get(c, 0) == 1 for c in (1, 2, 3))]
out = dict(
    n_subgroups=len(subgroups),
    special_points_by_stabiliser_order={str(k): v for k, v in special.items()},
    quotients=[
        {
            **r,
            "profile": {str(ck): cv for ck, cv in r["profile"].items()},
        }
        for r in table
    ],
    genus1=[
        {
            **r,
            "profile": {str(ck): cv for ck, cv in r["profile"].items()},
        }
        for r in table
        if r["genus"] == 1
    ],
    profile_123_found=bool(hit),
    prediction_confirmed=not hit,
    scriptFile="computations/probes/n12_genus_budget/bring_quotient_ramification.py",
)
stamped = q0_stamped(out, "independent", "exact character theory of S5 on the Bring curve; reads no q0")
WitnessBuilder.stamp_staleness_metadata(
    stamped, script_path=__file__, engine="python", q0_anchor=False
)
atomic_write_json(
    HERE / "bring-quotient-ramification.witness.json",
    stamped,
    indent=1,
    ensure_ascii=False,
)
print(json.dumps(stamped, indent=1))
