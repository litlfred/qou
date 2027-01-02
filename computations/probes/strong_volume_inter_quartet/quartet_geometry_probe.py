"""Geometry only (no AME): contact counts of production FCC clusters split by Wigner-quartet
tiling. Beans qou-h1e0, qou-brng; issue #11836. Diagnostic; nothing is wired. mpmath."""
import sys, os, json
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering
set_compute_dps(30)
AMAX = 300
order = build_fcc_shell_ordering(AMAX)
OFFS = [(a, b, c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]

def tile(s, o):
    return tuple((s[i] - o[i]) // 2 for i in range(3))

def counts(A):
    pts = order[:A]; E = 0; intra = {o: 0 for o in OFFS}
    for i in range(A):
        for j in range(i + 1, A):
            if sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3)) == 2:
                E += 1
                for o in OFFS:
                    if tile(pts[i], o) == tile(pts[j], o): intra[o] += 1
    return E, intra

rows = []
E_prev = None
for A in range(4, AMAX + 1):
    E, intra = counts(A)
    rows.append({"A": A, "E": E, "intra": {"".join(map(str, o)): v for o, v in intra.items()}})

def fit(ys, lo=16):
    sel = [(r["A"], y) for r, y in zip(rows, ys) if r["A"] >= lo]
    X = [mp.mpf(A) ** (-mp.mpf(1) / 3) for A, _ in sel]; Y = [mp.mpf(y) / A for A, y in sel]
    n = len(X); sx, sy = mp.fsum(X), mp.fsum(Y); sxx = mp.fsum(x * x for x in X); sxy = mp.fsum(x * y for x, y in zip(X, Y))
    sl = (n * sxy - sx * sy) / (n * sxx - sx * sx); v = (sy - sl * sx) / n
    return {"volume_per_A": mp.nstr(v, 6), "surface": mp.nstr(-sl, 6), "s_over_v": mp.nstr(-sl / v, 5)}

res = {"raw_contacts": fit([r["E"] for r in rows])}
for o in ["000", "111"]:
    res[f"intra_quartet_{o}"] = fit([r["intra"][o] for r in rows])
    res[f"inter_quartet_{o}"] = fit([r["E"] - r["intra"][o] for r in rows])
res["inter_quartet_mean_8_tilings"] = fit([r["E"] - mp.fsum(r["intra"].values()) / 8 for r in rows])
big = [r for r in rows if r["A"] > 40]
sp = [ (max(r["intra"].values()) - min(r["intra"].values())) / max(1, r["E"] - mp.fsum(r["intra"].values()) / 8) for r in big]
res["max_relative_tiling_spread_of_inter_A_gt_40"] = mp.nstr(max(sp), 5)
res["first_quartet_is_tile_000"] = sorted(order[:4]) == sorted([(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)])
res["bulk_note"] = "bulk: 12 contacts = 3 intra + 9 inter per nucleon; capped edges 3/deg give 3/2 bonds = intra bonds per nucleon"
out = {"probe": "strong_volume_inter_quartet/geometry", "beans": ["qou-h1e0", "qou-brng"], "issue": 11836,
       "result": res, "rows": [{"A": r["A"], "E": r["E"], "intra_000": r["intra"]["000"]} for r in rows]}
from qou_substrate.witness import WitnessBuilder as _WB
_payload = q0_stamped(out, "independent", "geometry of the quartet cells; reads no q0 anchor")
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python", q0_anchor="independent")
json.dump(_payload, open(os.path.join(HERE, "quartet-geometry.witness.json"), "w"), indent=1, default=_mpf_json_default)
for k, v in res.items(): print(k, v)
