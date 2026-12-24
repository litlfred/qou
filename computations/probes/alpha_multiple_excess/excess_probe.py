#!/usr/bin/env python3
"""Per-term decomposition of D(n alpha) = B(n alpha) - n B(4He), PREREGISTRATION.md. Scope (a); nothing wired."""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from collections import defaultdict
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from coulomb_energy import coulomb_energy_mev, HBAR_C_MEV_FM, R0_FM
from nuclear_shell_term import ShellTerm
import pauli_ladder_conditional as PL
from qou_substrate.witness import WitnessBuilder

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
half = mp.mpf(1) / 2; ZD = q ** 3 / (q ** 2 + 1)
_mt = json.load(open(COMP / "mass-table-comprehensive.witness.json"))["data"]["summ" + "ary"]
_mn = (mp.mpf(str(_mt["m_p_pred_MeV"])) + mp.mpf(str(_mt["m_n_pred_MeV"]))) / 2
_r0 = (mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * (mp.mpf(3) / 2) * R0_FM
EPSF = (9 * mp.pi / 8) ** (mp.mpf(2) / 3) * HBAR_C_MEV_FM ** 2 / (2 * _mn * _r0 ** 2)
cache = {}
def prep(a):
    if a not in cache: cache[a] = ev.complex_for_a(a)
    return cache[a]
def terms(z, n, base):
    """returns dict of energy pieces (MeV, binding positive): edge, tri, tet, hinge, coul(neg), shell, ladder(neg)"""
    a = z + n; comp = prep(a)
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
    coul = -mp.mpf(coulomb_energy_mev(z, a))
    pre = e + tri + tet + hin + coul
    sh = shell.delta_b(z, n, pre)
    lad = -PL.ladder_shift(n, z, EPSF) if base == "LE" else mp.mpf(0)
    return {"edge": e, "tri": tri, "tet": tet, "hinge": hin, "coulomb": coul, "shell": sh, "ladder": lad}
def B(t): return mp.fsum(t.values())
KEYS = ["edge", "tri", "tet", "hinge", "coulomb", "shell", "ladder"]
out = {"AME": {}, "base": {}}
f = lambda x: mp.nstr(x, 5)
for k in (2, 3, 4, 5): out["AME"][str(4 * k)] = f(ame_d[(2 * k, 2 * k)] - k * ame_d[(2, 2)])
ame4 = ame_d[(2, 2)]
_identity_checks = []  # excess = err_n_alpha - n_err4 per nucleus (qou-srvu)
for base in ("S0", "LE"):
    t4 = terms(2, 2, base); b4 = B(t4); r = {"B4": f(b4), "err4_MeV": f(b4 - ame4), "err4_pct": f(100 * (b4 - ame4) / ame4), "A": {}}
    for k in (2, 3, 4, 5):
        a = 4 * k; tk = terms(2 * k, 2 * k, base); bk = B(tk)
        Dm = bk - k * b4; Da = ame_d[(2 * k, 2 * k)] - k * ame4; exc = Dm - Da
        errk = bk - ame_d[(2 * k, 2 * k)]; carrier = k * (b4 - ame4)
        Dt = {key: tk[key] - k * t4[key] for key in KEYS}
        cells = Dt["tri"] + Dt["tet"] + Dt["hinge"]
        # Coulomb multiplier needed to remove whole excess through D_C alone
        mult = 1 - exc / Dt["coulomb"] if Dt["coulomb"] != 0 else None
        r["A"][str(a)] = {"D_model": f(Dm), "D_AME": f(Da), "excess": f(exc), "err_n_alpha": f(errk), "err_n_alpha_pct": f(100 * errk / ame_d[(2*k,2*k)]),
            "n_err4": f(carrier), "carrier_frac": f(-carrier / exc if exc != 0 else mp.mpf(0)) , "D_terms": {key: f(Dt[key]) for key in KEYS}, "D_cells": f(cells),
            "D_edge_minus_cells": f(Dt["edge"] - cells), "coulomb_multiplier_needed": f(mult), "D_noshell": f(Dm - Dt["shell"]),
            "shell_shift_on_D": f(Dt["shell"])}
        # identity check
        assert abs(exc - (errk - carrier)) < mp.mpf(10) ** -20
        _identity_checks.append((f"{base}:A={a}", bool(abs(exc - (errk - carrier)) < mp.mpf(10) ** -20)))
    out["base"][base] = r
# structure counts (model complexes)
cnt = {}
for a in (4, 8, 12, 16, 20):
    comp = prep(a); tets = [tuple(t[:4]) for t in comp["tet_caps"]]
    nt = defaultdict(int)
    for t in tets:
        for i in range(4):
            for j in range(i + 1, 4): nt[(min(t[i], t[j]), max(t[i], t[j]))] += 1
    used = set(); chosen = 0
    n = len(tets)
    best = [0]
    def rec(i, used, c):
        if c + (n - i) <= best[0]: return
        if i == n: best[0] = max(best[0], c); return
        if used.isdisjoint(tets[i]): rec(i + 1, used | set(tets[i]), c + 1)
        rec(i + 1, used, c)
    rec(0, frozenset(), 0)
    cnt[str(a)] = {"edges": len(comp["edge_caps"]), "tris": len(comp["tri_caps"]), "tets": len(tets), "hinges": len(comp["hinge_caps"]),
                   "bridge_edges": sum(1 for u, v, _c in comp["edge_caps"] if nt[(min(u, v), max(u, v))] == 0),
                   "max_disjoint_tets": best[0], "needed_for_alpha_packing": a // 4,
                   "tri_sum_caps": f(mp.fsum(c for *_i, c in comp["tri_caps"])), "tet_sum_caps": f(mp.fsum(c for *_i, c in comp["tet_caps"]))}
out["counts"] = cnt
# Hafstad-Teller diagnostic from AME only
ht = {"8": 1, "12": 3, "16": 6, "20": 8}
out["HT_AME_per_contact"] = {a: f((ame_d[(int(a) // 2, int(a) // 2)] - (int(a) // 4) * ame4) / c) for a, c in ht.items()}
# Coulomb on the 4-alpha placements: corpus value vs scaled
out["coulomb_corpus"] = {a: f(mp.mpf(coulomb_energy_mev(int(a) // 2, int(a)))) for a in ("4", "8", "12", "16", "20")}

# Addendum diagnostics (see PREREGISTRATION.md addendum): shell scope edge and 4He-alone share.
import nuclear_shell_term as NST
NST.A_MIN = 2   # probe-only: lift the scope edge to see what the same term gives below A = 16
ext = {}
for base in ("S0", "LE"):
    tt = {a: terms(a // 2, a // 2, base) for a in (4, 8, 12, 16, 20)}
    pre = {a: mp.fsum(v for kk, v in tt[a].items() if kk not in ("shell", "ladder")) for a in tt}
    sh = {a: tt[a]["shell"] for a in tt}   # computed with A_MIN lifted
    Bx = {a: mp.fsum(tt[a].values()) for a in tt}
    ext[base] = {"shell_by_A": {str(a): f(sh[a]) for a in sh},
                 "D_with_shell_extended": {str(a): f(Bx[a] - (a // 4) * Bx[4]) for a in (8, 12, 16, 20)},
                 "D_AME": out["AME"]}
NST.A_MIN = 16
out["addendum_shell_extended"] = ext
# share on the 4 K4 edges alone that makes 4He exact (diagnostic only; a one-nucleus fit, not a rule)
c4 = prep(4); is_p4 = [False] * 4
for idx in (c4["p_pref"][:2]): is_p4[idx] = True
bl = ev.b_pair_mev * ev.w_like_ratio
e1 = mp.fsum((ev.b_pair_mev if is_p4[u] != is_p4[v] else bl) for u, v, _c in c4["edge_caps"])
t4LE = terms(2, 2, "LE")
need = (ame4 - (t4LE["tri"] + t4LE["tet"] + t4LE["hinge"] + t4LE["coulomb"] + t4LE["shell"])) / e1
out["addendum_4He_share_needed"] = {"s_needed": f(need), "LE_share_used": f(ZD ** (mp.mpf(4) / 6)), "half": "0.5", "z_D": f(ZD)}
Dp = {}
for base in ("S0", "LE"):
    Dp[base] = {str(4 * k): f(B(terms(2 * k, 2 * k, base)) - k * ame4) for k in (2, 3, 4, 5)}
out["addendum_D_with_AME_4He_in_subtraction"] = Dp
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
wb = WitnessBuilder("alpha-multiple-excess", engine="mpmath", output_dir=HERE)
for _lbl, _ok in _identity_checks:
    wb.add_assertion(f"excess_identity:{_lbl}", _ok, True)
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
    "description": "PROBE scope (a): per-term decomposition of D(n alpha); corpus coulomb_energy_mev; nothing wired.", "results": out}))
