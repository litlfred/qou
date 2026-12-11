#!/usr/bin/env python3
"""4He round 2 (PREREGISTRATION_R2.md): singlet residual and joint alpha-multiple score. Scope (a); nothing wired. mpmath only."""
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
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
from coulomb_energy import coulomb_energy_mev
from nuclear_shell_term import ShellTerm
from qou_substrate.witness import WitnessBuilder

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
half = mp.mpf(1) / 2
BP = ev.b_pair_mev; RHO = ev.rho_q1; WL = ev.w_like_ratio; BL = BP * WL

def max_packings(tets, limit=2000):
    best = [0, []]; n = len(tets)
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

def B(z, n, quartets=(), rule="J0"):
    """rule J0: production; J1: edges inside the given tetrahedra (node 4-sets) at share 1; J2: J1 + all six at b_pair (U_a);
    U_b: those edges at the mean of the six labelled weights (null control)."""
    a = z + n; comp = ev.complex_for_a(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    inq = {}
    for qi, t in enumerate(quartets):
        for x in t:
            inq[x] = qi
    def w(u, v): return BP if is_p[u] != is_p[v] else BL
    e = mp.mpf(0)
    qsets = [set(t) for t in quartets]
    for u, v, _c in comp["edge_caps"]:
        inside = u in inq and v in inq and inq[u] == inq[v]
        if rule == "J0" or not inside: e += half * w(u, v)
        elif rule == "J1": e += w(u, v)
        elif rule == "J2": e += BP
        elif rule == "U_b": e += half * mp.mpf(0)  # placeholder, handled below
    if rule == "U_b":
        e = mp.mpf(0)
        for t in quartets:
            ws = [w(u, v) for i_, u in enumerate(t) for v in t[i_ + 1:]]
            m_ = mp.fsum(ws) / len(ws)
            e += half * m_ * len(ws)
        # edges outside quartets keep production
        for u, v, _c in comp["edge_caps"]:
            if not (u in inq and v in inq and inq[u] == inq[v]): e += half * w(u, v)
    face = BP * RHO * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    tet = BP * RHO ** 2 * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    hinge = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    pre = e + face + tet + hinge - mp.mpf(coulomb_energy_mev(z, a))
    return pre + shell.delta_b(z, n, pre)

out = {}
Bame4 = ame_d[(2, 2)]
comp4 = ev.complex_for_a(4); q4 = (tuple(comp4["tet_caps"][0][:4]),)
r1 = {}
for nm, rule in (("J0_production", "J0"), ("J1_share1", "J1"), ("U_a_singlet_bpair", "J2"), ("U_b_null_mean", "U_b")):
    # U_b uses share-1 edges inside the quartet? No: preregistered as production-share control, so compare against J0 total
    b = B(2, 2, q4, rule)
    r1[nm] = {"B": mp.nstr(b, 8), "err_MeV": mp.nstr(b - Bame4, 6), "err_pct": mp.nstr(100 * (b - Bame4) / Bame4, 5)}
# U_b at share 1 with mean weight: equals J1 total exactly (null)
bJ1, bUb1 = B(2, 2, q4, "J1"), None
mean6 = mp.fsum(((BP if i_ != 0 and i_ != 3 else BL) for i_ in range(0))) if False else None
r1["U_b_null_equals_production_total"] = mp.nstr(B(2, 2, q4, "U_b") - B(2, 2, q4, "J0"), 6)
rem = Bame4 - B(2, 2, q4, "J2")
r1["residual_after_U_a_MeV"] = mp.nstr(rem, 7)
r1["units"] = {"b_pair": mp.nstr(rem / BP, 6), "b_pair_rho": mp.nstr(rem / (BP * RHO), 6), "b_pair_rho2": mp.nstr(rem / (BP * RHO ** 2), 6),
               "b_pair_(1-w_like)": mp.nstr(rem / (BP * (1 - WL)), 6)}
r1["w_like_ratio"] = mp.nstr(WL, 8); r1["b_pair_MeV"] = mp.nstr(BP, 8)
r1["predicted_U_a_gain_MeV"] = mp.nstr(2 * BP * (1 - WL), 6)
r1["U_a_gain_MeV"] = mp.nstr(B(2, 2, q4, "J2") - B(2, 2, q4, "J1"), 6)
r1["bar_within_1MeV"] = bool(abs(rem) <= 1); r1["bar_within_0p3MeV"] = bool(abs(rem) <= mp.mpf("0.3"))
out["residual"] = r1

joint = {}
Bhe = {"J0": B(2, 2, q4, "J0"), "J1": B(2, 2, q4, "J1"), "J2": B(2, 2, q4, "J2")}
for k in (2, 3, 4, 5):
    a = 4 * k; comp = ev.complex_for_a(a)
    tets = [tuple(t[:4]) for t in comp["tet_caps"]]
    nq, sets = max_packings(tets) if a <= 24 else (None, None)
    if sets is None:
        raise SystemExit("A > 24 not enumerated")
    Dame = ame_d[(2 * k, 2 * k)] - k * Bame4
    rows = {}
    for rule in ("J0", "J1", "J2"):
        vals = []
        for st in sets:
            quartets = tuple(tets[i] for i in st)
            b = B(2 * k, 2 * k, quartets, rule)
            vals.append((b, b - k * Bhe[rule]))
        bs = [v[0] for v in vals]; ds = [v[1] for v in vals]
        rows[rule] = {"B_range": [mp.nstr(min(bs), 7), mp.nstr(max(bs), 7)], "D_range": [mp.nstr(min(ds), 6), mp.nstr(max(ds), 6)],
                      "err_pct_range": [mp.nstr(100 * (min(bs) - ame_d[(2*k, 2*k)]) / ame_d[(2*k, 2*k)], 5), mp.nstr(100 * (max(bs) - ame_d[(2*k, 2*k)]) / ame_d[(2*k, 2*k)], 5)]}
    joint[str(a)] = {"n": k, "max_disjoint_tets": nq, "n_maximal_sets": len(sets), "AME_B": mp.nstr(ame_d[(2*k, 2*k)], 7), "AME_D": mp.nstr(Dame, 5), "rules": rows}
out["joint"] = joint
# bars
def ok(a, rule):
    r = joint[a]["rules"][rule]; Dame = mp.mpf(joint[a]["AME_D"]); tol = max(mp.mpf(3), abs(Dame) * mp.mpf("0.25"))
    return all(abs(mp.mpf(x) - Dame) <= tol for x in r["D_range"])
out["joint_bar"] = {rule: {a: bool(ok(a, rule)) for a in joint} for rule in ("J0", "J1", "J2")}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
wb = WitnessBuilder("he4-round2", engine="mpmath", output_dir=HERE)
wb.add_assertion("b_pair", computed=mp.nstr(BP, 4), expected="2.278", source="b_pair at proton pin")
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): 4He singlet residual and joint alpha-multiple score; nothing wired.", "results": out}))
