#!/usr/bin/env python3
"""Bridge singlet reduction (issue 12284), variants S0, B1, B2, B3 of PREREGISTRATION.md. Scope (a); nothing wired."""
import json, sys, statistics as st
from collections import defaultdict
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]  # computations/
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps()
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
    if a not in cache: cache[a] = ev.complex_for_a(a)
    return cache[a]
F = mp.mpf(3) / 8
def edge_shares(comp, var):
    if var == "S0": return [half for _ in comp["edge_caps"]]
    tets = comp["tet_caps"]
    nt = _dd(int); intet = set()
    for t in tets:
        i, j, k, m = t[0], t[1], t[2], t[3]
        intet.update((i, j, k, m))
        for a_, b_ in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(a_, b_), max(a_, b_))] += 1
    quart = {}
    if var == "B3":
        used = set()
        for t in tets:
            q4 = tuple(t[:4])
            if used.isdisjoint(q4):
                used.update(q4)
                for x in q4: quart[x] = q4
    out = []
    for u, v, c in comp["edge_caps"]:
        sh = half
        if tets:
            if var in ("B1", "B2") and nt[(min(u, v), max(u, v))] == 0:
                if var == "B2" or (u in intet or v in intet): sh = half * F
            if var == "B3" and (quart.get(u) is not None or quart.get(v) is not None) and quart.get(u) != quart.get(v):
                sh = half * F
        out.append(sh)
    return out
def strong(z, n, var):
    a = z + n; comp = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    sh = edge_shares(comp, var)
    e = mp.fsum(s_ * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for s_, (u, v, _c) in zip(sh, comp["edge_caps"]))
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells
def Bfull(z, n, var):
    pre = strong(z, n, var) - mp.mpf(coulomb_energy_mev(z, z + n))
    return pre + shell.delta_b(z, n, pre)
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
VARS = ["S0", "B1", "B2", "B3"]
out = {"AME": {}, "primary": {}, "criteria": {}, "secondary": {}}
Dame = {k: ame_d[(2*k, 2*k)] - k * ame_d[(2, 2)] for k in (2, 3, 4, 5)}
out["AME"] = {str(4*k): mp.nstr(v, 5) for k, v in Dame.items()}
for var in VARS:
    D = {k: Bfull(2*k, 2*k, var) - k * Bfull(2, 2, var) for k in (2, 3, 4, 5)}
    out["primary"][var] = {str(4*k): mp.nstr(v, 5) for k, v in D.items()}
    ok8 = abs(D[2] - Dame[2]) <= mp.mpf("1.5")
    okh = all(abs(D[k] - Dame[k]) <= max(mp.mpf(3), mp.mpf("0.25") * abs(Dame[k])) for k in (3, 4, 5))
    out["criteria"][var] = {"8Be_within_1.5": bool(ok8), "12C_16O_20Ne_within": bool(okh), "B_4He": mp.nstr(Bfull(2, 2, var), 6)}
# secondary: all AME nuclei
rows = {v: [] for v in VARS}
for e in ame:
    z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
    if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    be = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    if be <= 0: continue
    for v in VARS: rows[v].append((z, n, be, Bfull(z, n, v)))
    if len(rows["S0"]) % 300 == 0: print(len(rows["S0"]), flush=True)
for v in VARS:
    err = [abs(b - be) / be for z, n, be, b in rows[v]]
    he = [x for x in rows[v] if (x[0], x[1]) == (2, 2)][0]
    out["secondary"][v] = {"N": len(rows[v]), "mean_pct": mp.nstr(100 * mp.fsum(err) / len(err), 6),
        "median_pct": mp.nstr(100 * sorted(err)[len(err) // 2], 6),
        "weighted_pct": mp.nstr(100 * mp.fsum(abs(b - be) for z, n, be, b in rows[v]) / mp.fsum(be for z, n, be, b in rows[v]), 6),
        "4He_err_pct": mp.nstr(100 * (he[3] - he[2]) / he[2], 5)}
print(_j.dumps(out, indent=1))
wb = WitnessBuilder("bridge-singlet-reduction", engine="mpmath", output_dir=HERE)
wb.add_assertion("S4_zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1) at proton pin")
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): bridge singlet-reduction variants, D(n alpha) and 2548-nucleus errors; corpus coulomb_energy_mev; nothing wired.", "results": out}))
