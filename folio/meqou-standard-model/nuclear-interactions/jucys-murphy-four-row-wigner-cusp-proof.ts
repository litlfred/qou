import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:jucys-murphy-four-row-wigner-cusp",
  of: "prop:jucys-murphy-four-row-wigner-cusp",
  title:
    "Division-free Laurent $q$-integer telescoping, noncommutative Hecke reflection induction, and simplicial cycle-kernel elimination",
  uses: [
    "prop:jucys-murphy-four-row-wigner-cusp",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.JucysMurphyFourRowWigner.jucys_murphy_four_row_wigner_cusp_package",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Reviewed as a full proof (bean qou-skf0, 2026-12-18): the QA sketch-candidate flag was checked; any deferred step is written out here, or the flagged wording is commentary outside the proof." },
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked item-by-item in `QOU/Nuclear/JucysMurphyFourRowWigner.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `classical` tactics, standard axioms `[propext, Classical.choice, Quot.sound]`, `outside boundary: 0`): Laurent foundations via `qInt_succ`, `qInt_pred`, `h_mul_qInt`, `qInt_unit_one`, `qInt_add`, `qInt_mul_succ_sub`, and `qInt_add_add_qInt_sub`; Item 1 via `pauli_sandwich_cleared`, `pauli_coester_floor_remainder`, `pauliNum_mul_qInt_succ_sub`, `pauli_sandwich_ordered_bounds`, and `pauli_d4_and_d16_bounds`; Item 2 via `hecke_inv_sq`, `jucys_murphy_all_pairs_reflection_decomp`, `alphaColumnDeltaTwo_eq`, `alphaClusterJMTwo_eq`, `alphaClusterJMTwo_at_four_eq_zero`, and `alpha_cluster_jm_sign_reversal`; Item 3 via `row_cellJMTwo_sum`, `jmFourRowCellSumTwo_eq_closed`, `jmFourRowClosedTwo_rect_eq`, `jmFourRowClosedTwo_wigner_isospin_diff`, `jmFourRowCellSumTwo_wigner_isospin_diff`, `wigner_su4_classical_casimir_and_cusp`, and `wigner_isospin_penalty_and_growth`; Item 4 via `simplicialBettiFiltration_light_nuclei`, `d1K4_comp_d2Delta3Boundary`, `simplicial_cycle_kernels_light_nuclei`, and `bettiGradedBinding_mobius_inversion`.",
    },
  ],
});
