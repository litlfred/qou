#!/usr/bin/env python3
"""4He binding deficit decomposition (PREREGISTRATION.md). Scope (a); nothing wired. mpmath only."""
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
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parents[3] / "tools" / "qou-substrate" / "python"))
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)

q = q_at(30); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=430)
shell = ShellTerm(nuc["m_p_pred_MeV"], q)
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
ame_d = {(int(e["Z"]), int(e["N"])): mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if e.get("binding_energy_total_keV")}
half = mp.mpf(1) / 2
ZD = q ** 3 / (q ** 2 + 1)
RHO = ev.rho_q1

def pieces(z, n):
    """Strong-part pieces at unit edge share (uncapped), plus capped-edge sum, with production cell weights."""
    a = z + n; comp = ev.complex_for_a(a)
    pp, npf = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a
    for idx in (pp[:z] if z <= len(pp) else pp + npf[: z - len(pp)]): is_p[idx] = True
    b_like = ev.b_pair_mev * ev.w_like_ratio
    edge_unc = mp.fsum(ev.b_pair_mev if is_p[u] != is_p[v] else b_like for u, v, _c in comp["edge_caps"])
    edge_cap = mp.fsum((ev.b_pair_mev if is_p[u] != is_p[v] else b_like) * c for u, v, c in comp["edge_caps"])
    face = ev.b_pair_mev * RHO * mp.fsum(c for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    face_unc = ev.b_pair_mev * RHO * mp.fsum(1 for i, j, k, c in comp["tri_caps"] if (is_p[i] + is_p[j] + is_p[k]) in (1, 2))
    tet = ev.b_pair_mev * RHO ** 2 * mp.fsum(c for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    tet_unc = ev.b_pair_mev * RHO ** 2 * mp.fsum(1 for i, j, k, m, c in comp["tet_caps"] if is_p[i] + is_p[j] + is_p[k] + is_p[m] == 2)
    hinge = ev.w_hinge * mp.fsum(c for _u, _v, t1, t2, c in comp["hinge_caps"] if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2)
    return dict(comp=comp, edge_unc=edge_unc, edge_cap=edge_cap, face=face, face_unc=face_unc, tet=tet, tet_unc=tet_unc, hinge=hinge,
                n_edge=len(comp["edge_caps"]), n_tri=len(comp["tri_caps"]), n_tet=len(comp["tet_caps"]), n_hinge=len(comp["hinge_caps"]),
                edge_caps=[mp.nstr(c, 6) for _u, _v, c in comp["edge_caps"]], tri_caps=[mp.nstr(c, 6) for *_i, c in comp["tri_caps"]],
                tet_caps=[mp.nstr(c, 6) for *_i, c in comp["tet_caps"]])

def total(z, n, s=half, wcell=1, cap_edges=False, cap_cells=True, coul=None):
    p = pieces(z, n)
    e = p["edge_cap"] if cap_edges else p["edge_unc"]
    c = (p["face"] + p["tet"]) if cap_cells else (p["face_unc"] + p["tet_unc"])
    strong = (s * e if not cap_edges else e) + wcell * c + p["hinge"]
    C = mp.mpf(coulomb_energy_mev(z, z + n)) if coul is None else coul
    pre = strong - C
    return pre + shell.delta_b(z, n, pre), pre, C

def solve(f, lo, hi):
    """f is affine in its argument at A = 4 (shell term is exactly 0 there), so the chord through two points is the root;
    the residual is asserted below instead of iterating."""
    f0, f1 = f(mp.mpf(lo)), f(mp.mpf(hi))
    x = mp.mpf(lo) - f0 * (mp.mpf(hi) - mp.mpf(lo)) / (f1 - f0)
    assert abs(f(x)) < mp.mpf(10) ** (-(mp.mp.dps - 10)), "not affine"
    return x

out = {}
nuclei = {_lab: _nuclide(_lab).zn for _lab in ("2H", "3H", "3He", "4He")}
dec = {}
for name, (z, n) in nuclei.items():
    p = pieces(z, n); B0, pre, C = total(z, n)
    dec[name] = {"AME": mp.nstr(ame_d[(z, n)], 8), "prod": mp.nstr(B0, 8), "err_pct": mp.nstr(100 * (B0 - ame_d[(z, n)]) / ame_d[(z, n)], 5),
        "edge_unc_full": mp.nstr(p["edge_unc"], 7), "edge_half": mp.nstr(half * p["edge_unc"], 7), "edge_capped_sum": mp.nstr(p["edge_cap"], 7),
        "face": mp.nstr(p["face"], 7), "face_uncapped": mp.nstr(p["face_unc"], 7), "tet": mp.nstr(p["tet"], 7), "tet_uncapped": mp.nstr(p["tet_unc"], 7),
        "hinge": mp.nstr(p["hinge"], 7), "coulomb_corpus": mp.nstr(C, 7), "shell_plus_other": mp.nstr(B0 - pre, 7),
        "counts": {k: p[k] for k in ("n_edge", "n_tri", "n_tet", "n_hinge")}, "caps": {k: p[k] for k in ("edge_caps", "tri_caps", "tet_caps")}}
out["decomposition"] = dec
z, n = 2, 2; Bame = ame_d[(2, 2)]; B0 = total(2, 2)[0]; deficit = Bame - B0
out["deficit_MeV"] = mp.nstr(deficit, 7)
# T1: edge share
t1 = {"s_star": mp.nstr(solve(lambda s: total(2, 2, s=s)[0] - Bame, 0.3, 1.5), 8)}
for nm, s in (("half", half), ("zD", ZD), ("one", mp.mpf(1)), ("cap_min1_3_over_deg", None), ("min1_2_over_t", mp.mpf(1))):
    if nm == "cap_min1_3_over_deg":
        B = total(2, 2, cap_edges=True)[0]
    elif nm == "min1_2_over_t":
        # each K4 edge lies in 1 tetrahedron and 2 faces within the complex: t = 2 triangles through the edge
        B = total(2, 2, s=mp.mpf(1))[0]
    else:
        B = total(2, 2, s=s)[0]
    t1[nm] = {"B": mp.nstr(B, 7), "err_MeV": mp.nstr(B - Bame, 5), "err_pct": mp.nstr(100 * (B - Bame) / Bame, 5), "within_1MeV": bool(abs(B - Bame) <= 1)}
out["T1_edge_share"] = t1
# T2: cell multiplier
w_star = solve(lambda w: total(2, 2, wcell=w)[0] - Bame, 0.5, 5)
t2 = {"w_star": mp.nstr(w_star, 8), "vs_1": mp.nstr(w_star - 1, 5), "vs_rho_q1": mp.nstr(w_star / RHO, 6), "vs_zD": mp.nstr(w_star / ZD, 6), "rho_q1": mp.nstr(RHO, 8)}
out["T2_cell_weight"] = t2
# T3: cap
t3 = {}
# NOTE: at A = 4 every edge/face/tet cap (min(1, 3/deg)) is exactly 1, so the cap is inert for 4He; "edges_capped" is the rule
# that keeps the full edge weight (no 1/2 share), i.e. s = 1, which is also min(1, 2/t) with t = 2 triangles per K4 edge.
for nm, kw in (("edges_capped_equals_share_1", dict(cap_edges=True)), ("cells_uncapped", dict(cap_cells=False))):
    B = total(2, 2, **kw)[0]; t3[nm] = {"B": mp.nstr(B, 7), "recovers_frac_of_deficit": mp.nstr((B - B0) / deficit, 5)}
for nm, nuc_ in (("2H", (1, 1)), ("3H", (1, 2))):
    zz, nn = nuc_; b_ = total(zz, nn, cap_cells=False)[0]; t3[f"{nm}_shift_pct_cells_uncapped"] = mp.nstr(100 * (b_ - total(zz, nn)[0]) / ame_d[nuc_], 5)
out["T3_cap"] = t3
# T4: residual singlet term after each of T1/T2 candidates, in b_pair units
bp = ev.b_pair_mev
t4 = {"b_pair_MeV": mp.nstr(bp, 7), "deficit_in_b_pair": mp.nstr(deficit / bp, 6)}
for nm, B in (("after_zD_share", total(2, 2, s=ZD)[0]), ("after_no_cap_cells", total(2, 2, cap_cells=False)[0]),
              ("after_zD_and_no_cap_cells", total(2, 2, s=ZD, cap_cells=False)[0])):
    t4[nm] = {"residual_MeV": mp.nstr(Bame - B, 6), "in_b_pair": mp.nstr((Bame - B) / bp, 6)}
out["T4_singlet_residual"] = t4
# T5: Coulomb
C0 = dec["4He"]["coulomb_corpus"]
Bz = total(2, 2, coul=mp.mpf(0))[0]
out["T5_coulomb"] = {"corpus_MeV": C0, "B_without_coulomb": mp.nstr(Bz, 7), "recovers_frac_of_deficit": mp.nstr((Bz - B0) / deficit, 5)}
# cross-checks: 3H, 3He and 8Be - 2*4He under the non-excluded variants
def D(kw):
    f = lambda z, n: total(z, n, **kw)[0]
    return f(4, 4) - 2 * f(2, 2)
cross = {}
for nm, kw in (("production", {}), ("s_zD", dict(s=ZD)), ("cells_uncapped", dict(cap_cells=False)), ("s_zD_cells_uncapped", dict(s=ZD, cap_cells=False))):
    cross[nm] = {"D_8Be_2x4He": mp.nstr(D(kw), 6), "AME_D": mp.nstr(ame_d[(4, 4)] - 2 * Bame, 5)}
    for h in ("3H", "3He"):
        zz, nn = nuclei[h]; b_ = total(zz, nn, **kw)[0]
        cross[nm][h + "_err_pct"] = mp.nstr(100 * (b_ - ame_d[(zz, nn)]) / ame_d[(zz, nn)], 5)
    cross[nm]["4He_err_pct"] = mp.nstr(100 * (total(2, 2, **kw)[0] - Bame) / Bame, 5)
# trade: s = 1 for 4He only (min(1,2/t) is 1 on K4 edges) with 8Be left on production
B8 = total(4, 4)[0]; B4s1 = total(2, 2, s=mp.mpf(1))[0]
cross["4He_only_share_1"] = {"D_8Be_2x4He": mp.nstr(B8 - 2 * B4s1, 6), "AME_D": mp.nstr(ame_d[(4, 4)] - 2 * Bame, 5)}
out["cross_checks"] = cross
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
wb = WitnessBuilder("he4-deficit", engine="mpmath", output_dir=HERE)
wb.add_assertion("zD", computed=mp.nstr(ZD, 4), expected="0.6127", source="z_D = q^3/(q^2+1) at proton pin")
print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
               "description": "PROBE scope (a): 4He binding deficit decomposition, diagnostic inversions only; corpus coulomb_energy_mev; nothing wired.", "results": out}))
