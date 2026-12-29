"""B1 of PREREGISTRATION.md: does one face-weight change carry the T10 volume and surface gaps?

Reads the committed T10 witness only; no producer is re-run. Exact arithmetic: every witness
value enters as a rational (sympy.Rational of its decimal string), shell positions as the exact
algebraic numbers A^(-1/3), and every fitted quantity is a closed form in those. Decimals are
produced only at display, by evalf.
"""
import json
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
T10 = HERE.parent / "heavy_overbinding_macroscopic" / "t10-bulk-vertex.json"
d = json.loads(T10.read_text(encoding="utf-8"))
Q = lambda x: sp.Rational(str(x))
classes = ["b_pair", "b_like", "w_face", "w_tet", "w_hinge", "oct"]

gap = d["gap"]
gv, gs, sgv, sgs = Q(gap["g_v"]), Q(gap["g_s"]), Q(gap["g_v_se"]), Q(gap["g_s_se"])
R_obs = gs / gv
var_R_obs = R_obs ** 2 * ((sgs / gs) ** 2 + (sgv / gv) ** 2)

sh = d["shells"]
u = [sp.Integer(int(r["A"])) ** sp.Rational(-1, 3) for r in sh]
n = len(sh)
S0, S1, S2 = sp.Integer(n), sum(u), sum(ui ** 2 for ui in u)
det = S0 * S2 - S1 ** 2


def fit(ys):
    """Closed-form OLS y = v + s*u over the shells; returns v, s and the (v, s) covariance."""
    Sy = sum(ys)
    Suy = sum(ui * yi for ui, yi in zip(u, ys))
    v = (S2 * Sy - S1 * Suy) / det
    s = (S0 * Suy - S1 * Sy) / det
    s2 = sum((yi - v - s * ui) ** 2 for ui, yi in zip(u, ys)) / (n - 2)
    return v, s, (s2 * S2 / det, -s2 * S1 / det, s2 * S0 / det)


def show(x, k=6):
    return str(sp.N(x, k))


rows, exact = {}, {}
for k in classes:
    v, s, (cvv, cvs, css) = fit([Q(r[k]) for r in sh])
    R = s / v
    # delta method: dR/dv = -s/v^2, dR/ds = 1/v
    var_R = (s / v ** 2) ** 2 * cvv - 2 * (s / v ** 2) * (1 / v) * cvs + (1 / v) ** 2 * css
    var = var_R_obs + var_R
    exact[k] = (R, var)
    rows[k] = {"v_k": show(v), "s_k": show(s), "R_k": show(R), "sigma_R_k": show(sp.sqrt(var_R)),
               "z": show((R - R_obs) / sp.sqrt(var)), "x_k_required": show(-gv / v),
               "x_k_surface_implied": show(-gs / s)}

R_face, var_face = exact["w_face"]
# B1a: |R_face - R_obs| <= 2 sigma, decided on squares (exact sign of an algebraic number)
B1a = bool(sp.N((R_face - R_obs) ** 2 - 4 * var_face, 30) <= 0)  # evalf of an exact expression, sign only
out = {
    "R_obs": show(R_obs), "sigma_R_obs": show(sp.sqrt(var_R_obs)), "g_v": show(gv), "g_s": show(gs),
    "classes": rows,
    "B1a_pass": B1a,
    "B1d_note": "absolute weights not in witness; per-unit-scale volume/surface parts are v_k, s_k above",
    "arithmetic": "exact: rationals from witness decimals, A^(-1/3) algebraic; decimals at display only",
}
print(json.dumps(out, indent=1))
(HERE / "b1-face-line.json").write_text(json.dumps(out, indent=1) + "\n", encoding="utf-8")
