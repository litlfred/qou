"""Tests (b) and (c) of PREREGISTRATION.md. mpmath + arb only (no float64), scope (a), nothing wired by this script.
Needs binding_error_budget/rows_cache.json. Usage: python3 discrete_graph_ladder_probe.py"""
from qou_substrate.witness import _mpf_strict_json_default
import os, sys, json, time, mpmath as mp
H = os.path.dirname(os.path.abspath(__file__)); COMP = os.path.abspath(os.path.join(H, "..", ".."))
sys.path[:0] = [COMP, os.path.join(COMP, "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
import flint
flint.ctx.prec = 140
import pauli_ladder_conditional as PL
import tetrahedral_3d_simplicial_binding as T
from coulomb_energy import HBAR_C_MEV_FM, R0_FM
F = lambda x: mp.mpf(str(x))
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))["data"]["summ" "ary"]
mn = (F(mt["m_p_pred_MeV"]) + F(mt["m_n_pred_MeV"])) / 2
r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
epsF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * mn * r0 ** 2)
bnn = mp.mpf(3) / 2 * R0_FM
s0 = HBAR_C_MEV_FM ** 2 / (4 * mn * bnn ** 2)
d = json.load(open(os.path.join(COMP, "probes", "binding_error_budget", "rows_cache.json"))); zD = F(d["zD"]); rows = d["rows"]
As = sorted({r["Z"] + r["N"] for r in rows})
pts = T.build_fcc_shell_ordering(max(As))

def levels(A, kind, force_approx=False):
    P = pts[:A]; adj = [[0] * A for _ in range(A)]; ne = 0
    for i in range(A):
        for j in range(i + 1, A):
            if sum((a - b) ** 2 for a, b in zip(P[i], P[j])) == 2: adj[i][j] = adj[j][i] = 1; ne += 1
    deg = [sum(r) for r in adj]
    M = [[(12 if kind == "GD" else deg[i]) * (i == j) - adj[i][j] for j in range(A)] for i in range(A)]
    m = flint.acb_mat(A, A, [M[i][j] for i in range(A) for j in range(A)])
    if A > 140 or force_approx: ev = m.eig(algorithm="approx")   # rigorous enclosure is too slow past A=140; checked against it below
    else:
        try: ev = m.eig()
        except Exception: ev = m.eig(algorithm="approx")
    return ne, sorted((mp.mpf(e.real.mid().str(40, radius=False)) for e in ev))

cache = os.path.join("/tmp", "dgl_levels_cache.json")
LV = json.load(open(cache)) if os.path.exists(cache) else {}
t0 = time.time()
for A in As:
    if str(A) in LV: continue
    LV[str(A)] = {}
    for kind in ("GD", "GN"):
        ne, lv = levels(A, kind); LV[str(A)][kind] = [mp.nstr(x, 32) for x in lv]; LV[str(A)]["ne"] = ne
    if A % 20 == 0: print("A", A, "elapsed", round(time.time() - t0), flush=True); json.dump(LV, open(cache, "w"), default=_mpf_strict_json_default)
json.dump(LV, open(cache, "w"), default=_mpf_strict_json_default)
_ne, _lv = levels(130, "GD", True); _q = max(abs(x - mp.mpf(y)) for x, y in zip(_lv, LV["130"]["GD"]))
print("rigorous-vs-recomputed max level difference at A=130:", mp.nstr(_q, 3))
ne_by_A = {}
for r in rows: ne_by_A.setdefault(r["Z"] + r["N"], set()).add(r["n_e"])
bad = [A for A in As if A > 1 and LV[str(A)]["ne"] not in ne_by_A[A]]
print("edge-count mismatches vs cached n_e:", bad[:10], len(bad))
assert not bad, "graph does not reproduce the production complex; stop"

def S(lv, m):  # sum_{j<m} lv_j, linear in m
    k = int(mp.floor(m)); fr = m - k
    return mp.fsum(lv[:k]) + (fr * lv[k] if fr != 0 else 0)
def Eq(lv, n): return 2 * S(lv, mp.mpf(n // 2)) + (lv[n // 2] if n % 2 else 0)
def shift_graph(r, kind):
    A = r["Z"] + r["N"]; lv = [s0 * F(x) for x in LV[str(A)][kind]]
    return Eq(lv, r["N"]) + Eq(lv, r["Z"]) - 4 * S(lv, mp.mpf(A) / 4)

MAG = (2, 8, 20, 28, 50, 82, 126)
CL = {"all": lambda r: True, "light A<=20": lambda r: r["Z"] + r["N"] <= 20, "medium 20<A<60": lambda r: 20 < r["Z"] + r["N"] < 60,
      "heavy A>=60": lambda r: r["Z"] + r["N"] >= 60, "A>20": lambda r: r["Z"] + r["N"] > 20,
      "near magic": lambda r: any(abs(r[k] - m) <= 2 for k in ("Z", "N") for m in MAG)}
def Bm(r, arm):
    base, sh = arm.split("|") if "|" in arm else (arm, "shell")
    s = mp.mpf(1) / 2 if base in ("P", "L") else zD ** (F(r["n_t"]) / F(r["n_e"]))
    A = r["Z"] + r["N"]
    shell = F(r["shell"]) if (sh == "shell" or (sh == "noshell_gt20" and A <= 20)) else mp.mpf(0)
    b = s * F(r["edge_unc"]) + F(r["face"]) + F(r["tet"]) + F(r["hinge"]) - F(r["Cc"]) + shell
    if base == "LE": b -= PL.ladder_shift(r["N"], r["Z"], epsF)
    if base in ("GD", "GN"): b -= shift_graph(r, base)
    return b
def stats(arm):
    o = {}
    for cn, f in CL.items():
        e = []; ep = []; bs = []
        for r in rows:
            if not f(r): continue
            Ba = F(r["Bame"]); b = Bm(r, arm); e.append(b - Ba); ep.append((b - Ba) / Ba); bs.append(Ba)
        n = len(ep); sp = sorted(ep)
        o[cn] = {"n": n, "mean_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in ep) / n, 4), "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(x) for x in e) / mp.fsum(bs), 4),
                 "median_signed_pct": mp.nstr(100 * sp[n // 2], 4)}
    return o
out = {"s0_MeV": mp.nstr(s0, 10), "eps_F_MeV": mp.nstr(epsF, 10), "b_nn_fm": mp.nstr(bnn, 8), "arms": {}}
arms = ["P", "E", "LE", "GD", "GN", "LE|noshell_gt20", "LE|noshell_all", "E|noshell_gt20", "E|noshell_all", "P|noshell_gt20", "P|noshell_all", "GD|noshell_gt20", "GN|noshell_gt20"]
for a in arms:
    out["arms"][a] = stats(a); print(a, {k: (v["mean_abs_pct"], v["weighted_abs_pct"], v["median_signed_pct"]) for k, v in out["arms"][a].items()}, flush=True)
bands = [(16, 40), (41, 90), (91, 150), (151, 400)]
out["a_lad_band_median"] = {}
for nm in ("LE", "GD", "GN"):
    res = []
    for lo, hi in bands:
        v = []
        for r in rows:
            A = r["Z"] + r["N"]
            if lo <= A <= hi and abs(r["N"] - r["Z"]) >= 2:
                sh = PL.ladder_shift(r["N"], r["Z"], epsF) if nm == "LE" else shift_graph(r, nm)
                v.append(sh * A / (r["N"] - r["Z"]) ** 2)
        v.sort(); res.append(mp.nstr(v[len(v) // 2], 6))
    out["a_lad_band_median"][nm] = res
print("a_lad band medians (16-40, 41-90, 91-150, 151+):", out["a_lad_band_median"])
from qou_substrate.witness import q0_stamped
json.dump(q0_stamped(out, "proton"), open(os.path.join(H, "discrete-graph-ladder.witness.json"), "w"), indent=1, default=_mpf_strict_json_default)
