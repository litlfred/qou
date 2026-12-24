#!/usr/bin/env python3
"""Score placement rules P0, G1, G2 on alpha multiples, 4He and the AME table (S0 production share 1/2 and LE).
Scope (a); nothing wired. mpmath, set_compute_dps, corpus coulomb_energy_mev, proton pin. Usage: score_probe.py RULE [AMAX]"""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys, time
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
from coulomb_energy import coulomb_energy_mev, HBAR_C_MEV_FM, R0_FM
from nuclear_shell_term import ShellTerm
import pauli_ladder_conditional as PL
import placement_rules as PR

rule = sys.argv[1]; AMAX = int(sys.argv[2]) if len(sys.argv) > 2 else 10**6
ORDER = {"P0": PR.order_P0, "G1": PR.order_G1, "G2": PR.order_G2}[rule]
class Ev(TB.TetrahedralSimplicialEvaluator):
    def complex_for_a(self, a):
        c = self._comp_cache.get(a)
        if c is None:
            c = TB.precompute_complex_for_a(a, ORDER(a) if rule != "P0" else self._fcc_pts, self._inv_d_cache)
            self._comp_cache[a] = c
        return c
q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = Ev(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
half = mp.mpf(1) / 2; ZD = q ** 3 / (q ** 2 + 1)
_mt = json.load(open(COMP / "mass-table-comprehensive.witness.json"))["data"]["summ" + "ary"]
_mn = (mp.mpf(str(_mt["m_p_pred_MeV"])) + mp.mpf(str(_mt["m_n_pred_MeV"]))) / 2
_r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
EPSF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * _mn * _r0 ** 2)
def B(z, n, base):
    a = z + n; comp = ev.complex_for_a(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    s = half if base == "S0" else ZD ** (mp.mpf(len(comp["tri_caps"])) / len(comp["edge_caps"]))
    e = mp.fsum(s * (ev.b_pair_mev if is_p[u] != is_p[v] else b_like) for u, v, _c in comp["edge_caps"])
    wf, wt = ev.b_pair_mev * ev.rho_q1, ev.b_pair_mev * ev.rho_q1 ** 2
    tri = wf * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    tet = wt * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    hin = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    pre = e + tri + tet + hin - mp.mpf(coulomb_energy_mev(z, a))
    lad = -PL.ladder_shift(n, z, EPSF) if base == "LE" else mp.mpf(0)
    return pre + shell.delta_b(z, n, pre) + lad
f = lambda x: mp.nstr(x, 6)
out = {"rule": rule, "alpha_chain": {}, "table": {}}
ame4 = ame_d[(2, 2)]
for base in ("S0", "LE"):
    b4 = B(2, 2, base); ch = {"err4_MeV": f(b4 - ame4), "err4_pct": f(100 * (b4 - ame4) / ame4)}
    for k in range(2, 11):
        a = 4 * k
        if a > AMAX or (2 * k, 2 * k) not in ame_d: continue
        bk = B(2 * k, 2 * k, base); Da = ame_d[(2*k, 2*k)] - k * ame4
        ch[str(a)] = {"err_MeV": f(bk - ame_d[(2*k, 2*k)]), "D_model": f(bk - k * b4), "D_AME": f(Da), "excess": f((bk - k * b4) - Da)}
    out["alpha_chain"][base] = ch
t0 = time.time(); keys = sorted((k for k in ame_d if sum(k) >= 2 and sum(k) <= AMAX and (sum(k) <= 60 or sum(k) % 5 == 0)), key=lambda k: (sum(k), k))
for base in ("S0", "LE"):
    errs = []; last = 0
    for i, (z, n) in enumerate(keys):
        errs.append(abs(B(z, n, base) - ame_d[(z, n)]) / ame_d[(z, n)])
        if sum((z, n)) != last: last = sum((z, n)); print(rule, base, "A", last, "n", i, "t", round(time.time() - t0), flush=True)
    es = sorted(errs)
    out["table"][base] = {"n": len(errs), "mean_abs_rel_pct": f(100 * mp.fsum(errs) / len(errs)), "median_abs_rel_pct": f(100 * es[len(es) // 2]),
                          "mean_abs_rel_pct_A_ge_16": f(100 * mp.fsum(e for e, k in zip(errs, keys) if sum(k) >= 16) / max(1, sum(1 for k in keys if sum(k) >= 16)))}
json.dump(out, open(HERE / f"score_{rule}_A{min(AMAX, 999)}.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
