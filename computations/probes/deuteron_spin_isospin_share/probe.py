"""Deuteron unlike-pair share from the spin-isospin channel split (prereg PREREGISTRATION.md, #14126).
Readings R1 (derivation), R2 (backup), R3 (fitting cell, reference). mpmath 50 dps, no float arithmetic,
no fit. AME enters only the comparison column. Committed model and witnesses untouched."""
import os, sys, json
from fractions import Fraction as Fr
HERE = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(HERE, "..", "..", "..")
COMP = os.path.join(R, "computations")
sys.path[:0] = [COMP, os.path.join(COMP, "substrate"), os.path.join(R, "tools", "qou-substrate", "python"), os.path.join(R, "tools", "pyhecke", "python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(50)
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.constants import q_at, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator
import mass_table_comprehensive as M
from coulomb_energy import coulomb_energy_mev

F = lambda x: mp.mpf(str(x))
mt = json.load(open(os.path.join(COMP, "mass-table-comprehensive.witness.json")))
wit = {(r["Z"], r["N"]): F(r["B_pred_MeV"]) for r in mt["data"]["rows"] if r.get("B_pred_MeV")}
ame = {(int(e["Z"]), int(e["N"])): F(e["binding_energy_total_keV"]) / 1000
       for e in json.load(open(os.path.join(COMP, "data", "ame2020.json")), parse_float=str)["entries"]
       if e.get("binding_energy_total_keV") is not None}
q = q_at(50); mpp = M.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
ev = TetrahedralSimplicialEvaluator(q, F(M_E_MEV), mpp, max_a=8)
w_pn = ev.b_pair_mev; r = ev.w_like_ratio; w_like = r * w_pn
V01 = w_like; V10 = (4 * w_pn - w_like) / 3          # channel_split (Lean, #13407)
half = mp.mpf(1) / 2

# P1 as an exact identity in the ring Q(w_pn, w_like): checked on rational stand-ins.
for wp, wl in [(Fr(7, 3), Fr(5, 11)), (Fr(1), Fr(0)), (Fr(0), Fr(1))]:
    v10, v01 = (4 * wp - wl) / 3, wl
    assert Fr(3, 2) * (v10 + v01) == 2 * wp + wl and 3 * (v10 + v01) == 4 * wp + 2 * wl

# Pair channel occupations of a spatially symmetric A<=4 ground state. Sum over pairs of the spin exchange:
# sum P_sigma = n_t - n_s = C(A,2)/2 + S(S+1) - 3A/4 (prereg erratum: the prereg wrote this as n_t).
def occ(A, S2):  # S2 = 2S
    pairs = Fr(A * (A - 1), 2); diff = pairs / 2 + Fr(S2 * (S2 + 2), 4) - Fr(3 * A, 4)
    n_t = (pairs + diff) / 2
    return n_t, pairs - n_t
assert [occ(2, 2), occ(3, 1), occ(4, 0)] == [(1, 0), (Fr(3, 2), Fr(3, 2)), (3, 3)]  # prereg values
nuclei = {"2H": (1, 1, 2), "3H": (1, 2, 1), "3He": (2, 1, 1), "4He": (2, 2, 0)}

rows = []
for name, (Z, N, S2) in nuclei.items():
    A = Z + N; zl = min(Z, N)
    n_pn = zl * (A - zl) if A <= 4 else None   # complete graph K_A for A <= 4 (min(Z,N) mirror labelling)
    n_like = A * (A - 1) // 2 - n_pn
    comp = ev.complex_for_a(A); assert len(comp["edge_caps"]) == A * (A - 1) // 2
    edge_unc = n_pn * w_pn + n_like * w_like
    n_t, n_s = occ(A, S2)
    chan = V10 * F(n_t) + V01 * F(n_s)
    prod_edge = half * edge_unc
    edge = {"R0_production": prod_edge, "R1_channel_weight_share_half": half * chan,
            "R2_contact_fraction_share_one": chan, "R3_share_one_unpolarised": edge_unc}
    # production B = strong contact budget (share 1/2) - corpus Coulomb; the shell term is below 1e-6 MeV
    # for A < 16 (binding_error_budget rows_cache). Cross-checked against the witness where it has a row.
    Bp = ev.strong_contact_budget_mev(Z, N) - F(coulomb_energy_mev(Z, A)); Ba = ame[(Z, N)]
    if (Z, N) in wit: assert abs(Bp - wit[(Z, N)]) < mp.mpf("1e-5"), (name, Bp, wit[(Z, N)])
    row = {"nuclide": name, "n_pn": n_pn, "n_like": n_like, "n_triplet_pairs": str(n_t), "n_singlet_pairs": str(n_s),
           "B_pred_production_MeV": Bp, "witness_row_present": (Z, N) in wit, "B_AME_MeV": Ba, "readings": {}}
    for k, e in edge.items():
        B = Bp + (e - prod_edge)
        row["readings"][k] = {"edge_part_MeV": e, "B_MeV": B, "err_pct": (B - Ba) / Ba * 100}
    rows.append(row)

out = {"prereg": "PREREGISTRATION.md", "q0": q, "b_pair_MeV": w_pn, "w_like_over_pn": r,
       "V10_over_w_pn": V10 / w_pn, "V01_over_w_pn": V01 / w_pn,
       "deuteron_effective_unlike_share": {"R1": half * V10 / w_pn, "R2": V10 / w_pn, "R3": 1},
       "P1_identity_exact": True, "rows": rows}
json.dump(out, open(os.path.join(HERE, "probe.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
s = lambda x: mp.nstr(x, 8)
print("b_pair", s(w_pn), " r", s(r), " V10/w_pn", s(V10 / w_pn), " R1 s_u", s(half * V10 / w_pn), " R2 s_u", s(V10 / w_pn))
for row in rows:
    print(f"{row['nuclide']:4s} n_t={row['n_triplet_pairs']:4s} prod B={s(row['B_pred_production_MeV'])} AME={s(row['B_AME_MeV'])}")
    for k, v in row["readings"].items():
        print(f"   {k:32s} edge={s(v['edge_part_MeV']):>12s} B={s(v['B_MeV']):>12s} err={mp.nstr(v['err_pct'], 5):>9s} %")

# Conditional comparison column (owner card 2026-12-13 "Conditional column, unpolarised"): bond share 1 on
# every A <= 4 edge, the cap3Strand occupancy min(1, 3/d) at degree <= 3
# (QOU.Nuclear.ThreeStrandPortCapDerivation.occupancy_eq_cap3Strand), on the unpolarised pair weight.
# Recomputed independently through strong_contact_budget_mev(bond_share=1) and checked against R3.
from qou_substrate.witness import q0_stamped
lfb = []
for row, (name, (Z, N, _S2)) in zip(rows, nuclei.items()):
    B = ev.strong_contact_budget_mev(Z, N, bond_share=1) - coulomb_energy_mev(Z, Z + N)
    assert abs(B - row["readings"]["R3_share_one_unpolarised"]["B_MeV"]) < mp.mpf(10) ** -40, name
    Ba = row["B_AME_MeV"]
    lfb.append({"nuclide": name, "Z": Z, "N": N, "B_pred_MeV": B, "B_AME_MeV": Ba,
                "err_pct": (B - Ba) / Ba * 100, "err_pct_production": row["readings"]["R0_production"]["err_pct"]})
mean = lambda k: mp.fsum(abs(x[k]) for x in lfb) / len(lfb)
wit = {"description": "Conditional comparison column: production binding with bond share 1 on every A<=4 edge "
                      "(cap3Strand occupancy at degree <= 3, unpolarised pair weight); scored rows and the bulk 1/2 unchanged",
       "row_id": "binding_light_full_bond_share", "prereg": "PREREGISTRATION.md",
       "conditional_on": ["conj:three-strand-port-cap", "conj:linear-spectral-measure", "conj:strong-charge-symmetric"],
       "coulomb": "coulomb_energy_mev default cell", "n": len(lfb), "rows": lfb,
       "mean_abs_pct": mean("err_pct"), "mean_abs_pct_production": mean("err_pct_production")}
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402 -- provenance stamp: the staleness gate needs scriptHash (bean qou-agvb)
json.dump(_WB.stamp_staleness_metadata(q0_stamped(wit, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), open(os.path.join(HERE, "light-full-bond-share.witness.json"), "w"),
          indent=1, default=_mpf_strict_json_default)
print("light full-bond share (cap3Strand): mean |err|", mp.nstr(wit["mean_abs_pct"], 5), "% vs production", mp.nstr(wit["mean_abs_pct_production"], 5), "%")
