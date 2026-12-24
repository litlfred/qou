#!/usr/bin/env python3
"""Conditional rows: production binding plus the Pauli-ladder occupation energy.

Owner, 2026-12-04 (thread "Wire proven and conditional results into compute"), verbatim:
"wire up whats proven/derived/choice free.  wire up CONDOITIONAL too if improves (or w/in same
scale)" and "condtional needs conjecture in a paper and llinked in things like accuracy
dashboard... conditonallity should be clear".

What is wired. The production network has bonds (a potential energy) and no kinetic energy.
Pauli filling of each species on a ladder of spin-paired levels with spacing d costs, exactly,

    E(n) = d m (m - 1)   (n = 2m),        E(n) = d m^2   (n = 2m + 1)

(QOU/Nuclear/PauliLadderSymmetry.lean, sorry-free over any commutative ring). The conditional
binding subtracts this energy measured from the symmetric even-even reference at N = Z = A/2:

    B_cond(A, Z) = B_pred(A, Z) - [E(N) + E(Z) - 2 E_even(A/4)],   E_even(m) = d m (m - 1),

which is d (N - Z)^2 / 8 on even-even nuclei (sym_energy_even) plus the mean-field odd-even step.
The reference is A-only, so it cancels in every isobaric difference (Q_beta).

Hypothesis (conj:pauli-ladder-fermi-spacing, Lean class
QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing, no instance): the spacing is the
Fermi-gas spacing d = 8 eps_F / (3A) at the FCC bond-network density rho = 3/(4 pi r0_FCC^3)
(owner tap 2026-12-04; was lambda_pi), eps_F = (9 pi / 8)^(2/3) (hbar c)^2 / (2 m_N r0_FCC^2). Both pieces are Readings: the radius
law R = lambda_pi A^(1/3) is the corpus's underived step shared with the corpus Coulomb
(coulomb_energy.R0_FM), and the Fermi gas is a continuum reading of the level density. No
parameter is fitted; nothing was scanned. Audit: docs/audits/2026-12-04-pauli-ladder-asymmetry-and-odd-even.md.

Also wired here (owner tap 2026-12-04, "production binding model, both labelled", bean qou-isow):
the composite Q_beta- row on the production binding B_pred, beside the old ruled-law row.

Frame for Q_beta (as composite_beta_error_split): Q(A, Z) = Q_n(model) + B(A, Z+1) - B(A, Z);
AME2020 enters only as the comparison boundary.

Usage: python3 computations/pauli_ladder_conditional.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

from fractions import Fraction

from flint import arb

HERE = Path(__file__).resolve().parent
REPO = HERE.parent
sys.path.insert(0, str(HERE))

import _path_bridge  # noqa: E402, F401
from witness_base import WitnessBuilder  # noqa: E402
from coulomb_energy import HBAR_C_MEV_FM, R0_FM  # noqa: E402  (radius law shared with the corpus Coulomb)
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
import certified_cut as cc  # noqa: E402

# Certified cuts, no global precision (bean qou-sdx10; design and preregistration in
# docs/audits/2026-12-07-sdx10-interval-cut-design.md): witness and AME inputs and the corpus
# constants are exact rationals, the transcendental steps (pi, sqrt2, cube roots, ln mu_plus)
# are Arb balls, every comparison and every printed digit is certified. Was: a global 50-digit working precision.
HUNDRED = 100

MASS_TABLE = REPO / "computations/mass-table-comprehensive.witness.json"
T3D = REPO / "computations/probes/tetrahedral-3d-electrical-stokes-binding-table-probe.witness.json"
AME = REPO / "computations/data/ame2020.json"

BANDS = [("A_2_to_16", 2, 16), ("A_17_to_56", 17, 56), ("A_57_to_150", 57, 150), ("A_151_plus", 151, 10_000)]


def ladder(n: int, d):
    m = n // 2
    return d * m * (m - 1) if n % 2 == 0 else d * m * m


def ladder_shift(n_n: int, z: int, eps_f):
    """E(N) + E(Z) - 2 E_even(A/4) with d = 8 eps_F / (3A): an exact rational times eps_F."""
    a = n_n + z
    d = Fraction(8, 3 * a)
    m_ref = Fraction(a, 4)
    c = ladder(n_n, d) + ladder(z, d) - 2 * d * m_ref * (m_ref - 1)
    # SU(4) label (owner cards 2026-12-07 06:45Z and 08:34Z; docs/audits/2026-12-07-odd-odd-nz-sign.md,
    # -odd-odd-nz-wire-score.md): the asymmetry argument is 2P, P the first Wigner label of the ground
    # supermultiplet. P = |N - Z|/2 except odd-odd N = Z, where the ground state is in (1,0,0) and P = 1,
    # so those rows pay d (2P)^2 / 8 = d/2. Applied for A >= 4, the ladder row's domain (PR 12678).
    if a >= 4 and n_n == z and z % 2:
        c += d / 2
    return eps_f * cc.ball(c)


def pair_count(n_n: int, z: int) -> int:
    """Completed like pairs, floor(N/2) + floor(Z/2) (QOU/Nuclear/T1InterfacePairing.lean)."""
    return n_n // 2 + z // 2


def t1_pair_bonus() -> dict:
    """P = -U1 ln mu_plus at the proton-pinned q0 (conj:t1-interface-pairing, a Reading).

    mu_plus = (z + 1/q)/(q + 1/q), z = q^3/(q^2 + 1): the isospin-triplet interface scalar of
    prop:isospin-singlet-binds-more. U1 = m_e/f, f = q^2 (q^2 - 1)/(q^4 + 1): the ruled unit of
    conj:decay-energy-scale (owner, 2026-12-04). Neither is chosen here.
    """
    q = cc.fr(q_at(50))  # the pinned q0, read as the rational it is
    z = q ** 3 / (q ** 2 + 1)
    mu_plus = (z + 1 / q) / (q + 1 / q)  # exact, in Q
    f = q ** 2 * (q ** 2 - 1) / (q ** 4 + 1)
    u1 = cc.fr(M_E_MEV) / f
    return {"q0": q, "mu_plus": mu_plus, "U1_MeV": u1, "P_MeV": -cc.ball(u1) * cc.ball(mu_plus).log()}


median = cc.median
mean = cc.mean


def s(x, n: int = 12) -> str:
    return cc.nstr(x, n)


def main() -> int:
    mt = json.loads(MASS_TABLE.read_text())["data"]
    summ = mt["summary"]
    m_n_model = (cc.fr(summ["m_p_pred_MeV"]) + cc.fr(summ["m_n_pred_MeV"])) / 2
    # Owner tap 2026-12-04 16:43Z ("FCC packing of the network"): the Fermi density is the density
    # of the FCC bond network the ladder corrects, one Wigner-Seitz cell l^3/sqrt2 per nucleon with
    # l = (3/2) lambda_pi, i.e. a sphere of radius r0_FCC = (3/(4 pi sqrt2))^(1/3) (3/2) lambda_pi.
    pi, sqrt2 = arb.pi(), arb(2).sqrt()
    r0_fermi = (3 / (4 * pi * sqrt2)).root(3) * cc.ball(Fraction(3, 2) * cc.fr(R0_FM))
    eps_f = ((9 * pi / 8).root(3) ** 2 * cc.ball(cc.fr(HBAR_C_MEV_FM) ** 2)
             / (2 * cc.ball(m_n_model) * r0_fermi ** 2))
    a_kin = eps_f / 3

    b_pred: dict[tuple[int, int], Fraction] = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is not None:
            b_pred[(int(r["A"]), int(r["Z"]))] = cc.fr(r["B_pred_MeV"])
    ame = json.loads(AME.read_text(), parse_float=str)["entries"]

    # ── binding: the production comparison set (measured AME2020, A >= 2; mass_table_comprehensive) ──
    b_ame: dict[tuple[int, int], Fraction] = {}
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a < 2 or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
            continue
        if (a, z) in b_pred:
            b_ame[(a, z)] = cc.fr(str(e["binding_energy_total_keV"])) / 1000
    keys = sorted(b_ame)
    rel_prod, rel_cond, sgn_cond = [], [], {b[0]: [] for b in BANDS}
    bound_cond = 0
    for a, z in keys:
        bp = b_pred[(a, z)]
        bc = cc.ball(bp) - ladder_shift(a - z, z, eps_f)
        be = b_ame[(a, z)]
        rel_prod.append(abs(bp - be) / be)
        rel_cond.append(abs(bc - cc.ball(be)) / cc.ball(be))
        bound_cond += int(cc.positive(bc))
        for name, lo, hi in BANDS:
            if lo <= a <= hi:
                sgn_cond[name].append((bc - cc.ball(be)) / cc.ball(be))
    binding = {
        "count": len(keys),
        "production_mean_abs_pct": s(mean(rel_prod) * HUNDRED, 8),
        "production_median_abs_pct": s(median(rel_prod) * HUNDRED, 8),
        "conditional_mean_abs_pct": s(mean(rel_cond) * HUNDRED, 8),
        "conditional_median_abs_pct": s(median(rel_cond) * HUNDRED, 8),
        "conditional_within_10pct": sum(1 for x in rel_cond if cc.le(x, Fraction(1, 10))),
        "conditional_bound": bound_cond,
        "conditional_signed_mean_pct_by_band": {k: s(mean(v) * HUNDRED, 6) for k, v in sgn_cond.items() if v},
    }

    # ── composite Q_beta-: 1009 measured transitions ──
    t3d = json.loads(T3D.read_text())["data"]["downstream_composite_qbeta_1009"]
    q_n = cc.fr(t3d["qbeta_free_neutron_qou_MeV"])
    meas: dict[tuple[int, int], Fraction] = {}
    has_b: set[tuple[int, int]] = set()
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if e.get("binding_energy_total_keV") is not None:
            has_b.add((a, z))
        if a < 2 or e.get("beta_decay_energy_estimated") or e.get("beta_decay_energy_keV") is None:
            continue
        q = cc.fr(str(e["beta_decay_energy_keV"])) / 1000
        if q > Fraction(1, 100):
            meas[(a, z)] = q
    trans = sorted((a, z) for (a, z) in b_pred if (a, z + 1) in b_pred and (a, z) in meas
                   and (a, z) in has_b and (a, z + 1) in has_b)
    pair = t1_pair_bonus()
    p_pair = pair["P_MeV"]
    qrows = {"production": [], "conditional": [], "conditional_pair": []}
    exo = {"production": 0, "conditional": 0, "conditional_pair": 0}
    for a, z in trans:
        qe = meas[(a, z)]
        qp = q_n + b_pred[(a, z + 1)] - b_pred[(a, z)]
        qc = cc.ball(qp) - ladder_shift(a - z - 1, z + 1, eps_f) + ladder_shift(a - z, z, eps_f)
        # T = 1 pairing: the A-only part cancels (correction_isobar); +P odd-odd, -P even-even, 0 odd-A.
        qcp = qc + p_pair * (pair_count(a - z - 1, z + 1) - pair_count(a - z, z))
        for k, qv in (("production", qp), ("conditional", qc), ("conditional_pair", qcp)):
            qrows[k].append((a, abs(cc.ball(qv) - cc.ball(qe)) / cc.ball(qe)))
            exo[k] += int(cc.positive(qv))
    qbeta = {"count": len(trans)}
    for k, v in qrows.items():
        errs = [e for _, e in v]
        qbeta[f"{k}_mean_abs_pct"] = s(mean(errs) * HUNDRED, 8)
        qbeta[f"{k}_median_abs_pct"] = s(median(errs) * HUNDRED, 8)
        qbeta[f"{k}_exothermic"] = exo[k]
        qbeta[f"{k}_median_abs_pct_by_band"] = {
            name: s(median([e for a, e in v if lo <= a <= hi]) * HUNDRED, 6)
            for name, lo, hi in BANDS if any(lo <= a <= hi for a, _ in v)}

    wb = WitnessBuilder("pauli-ladder-conditional", engine="python-flint arb, certified cuts", output_dir=HERE)
    wb.set_description(
        "Production binding B_pred plus the Pauli-ladder occupation energy at the Fermi-gas spacing "
        "d = 8 eps_F/(3A) (FCC network density); Conditional on conj:pauli-ladder-fermi-spacing. Also the "
        "composite Q_beta- row on the production binding (owner tap 2026-12-04, qou-isow). Also the composite "
        "Q_beta- row with the T = 1 interface pair bonus on top; Conditional on conj:t1-interface-pairing "
        "(owner card 2026-12-05).")
    wb.add_data("hypothesis", {
        "conjecture": "conj:pauli-ladder-fermi-spacing",
        "lean_class": "QOU.Nuclear.PauliLadderFermiSpacing.FermiSpacing",
        "derived_part": "ladder identities sym_energy_even, delta3_even_centre, delta3_odd_centre (PauliLadderSymmetry.lean)",
        "readings": ["Fermi density of the FCC bond network: R = r0_FCC A^(1/3), r0_FCC = (3/(4 pi sqrt2))^(1/3) (3/2) lambda_pi (owner tap 2026-12-04)",
                     "Fermi-gas level spacing d = 8 eps_F / (3A)"],
        "no_fit": "no parameter fitted, scanned or chosen against data",
    })
    wb.add_data("inputs", {"m_N_model_MeV": s(m_n_model, 15), "lambda_pi_fm": s(R0_FM, 15), "r0_fermi_fcc_fm": s(r0_fermi, 15),
                           "eps_F_MeV": s(eps_f, 15), "a_kin_MeV": s(a_kin, 15),
                           "qbeta_free_neutron_model_MeV": s(q_n, 15)})
    wb.add_data("binding", binding)
    wb.add_data("t1_pairing", {
        "conjecture": "conj:t1-interface-pairing",
        "lean_class": "QOU.Nuclear.T1InterfacePairing.PairBonus",
        "derived_part": "beta- shifts +P (odd-odd), -P (even-even), 0 (odd A): qbeta_shift_* (T1InterfacePairing.lean)",
        "readings": ["P = -U1 ln mu_plus: one T = 1 interface per completed like pair",
                     "U1 = m_e/f (owner ruling 2026-12-04), the only scale tried"],
        "not_blind": "the target pair bonus (1.16-1.22 MeV for A > 56) was known before the preregistered test",
        "light_band_shortfall": "A 17-56 needs about 2.12 MeV; P is about 40 % short there",
        "q0": s(pair["q0"], 20), "mu_plus": s(pair["mu_plus"], 20),
        "U1_MeV": s(pair["U1_MeV"], 20), "P_MeV": s(p_pair, 20),
    })
    wb.add_data("composite_qbeta", qbeta)
    # Conditional comparison columns (additive; no production number changes): ladder spacing scaled by the FCC
    # coordination factor. Values are read from the committed probe, not recomputed here.
    # Lean class QOU.Nuclear.SymmetryContentIdentities.CoordinationStiffnessReading (no instance); scope (a);
    # the same improvement is reached by decoy suppression factors (decoy percentile recorded), so it is NOT evidence for the reading.
    coord = HERE / "probes/symmetry_strategy_d0/coordination_ladder_result.json"
    # The upstream result records decoy percentiles as JSON floats (count/2, exact halves); carry them as
    # their exact decimal strings so no float64 enters this witness (raw-float64 ratchet).
    def _f64_as_str(o):
        if isinstance(o, float): return repr(o)
        if isinstance(o, dict): return {k: _f64_as_str(v) for k, v in o.items()}
        if isinstance(o, list): return [_f64_as_str(v) for v in o]
        return o
    if coord.exists():
        cj = json.loads(coord.read_text())
        wb.add_data("coordination_conditional", {
            "conjecture": "coordination-stiffness reading (strategy file qou-8d6i, Prop 6)",
            "lean_class": "QOU.Nuclear.SymmetryContentIdentities.CoordinationStiffnessReading",
            "derived_part": "sq_sum_le_weighted, weighted_equality (SymmetryContentIdentities.lean)",
            "readings": ["stiffness of a site proportional to z_i/12", "charge relaxes (Kron reduction)", "ladder spacing times F(A)"],
            "status": "Conditional comparison column; nothing in production changed; decoy-matched",
            "columns": {k: _f64_as_str(cj[k]) for k in ("radius", "radius*F_harm", "radius*F_arith")},
            "null_range": cj["null_range"]})
    wb.add_assertion("a_kin_is_eps_F_over_3", computed=s(a_kin, 12), expected=s(eps_f / 3, 12),
                     tolerance="0", source="sym_energy_even with d = 8 eps_F/(3A)")
    wb.add_assertion("binding_set_is_production_set", computed=str(len(keys)),
                     expected=str(summ["ame2020_2542_3d_simplicial"]["nuclides_compared"]),
                     tolerance="0", source="mass-table-comprehensive summary")
    wb.add_assertion("t1_pair_bonus_in_preregistered_window", computed=s(p_pair, 12),
                     expected="1.20", tolerance="0.36",
                     source="computations/probes/beta_isospin_step/T1_INTERFACE_PREREGISTRATION.md")
    assert cc.le(Fraction(84, 100), p_pair) and cc.le(p_pair, Fraction(156, 100))
    wb.add_assertion("qbeta_set_size", computed=str(len(trans)), expected="1009", tolerance="0",
                     source="composite Q_beta- set of the scorecard (Table 3.4b)")
    wb.save({"q0Anchor": "proton",
             "q0AnchorReason": "reads the proton-pinned production mass table; evaluates mu_plus and U1 at the proton q0",
             "q0Value": s(pair["q0"], 50)})
    print(json.dumps({"inputs": {"eps_F": s(eps_f, 10), "a_kin": s(a_kin, 10)}, "binding": binding,
                      "qbeta": qbeta}, indent=1, default=str))
    return 0


if __name__ == "__main__":
    with cc.workprec(320):
        rc = main()
    raise SystemExit(rc)
