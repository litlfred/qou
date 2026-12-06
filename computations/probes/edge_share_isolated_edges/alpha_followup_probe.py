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
VARS = []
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

import json as _j
from collections import defaultdict as _dd
cache = {}
def prep(a):
    if a not in cache:
        cache[a] = ev.complex_for_a(a)
    return cache[a]
def build(z, n, sh, cells_on=True):
    a = z + n; comp = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    deg = _dd(int)
    for u, v, _c in comp["edge_caps"]: deg[u] += 1; deg[v] += 1
    e = mp.fsum(sh(max(deg[u], deg[v])) * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for u, v, _c in comp["edge_caps"])
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + (cells if cells_on else 0), comp, deg
def Bfull(z, n, sh, cells_on=True):
    s, *_ = build(z, n, sh, cells_on)
    pre = s - mp.mpf(coulomb_energy_mev(z, z + n))
    return pre + shell.delta_b(z, n, pre)
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
def D(sh, nal, cells_on=True):
    return Bfull(2*nal, 2*nal, sh, cells_on) - nal * Bfull(2, 2, sh, cells_on)
def Dame(nal): return ame_d[(2*nal, 2*nal)] - nal * ame_d[(2, 2)]
half = mp.mpf(1) / 2
rules = {"S0": lambda d: half, "T1a_min(1/2,3/d)": lambda d: min(half, mp.mpf(3) / d),
         "T1b_min(1,3/d)": lambda d: min(mp.mpf(1), mp.mpf(3) / d)}
out = {"AME": {str(4*k): mp.nstr(Dame(k), 5) for k in (2, 3, 4, 5)}, "T1": {}, "T2_cells_off": {}, "T3": {}, "T4": {}}
for name, sh in rules.items():
    out["T1"][name] = {str(4*k): mp.nstr(D(sh, k), 5) for k in (2, 3, 4, 5)}
out["T2_cells_off"] = {str(4*k): mp.nstr(D(rules["S0"], k, False), 5) for k in (2, 3, 4, 5)}
def solve(k):
    f = lambda s: D(lambda d: s, k) - Dame(k)
    lo, hi = mp.mpf(0), mp.mpf(1)
    flo, fhi = f(lo), f(hi)
    if flo * fhi > 0: return None
    for _ in range(50):
        mid = (lo + hi) / 2
        if f(lo) * f(mid) <= 0: hi = mid
        else: lo = mid
    return (lo + hi) / 2
out["T3"] = {str(4*k): (mp.nstr(solve(k), 5) if solve(k) is not None else "no root in [0,1]") for k in (2, 3, 4, 5)}
for a, z in ((4, 2), (8, 4), (16, 8)):
    _s, comp, deg = build(z, z, rules["S0"])
    tot = _dd(lambda: mp.mpf(0))
    for u, v, c in comp["edge_caps"]:
        tot[u] += half * c; tot[v] += half * c
    out["T4"][str(a)] = {"max_node_share_weight": mp.nstr(max(tot.values()), 5), "mean_node_share_weight": mp.nstr(mp.fsum(tot.values()) / len(tot), 5),
                         "mean_node_degree": mp.nstr(sum(deg.values()) / len(deg), 5)}
print(_j.dumps(out, indent=1))
wb = WitnessBuilder("alpha-followup", engine="mpmath", output_dir=HERE)
wb.add_assertion("S4_zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1) at proton pin")
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): alpha-multiple D under degree cap, cells off, flat share solve; nothing wired.", "results": out}))
