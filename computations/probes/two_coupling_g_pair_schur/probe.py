"""Pair-Schur (effective conductance) A-law for the two-coupling g. Preregistration beside this file. mpmath, no float64; scope (a)."""
import sys, json, pathlib
sys.path.insert(0, "computations")
import mpmath as mp
from mpmath import mpf, matrix
from qou_substrate.precision import set_compute_dps
import tetrahedral_3d_simplicial_binding as T
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
set_compute_dps(30)
HERE = pathlib.Path(__file__).resolve().parent
r = json.loads((HERE.parent / "two_coupling_scale_g" / "result.json").read_text(), parse_float=str)
bands = r["bands_A"]; g = [mpf(x) for x in r["T1_g_needed_over_E0_at_band"]]
pts = T.build_fcc_shell_ordering(220)
spread = lambda v: max(v) / min(v)

def ceff(A, weighted):
    P = pts[:A]
    adj = [[] for _ in range(A)]
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - b) ** 2 for a, b in zip(P[i], P[j])) == 2:
                adj[i].append(j); adj[j].append(i)
    cap = [mpf(3) / max(3, len(a)) for a in adj]
    L = matrix(A, A)
    edges = []
    for i in range(A):
        for j in adj[i]:
            if j > i:
                w = mp.sqrt(cap[i] * cap[j]) if weighted else mpf(1)
                L[i, j] -= w; L[j, i] -= w; L[i, i] += w; L[j, j] += w
                edges.append((i, j))
    M = L.copy()
    for i in range(A):
        for j in range(A):
            M[i, j] += mpf(1) / A
    Minv = mp.inverse(M)
    Pp = lambda i, j: Minv[i, j] - mpf(1) / A
    Rs = [Pp(i, i) + Pp(j, j) - 2 * Pp(i, j) for i, j in edges]
    Cs = [1 / x for x in Rs]
    return sum(Cs) / len(Cs), len(Rs) / sum(Rs)

out = {"label": "comparison only; scope (a); nothing wired", "bands_A": bands}
for tag, wt in (("weighted", True), ("unweighted_control", False)):
    C = [ceff(a, wt) for a in bands]
    out[tag] = {"mean_C_eff": [mp.nstr(c[0], 8) for c in C], "inv_mean_R": [mp.nstr(c[1], 8) for c in C],
                "spread_g_over_Ceff": mp.nstr(spread([x / c[0] for x, c in zip(g, C)]), 6),
                "spread_g_over_inv_mean_R": mp.nstr(spread([x / c[1] for x, c in zip(g, C)]), 6)}
out["control_1_over_Aminus1_spread"] = mp.nstr(spread([x * (a - 1) for x, a in zip(g, bands)]), 6)
out["pass_bar_1.3"] = bool(min(mpf(out["weighted"]["spread_g_over_Ceff"]), mpf(out["weighted"]["spread_g_over_inv_mean_R"])) <= mpf("1.3"))
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default)); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
