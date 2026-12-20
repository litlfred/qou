"""Strand-level (3A node) effective conductance for the two-coupling g. Preregistration beside this file. python-flint ball arithmetic, no float64; scope (a)."""
import sys, json, pathlib
sys.path.insert(0, "computations")
from flint import arb, arb_mat, ctx
import mpmath as mp
from mpmath import mpf
from qou_substrate.precision import set_compute_dps
import tetrahedral_3d_simplicial_binding as T
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)
set_compute_dps(30); ctx.prec = 200
HERE = pathlib.Path(__file__).resolve().parent
r = json.loads((HERE.parent / "two_coupling_scale_g" / "result.json").read_text(), parse_float=str)
bands = r["bands_A"]; g = [mpf(x) for x in r["T1_g_needed_over_E0_at_band"]]
pts = T.build_fcc_shell_ordering(220)
spread = lambda v: max(v) / min(v)

def ceff(A, win):
    P = pts[:A]
    adj = [[] for _ in range(A)]
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - b) ** 2 for a, b in zip(P[i], P[j])) == 2:
                adj[i].append(j); adj[j].append(i)
    cap = [arb(3) / max(3, len(a)) for a in adj]
    strand = {}
    for u in range(A):
        nb = sorted(adj[u], key=lambda v: tuple(P[v][k] - P[u][k] for k in range(3)))
        for idx, v in enumerate(nb):
            strand[(u, v)] = idx % 3
    N = 3 * A
    L = [[arb(0)] * N for _ in range(N)]
    def add(a, b, w):
        L[a][b] -= w; L[b][a] -= w; L[a][a] += w; L[b][b] += w
    for v in range(A):
        for s in range(3):
            for t in range(s + 1, 3):
                add(3 * v + s, 3 * v + t, arb(win))
    bonds = []
    for u in range(A):
        for v in adj[u]:
            if v > u:
                a = 3 * u + strand[(u, v)]; b = 3 * v + strand[(v, u)]
                add(a, b, (cap[u] * cap[v]).sqrt()); bonds.append((a, b))
    M = arb_mat(N, N, [L[i][j] + arb(1) / N for i in range(N) for j in range(N)])
    Minv = M.inv()
    Cs = []
    for a, b in bonds:
        R = Minv[a, a] + Minv[b, b] - 2 * Minv[a, b]
        Cs.append(1 / R)
    mean = sum(Cs, arb(0)) / len(Cs)
    return mpf(mean.mid().str(30, radius=False)), len(Cs)

out = {"label": "comparison only; scope (a); nothing wired", "bands_A": bands, "nodes": [3 * a for a in bands]}
for win in (1, 3, 10):
    C = [ceff(a, win) for a in bands]
    out[f"w_in={win}"] = {"mean_C_eff_bond_strands": [mp.nstr(c[0], 8) for c in C],
                          "spread_g_over_Ceff": mp.nstr(spread([x / c[0] for x, c in zip(g, C)]), 6)}
    print(win, out[f"w_in={win}"], flush=True)
out["pass_bar_1.3"] = bool(min(mpf(out[f"w_in={w}"]["spread_g_over_Ceff"]) for w in (1, 3, 10)) <= mpf("1.3"))
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default)); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
