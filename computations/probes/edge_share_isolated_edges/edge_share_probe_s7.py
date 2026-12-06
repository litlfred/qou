#!/usr/bin/env python3
"""Edge share on cell-free edges: variants S0-S3 over the 2542 AME nuclei (see PREREGISTRATION.md).
Scope (a); nothing wired. mpmath; production recipe of PR 12115 with only the edge share changed."""
import json, sys, statistics as st
from qou_substrate.precision import set_compute_dps  # noqa: E402
from collections import defaultdict
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
set_compute_dps(30)
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from coulomb_energy import coulomb_energy_mev
from nuclear_shell_term import ShellTerm
from qou_substrate.witness import WitnessBuilder

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
half = mp.mpf(1) / 2
VARS = ["S7"]
ZD = q ** 3 / (q ** 2 + 1)

def share(var, n_tri, dmax=0, nt=0, ne=1):
    if var == "S6": return ZD ** min(mp.mpf(1), mp.mpf(nt) / ne)
    if var == "S7": return min(ZD ** min(mp.mpf(1), mp.mpf(nt) / ne), min(ZD, mp.mpf(6) / max(dmax, 1)))
    if var == "S5": return min(ZD, mp.mpf(6) / max(dmax, 1))
    if var == "S0": return half
    if var == "S1": return mp.mpf(1) if n_tri == 0 else half
    if var == "S2": return mp.mpf(1) if n_tri == 0 else mp.mpf(1) / n_tri
    if var == "S4": return ZD
    return mp.mpf(1)

cache = {}
def prep(a):
    if a not in cache:
        comp = ev.complex_for_a(a)
        ntri = defaultdict(int)
        for i, j, k, c in comp["tri_caps"]:
            for u, v in ((i, j), (i, k), (j, k)): ntri[(min(u, v), max(u, v))] += 1
        cache[a] = (comp, ntri)
    return cache[a]

def strong(z, n, var):
    a = z + n; comp, ntri = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    deg = defaultdict(int)
    for u, v, _c in comp["edge_caps"]:
        deg[u] += 1; deg[v] += 1
    nt_, ne_ = len(comp["tri_caps"]), len(comp["edge_caps"])
    e = mp.fsum(share(var, ntri[(min(u, v), max(u, v))], max(deg[u], deg[v]), nt_, ne_) * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like)
                for u, v, _c in comp["edge_caps"])
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                                    if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells

res = {v: [] for v in VARS}; cellfree = []
for e in ame:
    z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
    if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    be = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    if be <= 0: continue
    comp, ntri = prep(a)
    nfree = sum(1 for u, v, _c in comp["edge_caps"] if ntri[(min(u, v), max(u, v))] == 0)
    if nfree: cellfree.append((z, n, a, nfree))
    ec = mp.mpf(coulomb_energy_mev(z, a))
    for v in VARS:
        pre = strong(z, n, v) - ec
        b = pre + shell.delta_b(z, n, pre)
        res[v].append((z, n, a, be, b))
    if len(res["S7"]) % 300 == 0: print(len(res["S7"]), flush=True)

def summ(rows):
    err = [abs(b - be) / be for z, n, a, be, b in rows]
    return {"N": len(rows), "mean_pct": mp.nstr(100 * mp.mpf(st.mean(map(float, err))), 6),
            "median_pct": mp.nstr(100 * mp.mpf(st.median(map(float, err))), 6),
            "weighted_pct": mp.nstr(100 * mp.fsum(abs(b - be) for *_, be, b in rows) / mp.fsum(be for *_, be, b in rows), 6)}
out = {"variants": {v: summ(res[v]) for v in VARS}, "light": {}}
for v in VARS:
    for key in ((1, 1), (1, 2), (2, 1), (2, 2)):
        r = [x for x in res[v] if (x[0], x[1]) == key]
        if r:
            z, n, a, be, b = r[0]; out["light"][f"{v}|Z{z}N{n}"] = {"B_pred": mp.nstr(b, 8), "B_AME": mp.nstr(be, 8), "err_pct": mp.nstr(100 * (b - be) / be, 6)}
out["bands"] = {}
for v in VARS:
    for lo, hi in [(2, 16), (17, 56), (57, 150), (151, 400)]:
        sub = [x for x in res[v] if lo <= x[2] <= hi]
        out["bands"][f"{v}|{lo}-{hi}"] = {"N": len(sub), "median_abs_pct": mp.nstr(100 * mp.mpf(st.median([float(abs(b - be) / be) for z, n, a, be, b in sub])), 5),
                                          "median_signed_pct": mp.nstr(100 * mp.mpf(st.median([float((b - be) / be) for z, n, a, be, b in sub])), 5)}
out["cell_free_edge_nuclei"] = {"count": len(cellfree), "max_A": max(c[2] for c in cellfree) if cellfree else None, "examples": cellfree[:12]}
# Q4: mean share under S2 on A=208 complex
comp, ntri = prep(208)
out["S2_mean_share_A208"] = mp.nstr(mp.fsum(share("S2", ntri[(min(u, v), max(u, v))]) for u, v, _c in comp["edge_caps"]) / len(comp["edge_caps"]), 8)
out["S2_mean_ntri_A208"] = mp.nstr(mp.fsum(ntri[(min(u, v), max(u, v))] for u, v, _c in comp["edge_caps"]) / len(comp["edge_caps"]), 8)
print(json.dumps(out, indent=1, default=str))
wb = WitnessBuilder("edge-share-s7", engine="mpmath", output_dir=HERE)
wb.add_assertion("S5_zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1) at proton pin")
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): edge share variants on cell-free edges; nothing wired.", "results": out}))
