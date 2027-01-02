"""Chordal vs non-chordal complexes, fixed A, TL edge-word trace spread. mpf only, scope (a), nothing wired."""
from qou_substrate.witness import q0_stamped  # noqa: E402
import os, sys, json, random, itertools
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, "..", "edge_share_triangle_count"))
from tl_core import *
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)  # same N tl_core/common set at import; explicit and above the constants
lz = mp.log(zD)
def tri(E, A):
    s = {frozenset(e) for e in E}
    return sum(1 for a, b, c in itertools.combinations(range(A), 3) if {frozenset((a,b)),frozenset((a,c)),frozenset((b,c))} <= s)
C = {
 "tri3": (3, [(0,1),(1,2),(0,2)], "2tree"),
 "K4-e": (4, [(0,1),(1,2),(2,3),(0,2),(1,3)], "2tree"),
 "C4": (4, [(0,1),(1,2),(2,3),(0,3)], "nonchordal"),
 "K4": (4, [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)], "chordal-3tree"),
 "fan5": (5, [(0,1),(0,2),(0,3),(0,4),(1,2),(2,3),(3,4)], "2tree"),
 "strip5": (5, [(0,1),(1,2),(2,3),(3,4),(0,2),(1,3),(2,4)], "2tree"),
 "book5": (5, [(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4)], "2tree"),
 "W4": (5, [(0,1),(0,2),(0,3),(0,4),(1,2),(2,3),(3,4),(1,4)], "nonchordal"),
 "C5": (5, [(0,1),(1,2),(2,3),(3,4),(0,4)], "nonchordal"),
}
rng = random.Random(20261206); out = {}
for name, (A, E, kind) in C.items():
    ne = len(E); nt = tri(E, A); xs = []
    for _ in range(120):
        perm = list(range(A)); rng.shuffle(perm)
        L = [tuple(sorted((perm[u], perm[v]))) for u, v in E]; rng.shuffle(L)
        xs.append(mp.log(abs(run(L, A))) / (ne * lz))
    xs.sort(); lo, hi = xs[11], xs[107]; mean = mp.fsum(xs) / len(xs); tgt = mp.mpf(nt) / ne
    out[name] = {"A": A, "kind": kind, "n_e": ne, "n_t": nt, "nt_over_ne": mp.nstr(tgt, 6), "mean": mp.nstr(mean, 6), "p10": mp.nstr(lo, 6), "p90": mp.nstr(hi, 6),
                 "width": mp.nstr(hi - lo, 4), "inside": bool(lo <= tgt <= hi)}
    print(name, out[name], flush=True)
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "proton")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
json.dump(_payload, open(os.path.join(H, "chordal.witness.json"), "w"), indent=1)
