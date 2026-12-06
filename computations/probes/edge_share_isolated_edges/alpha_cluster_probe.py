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
VARS = ["S0","S4","S6","S8"]
ZD = q ** 3 / (q ** 2 + 1)

def share(var, n_tri, dmax=0, nt=0, ne=1):
    if var == "S6": return ZD ** min(mp.mpf(1), mp.mpf(nt) / ne)
    if var == "S8": return min(ZD ** min(mp.mpf(1), mp.mpf(nt) / ne), mp.mpf(6) / max(dmax, 1))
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

import json as _j
def parts(z, n, var):
    """strong total, edge part, cell part, coulomb"""
    a = z + n
    tot = strong(z, n, var)
    # cell part = strong with edge share zero: recompute via var S_zero
    return tot
def strong_cells_only(z, n):
    a = z + n; comp, ntri = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    return (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
            + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
            + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"]
                                   if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
out = {}
for var in VARS:
    row = {}
    for nal in (1, 2, 3, 4, 5):
        z = n = 2 * nal
        s = strong(z, n, var); ec = mp.mpf(coulomb_energy_mev(z, z + n))
        pre = s - ec; b = pre + shell.delta_b(z, n, pre)
        row[nal] = dict(S=s, C=ec, Bno=pre, B=b, cells=strong_cells_only(z, n), BAME=ame_d.get((z, n)))
    d = {}
    for nal in (2, 3, 4, 5):
        r, h = row[nal], row[1]
        d[f"{4*nal}"] = dict(
            D_total=mp.nstr(r["B"] - nal * h["B"], 6), D_AME=mp.nstr(r["BAME"] - nal * h["BAME"], 6),
            D_strong=mp.nstr(r["S"] - nal * h["S"], 6), D_coul=mp.nstr(-(r["C"] - nal * h["C"]), 6),
            D_cells=mp.nstr(r["cells"] - nal * h["cells"], 6), D_noshell=mp.nstr(r["Bno"] - nal * h["Bno"], 6))
    out[var] = dict(B_He4=mp.nstr(row[1]["B"], 6), B_He4_AME=mp.nstr(row[1]["BAME"], 6), D=d)
print(_j.dumps(out, indent=1))
wb = WitnessBuilder("alpha-cluster-share", engine="mpmath", output_dir=HERE)
wb.add_assertion("S4_zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1) at proton pin")
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): D(n alpha) under share variants, corpus Coulomb; nothing wired.", "results": out}))
