#!/usr/bin/env python3
"""Cell-level share from tetrahedral membership (PREREGISTRATION_CELL.md), issue 12300. Scope (a); nothing wired."""
import json, sys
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
def tet_nodes(comp): return [tuple(t[:4]) for t in comp["tet_caps"]]
def max_packings(tets, limit=2000):
    """All maximum sets of vertex-disjoint tetrahedra (exact branch and bound), capped at `limit` sets."""
    best = [0, []]
    n = len(tets)
    def rec(i, used, chosen):
        if len(chosen) + (n - i) < best[0]: return
        if i == n:
            if len(chosen) > best[0]: best[0] = len(chosen); best[1] = [tuple(chosen)]
            elif len(chosen) == best[0] and len(best[1]) < limit: best[1].append(tuple(chosen))
            return
        t = tets[i]
        if used.isdisjoint(t): rec(i + 1, used | set(t), chosen + [i])
        rec(i + 1, used, chosen)
    rec(0, frozenset(), [])
    return best[0], best[1]
def greedy_packing(tets):
    used = set(); ch = []
    for i, t in enumerate(tets):
        if used.isdisjoint(t): used.update(t); ch.append(i)
    return tuple(ch)
def choose(a, comp):
    tets = tet_nodes(comp)
    if not tets: return [()]
    if a <= 24:
        k, sets = max_packings(tets); return sets
    return [greedy_packing(tets)]
def quart_map(comp, chosen):
    tets = tet_nodes(comp); qm = {}
    for qi, ti in enumerate(chosen):
        for x in tets[ti]: qm[x] = qi
    return qm
def octa_counts(comp, a):
    pts = ev._fcc_pts[:a]; idx = {p: i for i, p in enumerate(pts)}; no = _dd(int)
    cs = set()
    for (x, y, z) in pts:
        for d in ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1)):
            c = (x+d[0], y+d[1], z+d[2])
            if (c[0]+c[1]+c[2]) % 2: cs.add(c)
    ds = ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))
    for c in cs:
        vs = [(c[0]+d[0], c[1]+d[1], c[2]+d[2]) for d in ds]
        if all(v in idx for v in vs):
            ii = [idx[v] for v in vs]
            for u in range(6):
                for w in range(u+1, 6):
                    if w != u ^ 1 and not (u//2 == w//2):
                        no[(min(ii[u], ii[w]), max(ii[u], ii[w]))] += 1
    return no
def edge_shares(comp, var, qm=None):
    if var == "S0": return [half for _ in comp["edge_caps"]]
    nt = _dd(int)
    for t in comp["tet_caps"]:
        i, j, k, m = t[0], t[1], t[2], t[3]
        for a_, b_ in ((i, j), (i, k), (i, m), (j, k), (j, m), (k, m)): nt[(min(a_, b_), max(a_, b_))] += 1
    no = octa_counts(comp, comp["A"]) if var in ("O", "TO") else {}
    out = []
    for u, v, c in comp["edge_caps"]:
        key = (min(u, v), max(u, v)); t = nt[key]; o = no.get(key, 0)
        out.append({"T": mp.mpf(t) / 4, "O": mp.mpf(o) / 4, "TO": mp.mpf(t + o) / 8}[var])
    return out
def strong(z, n, var, qm=None):
    a = z + n; comp = prep(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    sh = edge_shares(comp, var, qm)
    e = mp.fsum(s_ * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for s_, (u, v, _c) in zip(sh, comp["edge_caps"]))
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    cells = (wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
             + wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
             + ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2))
    return e + cells
def Bfull(z, n, var, qm=None):
    pre = strong(z, n, var, qm) - mp.mpf(coulomb_energy_mev(z, z + n))
    return pre + shell.delta_b(z, n, pre)
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
VARS = ["S0", "T", "O", "TO"]
out = {"AME": {}, "primary": {}, "secondary": {}, "packing": {}}
Dame = {k: ame_d[(2*k, 2*k)] - k * ame_d[(2, 2)] for k in (2, 3, 4, 5)}
out["AME"] = {str(4*k): mp.nstr(v, 5) for k, v in Dame.items()}
he_s0 = Bfull(2, 2, "S0")
for k in (2, 3, 4, 5):
    a = 4 * k; comp = prep(a)
    tets = tet_nodes(comp); sets = choose(a, comp)
    nq = len(sets[0]); Ds = []
    Dv = {v_: Bfull(2*k, 2*k, v_) - k * Bfull(2, 2, v_) for v_ in ("T", "O", "TO")}
    Ds = []
    d0 = Bfull(2*k, 2*k, "S0") - k * he_s0
    out["packing"][str(a)] = {"n_tets": len(tets), "max_disjoint": nq, "perfect": nq == k, "n_max_packings": len(sets)}
    out["primary"][str(a)] = {"S0": mp.nstr(d0, 5), **{v_: mp.nstr(x_, 5) for v_, x_ in Dv.items()}, "AME": mp.nstr(Dame[k], 5)}
    print(a, out["packing"][str(a)], out["primary"][str(a)], flush=True)
# secondary: all AME nuclei
rows = {v: [] for v in VARS}
for e in ame:
    z, n, a = int(e["Z"]), int(e["N"]), int(e["A"])
    if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None: continue
    be = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    if be <= 0: continue
    for v_ in VARS: rows[v_].append((z, n, be, Bfull(z, n, v_)))
    if len(rows["S0"]) % 300 == 0: print(len(rows["S0"]), flush=True)
for v in VARS:
    err = [abs(b - be) / be for z, n, be, b in rows[v]]
    he = [x for x in rows[v] if (x[0], x[1]) == (2, 2)][0]
    out["secondary"][v] = {"N": len(rows[v]), "mean_pct": mp.nstr(100 * mp.fsum(err) / len(err), 6),
        "median_pct": mp.nstr(100 * sorted(err)[len(err) // 2], 6),
        "weighted_pct": mp.nstr(100 * mp.fsum(abs(b - be) for z, n, be, b in rows[v]) / mp.fsum(be for z, n, be, b in rows[v]), 6),
        "4He_err_pct": mp.nstr(100 * (he[3] - he[2]) / he[2], 5)}
print(_j.dumps(out, indent=1))
wb = WitnessBuilder("bridge-octa-share", engine="mpmath", output_dir=HERE)
wb.add_assertion("S4_zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1) at proton pin")
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): bridge singlet-reduction variants, D(n alpha) and 2548-nucleus errors; corpus coulomb_energy_mev; nothing wired.", "results": out}))
