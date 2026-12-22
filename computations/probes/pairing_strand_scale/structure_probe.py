"""S1/S2 of PREREGISTRATION_STRUCTURE.md. Diagnostic only."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.witness import q0_stamped
import sys, os, json, math, itertools
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..")))
import numpy as np
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
ame = json.load(open(os.path.join(HERE, "..", "..", "data", "ame2020.json")), parse_float=str)["entries"]
B = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"]))/1000 for e in ame
     if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
eps = mp.mpf("0.449")
def mmed(v):  # median (mean of middle pair for even n), exact in mpf
    v = sorted(v); n = len(v); return v[n//2] if n % 2 else (v[n//2-1]+v[n//2])/2
def fx(x, d): return mp.nstr(mp.nint(x*mp.mpf(10)**d)/mp.mpf(10)**d, 20)
def omega(A):
    n = A/2.0; c = 0; k = 0
    while True:
        c += (k+1)*(k+2)
        if c >= n: return (k+1)*(k+2)//2
        k += 1
pts = []
for (Z, N), b in B.items():
    if N % 2 and (Z, N-1) in B and (Z, N+1) in B: pts.append(("N", Z+N, (B[(Z, N-1)]-2*b+B[(Z, N+1)])/2))
    if Z % 2 and (Z-1, N) in B and (Z+1, N) in B: pts.append(("Z", Z+N, (B[(Z-1, N)]-2*b+B[(Z+1, N)])/2))
bins = [(17,30),(31,56),(57,100),(101,150),(151,220),(221,400),(6,16)]
res = {"S1": {}}
for lo, hi in bins:
    r = {}
    for sp in ("N", "Z"):
        cs = [d/(eps*omega(a)/(2*a)) for s, a, d in pts if s == sp and lo <= a <= hi]
        r[sp] = (fx(mmed(cs), 2), len(cs))
    res["S1"][f"{lo}-{hi}"] = r
core = [res["S1"][f"{lo}-{hi}"] for lo, hi in bins[:6]]
allc = [mp.mpf(v[s][0]) for v in core for s in "NZ"]
res["S1_flat_spread_pct"] = fx(100*(max(allc)-min(allc))/(sum(allc)/len(allc)), 1)
res["S1_NZ_diff_pct"] = [fx(100*abs(mp.mpf(v["N"][0])-mp.mpf(v["Z"][0]))/((mp.mpf(v["N"][0])+mp.mpf(v["Z"][0]))/2), 1) for v in core]
# S2 candidate integers
pts13 = [np.array(v) for v in itertools.product([-1,0,1], repeat=3) if (sum(abs(t) for t in v) == 2)]  # 12 FCC neighbours (units of a/2... use (±1,±1,0))
nb = [np.array(v) for v in itertools.product([-1,0,1], repeat=3) if sorted(map(abs, v)) == [0,1,1]]
cl = [np.zeros(3)] + nb; d2 = lambda a, b: round(float(np.sum((a-b)**2)), 6)
edges = [(i, j) for i, j in itertools.combinations(range(13), 2) if d2(cl[i], cl[j]) == 2]
tri = [t for t in itertools.combinations(range(13), 3) if all(d2(cl[a], cl[b]) == 2 for a, b in itertools.combinations(t, 2))]
tet = [t for t in itertools.combinations(range(13), 4) if all(d2(cl[a], cl[b]) == 2 for a, b in itertools.combinations(t, 2))]
base = {"fcc_vertices": 13, "fcc_contacts": 12, "fcc_edges": len(edges), "fcc_triangles": len(tri), "fcc_tetrahedra": len(tet),
        "SU4_4": 4, "SU4_6": 6, "SU4_10": 10, "SU4_15": 15, "SU4_20": 20, "SU4_20p": 20, "SU4_35": 35, "SU4_36": 36,
        "S2": 2, "S3": 6, "S4": 24, "S5": 120, "f_dims_1": 1, "f_dim_2": 2, "f_dim_3": 3, "f_dim_4": 4, "f_dim_5": 5, "f_dim_6": 6,
        "ico_vertices": 12, "ico_faces": 20, "ico_edges": 30, "ico_rot": 60}
cands = dict(base)
for (a, x), (b, y) in itertools.combinations_with_replacement(sorted(base.items()), 2):
    cands[f"{a}*{b}"] = x*y
win = (28.5, 31.0)
hits = sorted((k, v) for k, v in cands.items() if win[0] <= v <= win[1])
res["S2"] = {"n_candidates": len(cands), "n_distinct_values": len(set(cands.values())),
             "fcc": {k: base[k] for k in ("fcc_edges", "fcc_triangles", "fcc_tetrahedra")},
             "hits_in_window": hits, "n_hits": len(hits),
             "chance_expected_uniform_1_100": fx(mp.mpf(len(cands))*(mp.mpf("31.0")-mp.mpf("28.5"))/99, 2)}
from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
_WB_prov.stamp_staleness_metadata(res, script_path=__file__, engine=res.get("engine") or "python", q0_anchor=False)
print(json.dumps(res, indent=1, default=_mpf_strict_json_default)); json.dump(q0_stamped(res, "independent", "reads only AME2020 data; never reads q0"), open(os.path.join(HERE, "structure.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
