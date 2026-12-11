import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Fix round after independent review rv-vol56: the remaining item-4 claims are now proved rather than narrowed. New Lean file QOU/InformationTheory/ToffoliLPStabilityRows.lean: rows 0-4 of the all-proton cone vector in closed form (allProtonCone_rows_cleared), rows 0, 2, 3 positive for q > 0 and rows 1, 4 positive for q >= 9/10, G t >= 0 iff the row-5 numerator is >= 0 (allProtonCone_signs), the row-5 numerator strictly increasing on q > 0 (coneRow5_numerator_strictMono), the unique positive root q_c in (1/2, 9/10) with feasibility exactly for q >= q_c (allProtonCone_threshold, intermediate value theorem), and the sign-change comparison stated precisely as: no c (P77 W_std)^a P76^b with c != 0 agrees with row 5 on [1/2, 9/10] (allProtonCone_row5_not_monomial). lean.ref moves to the bundle toffoli_lp_stability_statement. The unproved codimension-6 count (a measurement) and the decimal values of q_c and of the cubic root move to rem:toffoli-lp-stability-spectrum." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (standing rule 2026-12-11), rules 3 and 4: the statement keeps what toffoli_lp_stability and its companion theorems prove (amplitudes, signs and zeros; v_rad in ker G for every q; cone positivity for q > 1 in all eight orderings; row 5 positive for q >= 9/10; the degree-2 and (z, hbar) forms and the curve relation). The spectrum, lambda_min, quotient condition number, Hecke *-Gram signature, numerical q_0 margins, the root q_c and the minimality, uniqueness and irreducibility qualifiers moved to new rem:toffoli-lp-stability-spectrum. Lean unchanged." },
    { kind: "note", date: "2026-12-07", body: "Lean ref moved to QOU.InformationTheory.toffoli_lp_stability (ToffoliTransferAmplitudes.lean), which collects, in every ordered commutative ring with witnesses $q\\,q_i = 1$, $(q^2+1)\\,d_i = 1$ and denominators cleared: item 1, the four amplitudes derived from the crossing-coefficient chain with their signs and zeros; item 3, the cleared Gram matrix annihilates $(q^3, -q^2, -q^2, q, q, -1) = q^3(1, -q^{-1}, -q^{-1}, q^{-2}, q^{-2}, -q^{-3})$ for every $q$; item 4, all six components of the cleared cone vector $(q^2+1)^2 G \\cdot 8q^3\\vec t$ (positive multiple of $G\\vec t$) are strictly positive for every $q > 1$ and all eight orderings (coneConvDCleared_pos_of_one_lt; the field form is toffoli_all_eight_orderings_cone_pos_of_one_lt), the longest-word channel equals $(q^{10}+q^6-q^4+q^2-1)/(q^2+1)^2$ and is positive for $q \\ge 9/10$. Separate theorems give the $(z, \\hbar_\\times)$ form of that channel (coneRow5_allProton_zh), the degree-2 relation (coneRow5_degree_two_relation) and the curve relation (toffoli_zh_curve_relation). Not formalised: that the radical is exactly one-dimensional, the eigenvalue $\\lambda_{\\min}(G(q_0))$, the quotient condition number, positivity of the other five all-proton channels for every $q > 0$, the Hecke $*$-Gram vector, and the root $q_c$ beyond $q_c < 9/10$." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The replacement value must be read off a regenerated `toffoli-lp-stability.witness.json`; it is not to be hand-edited, and the producer needs three fixes (convention, trace rule, precision) before it can be re-run.\n\n([`toffoli_nf_coordinates_and_lp_feasibility.py`](https://github.com/litlfred/qou/blob/main/computations/probes/toffoli_nf_coordinates_and_lp_feasibility.py))\n\nFormalized in `QOU.Information.toffoliFlip_mul_coneCoord_nonpos`, with the symbolic cross-check in [`toffoli_sign_inversion_is_structural.py`](https://github.com/litlfred/qou/blob/main/computations/probes/toffoli_sign_inversion_is_structural.py) (7/7).\n\n**Every sign and zero claim above is Lean-proved.** Nothing in this arc rests on evaluation at a single anchor:\n\n| claim | theorem |\n|---|---|\n| $P_{7,7} > 0$ on $q > 0$, no positive root | `toffoliDiagonal_pos` |\n| $P_{6,6} > 0$ on $q > 0$ | `toffoliP66_pos` |\n| $P_{7,6}$'s only positive zero is $q = 1$ | `toffoliFlip_eq_zero_iff` |\n| $P_{7,6} < 0$ on $q > 1$, the substrate side | `toffoliFlip_neg_of_one_lt` |\n| $P_{7,6} > 0$ on $0 < q < 1$ | `toffoliFlip_pos_of_lt_one` |\n| $P_{6,7} + P_{7,6} = q(q-1)^2(q+1)^2/2(q^2+1)$ | `toffoli_antisymmetry_defect` |\n| the flip channel is **not** antisymmetric | `toffoli_not_antisymmetric` |\n| $W_{\\mathrm{std}} > 0$ and $P_{7,7}W_{\\mathrm{std}} > 0$ | `wStd_pos`, `toffoliDiagonal_mul_wStd_pos` |\n| $\\mathrm{sign}\\,P_{7,6} = -\\mathrm{sign}\\,\\hbar_\\times$ | `toffoliFlip_mul_coneCoord_nonpos` |\n\nAll use only the axioms `propext`, `Classical.choice` and `Quot.sound`.\n\nSymbolic cross-check: [`toffoli_amplitude_sign_claims.py`](https://github.com/litlfred/qou/blob/main/computations/probes/toffoli_amplitude_sign_claims.py), 9/9.\n\n— validated against the production `gram_matrix_mp` at five values of $q$ —\n\nProved without the intermediate value theorem and without $q_c$'s value in `cone_sign_change_unexplained_by_factors`:\n\nFormalized in `QOU.Information.cone_eq_quadratic_in_amplitudes`, with `coneCoordRow5_pos_iff` carrying the sign from the numerator to the constraint.\n\nMeasurement: [`toffoli_cone_in_entry_subring.py`](https://github.com/litlfred/qou/blob/main/computations/probes/toffoli_cone_in_entry_subring.py), 8/8.\n\nFormalized in `QOU.Information.cone_eq_markov_hecke_polynomial`.\n\nThe relation is in `QOU.Information.markov_hecke_relation`; it is a fact\n\nand the corpus already carries that as a table, `QOU.Machinery.MarkovTraceH4.TRM`, whose entries 9 and 13 are $\\hbar_\\times z^2 + z = \\mathrm{tr}(\\sigma_0\\sigma_1\\sigma_0)$.\n\nMeasurement: [`toffoli_cone_in_markov_hecke_parameters.py`](https://github.com/litlfred/qou/blob/main/computations/probes/toffoli_cone_in_markov_hecke_parameters.py), 13/13." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:toffoli-lp-stability",
  title:
    "LP-dual stability of the $q$-Toffoli braid and the golden-ratio threshold",
  tags: [
    "toffoli",
    "lp-duality",
    "stability",
    "gram-matrix",
    "golden-ratio",
    "substrate-q",
    "hecke-algebra",
    "q-AND",
  ],
  lean: { ref: "qou:QOU.InformationTheory.toffoli_lp_stability_statement",
    validation: "not_checked",
  },
  uses: [
    "prop:toffoli-transfer-matrix",
    "prop:lp-dual-stability",
    "def:hecke-mass-element",
  ],
  computation: {
    engine: "python",
    script: "computations/toffoli-lp-stability.py",
    witness: "computations/toffoli-lp-stability.witness.json",
    status: "verified",
  },
});
