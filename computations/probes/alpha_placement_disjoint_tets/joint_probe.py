#!/usr/bin/env python3
"""Joint score: placement rule x 4He quartet repair (J0 production, J1 share 1 in quartets, J2 = J1 + singlet U_a), PR 12357 rules.
Quartets under G2 are the placed unit tetrahedra (index chunks of 4); under P0 a maximal disjoint packing. Scope (a); nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate"), str(HERE)]
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
import tetrahedral_3d_simplicial_binding as TB
from coulomb_energy import coulomb_energy_mev
from nuclear_shell_term import ShellTerm
import placement_rules as PR
q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
half = mp.mpf(1) / 2
res = {}
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
for rule in ("P0", "G2"):
    order = {"P0": PR.order_P0, "G2": PR.order_G2}[rule]
    class Ev(TB.TetrahedralSimplicialEvaluator):
        def complex_for_a(self, a):
            c = self._comp_cache.get(a)
            if c is None:
                c = TB.precompute_complex_for_a(a, order(a), self._inv_d_cache); self._comp_cache[a] = c
            return c
    ev = Ev(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430); shell = ShellTerm(nuc["m_p_pred_MeV"], q)
    BP = ev.b_pair_mev; RHO = ev.rho_q1; BL = BP * ev.w_like_ratio
    def B(z, n, quartets, mode):
        a = z + n; comp = ev.complex_for_a(a); pp, npf = comp["p_pref"], comp["n_pref"]
        is_p = [False] * a
        for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
        inq = {x: qi for qi, t in enumerate(quartets) for x in t}
        w = lambda u, v: BP if is_p[u] != is_p[v] else BL
        e = mp.mpf(0)
        for u, v, _c in comp["edge_caps"]:
            inside = u in inq and v in inq and inq[u] == inq[v]
            e += half * w(u, v) if (mode == "J0" or not inside) else (w(u, v) if mode == "J1" else BP)
        face = BP * RHO * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
        tet = BP * RHO ** 2 * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
        hin = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
        pre = e + face + tet + hin - mp.mpf(coulomb_energy_mev(z, a))
        return pre + shell.delta_b(z, n, pre)
    q4 = (tuple(range(4)),)
    # node indices of order(4) are the 4 hole-tetrahedron sites, identical across rules
    Bhe = {m: B(2, 2, q4, m) for m in ("J0", "J1", "J2")}
    rr = {"B4": {m: mp.nstr(Bhe[m], 7) for m in Bhe}}
    for k in range(2, 6):
        a = 4 * k; comp = ev.complex_for_a(a)
        if rule == "G2": quartets = tuple(tuple(range(4 * i, 4 * i + 4)) for i in range(k))
        else:
            tets = [tuple(t[:4]) for t in comp["tet_caps"]]; best = [()]
            def rec(i, used, ch):
                if len(ch) + (len(tets) - i) <= len(best[0]): return
                if i == len(tets): best[0] = ch if len(ch) > len(best[0]) else best[0]; return
                if used.isdisjoint(tets[i]): rec(i + 1, used | set(tets[i]), ch + (tets[i],))
                rec(i + 1, used, ch)
            rec(0, frozenset(), ()); quartets = best[0]
        if rule == "G2":  # verify chunks are unit tetrahedra of the complex
            tset = {frozenset(t[:4]) for t in comp["tet_caps"]}; assert all(frozenset(c) in tset for c in quartets)
        Bam = ame_d[(2 * k, 2 * k)]; Dame = Bam - k * ame_d[(2, 2)]
        rr[str(a)] = {"n_quartets": len(quartets), "AME_D": mp.nstr(Dame, 5)}
        for m in ("J0", "J1", "J2"):
            b = B(2 * k, 2 * k, quartets, m)
            rr[str(a)][m] = {"D": mp.nstr(b - k * Bhe[m], 6), "D_minus_AME": mp.nstr(b - k * Bhe[m] - Dame, 5), "B_err_pct": mp.nstr(100 * (b - Bam) / Bam, 5)}
    res[rule] = rr
json.dump(res, open(HERE / "joint.json", "w"), indent=1, default=_mpf_strict_json_default); print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
