"""B1 of PREREGISTRATION.md: does one face-weight change carry the T10 volume and surface gaps?

Reads the committed T10 witness only; no producer is re-run. Exact mpmath arithmetic throughout.
"""
import json
from pathlib import Path

import mpmath as mp

mp.mp.dps = 50
HERE = Path(__file__).resolve().parent
T10 = HERE.parent / "heavy_overbinding_macroscopic" / "t10-bulk-vertex.json"
d = json.loads(T10.read_text(encoding="utf-8"))
M = lambda x: mp.mpf(str(x))
classes = ["b_pair", "b_like", "w_face", "w_tet", "w_hinge", "oct"]
weights = {"w_face": None, "w_tet": None}  # weights are not in the witness; B1d uses class totals

gap = d["gap"]
gv, gs, sgv, sgs = M(gap["g_v"]), M(gap["g_s"]), M(gap["g_v_se"]), M(gap["g_s_se"])
R_obs = gs / gv
sR_obs = abs(R_obs) * mp.sqrt((sgs / gs) ** 2 + (sgv / gv) ** 2)

sh = d["shells"]
u = [M(r["A"]) ** (-mp.mpf(1) / 3) for r in sh]
n = len(sh)


def fit(ys):
    """OLS y = v + s*u over the shells; returns v, s and their covariance."""
    X = mp.matrix([[1, ui] for ui in u])
    Y = mp.matrix(ys)
    XtX = X.T * X
    inv = XtX ** -1
    c = inv * (X.T * Y)
    res = Y - X * c
    s2 = sum(res[i] ** 2 for i in range(n)) / (n - 2)
    return c[0], c[1], inv * s2


rows = {}
for k in classes:
    v, s, C = fit([M(r[k]) for r in sh])
    R = s / v
    # delta method: dR/dv = -s/v^2, dR/ds = 1/v
    g = mp.matrix([[-s / v ** 2], [1 / v]])
    sR = mp.sqrt((g.T * C * g)[0])
    sig = mp.sqrt(sR_obs ** 2 + sR ** 2)
    rows[k] = {"v_k": v, "s_k": s, "R_k": R, "sigma_R_k": sR, "z": (R - R_obs) / sig,
               "x_k_required": -gv / v, "x_k_surface_implied": -gs / s}

f = rows["w_face"]
B1a = abs(f["R_k"] - R_obs) <= 2 * mp.sqrt(sR_obs ** 2 + f["sigma_R_k"] ** 2)
t = rows["w_tet"]
# B1d: bulk-neutral direction from the identity, delta w_f/w_f = x, delta w_t/w_t chosen so 2 dw_f + dw_t = 0
# requires the absolute weights, which the witness does not carry; report the per-unit-scale parts instead.
out = {
    "R_obs": R_obs, "sigma_R_obs": sR_obs, "g_v": gv, "g_s": gs,
    "classes": rows,
    "B1a_pass": bool(B1a),
    "B1d_note": "absolute weights not in witness; per-unit-scale volume/surface parts are v_k, s_k above",
}
fmt = lambda x: mp.nstr(x, 6) if isinstance(x, mp.mpf) else x
print(json.dumps({k: ({kk: {a: fmt(b) for a, b in vv.items()} for kk, vv in v.items()} if k == "classes" else fmt(v))
                  for k, v in out.items()}, indent=1))
(HERE / "b1-face-line.json").write_text(json.dumps(
    {k: ({kk: {a: str(b) for a, b in vv.items()} for kk, vv in v.items()} if k == "classes" else (str(v) if isinstance(v, mp.mpf) else v))
     for k, v in out.items()}, indent=1), encoding="utf-8")
