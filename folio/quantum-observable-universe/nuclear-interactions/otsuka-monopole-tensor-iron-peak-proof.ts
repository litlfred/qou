import { proof } from "../../schema/builders";

export default proof({
  label: "prf:otsuka-monopole-tensor-iron-peak",
  of: "prop:otsuka-monopole-tensor-iron-peak",
  title:
    "Polynomial ring identities for Otsuka spin-saturation cancellation, $2 \\times 2$ monopole factorisation, Wigner $T = 0 / T = 1$ pair decomposition, and decidable subshell-catalogue inspection",
  uses: [
    "prop:otsuka-monopole-tensor-iron-peak",
    "prop:jucys-murphy-four-row-wigner-cusp",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.OtsukaMonopoleTensor.otsuka_monopole_tensor_iron_peak_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 (0 sorry, 0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C imports) in QOU/Nuclear/OtsukaMonopoleTensor.lean: Item 1 via otsukaSpinPol_empty_zero, otsukaSpinPol_s_wave_zero, otsukaSpinPol_spin_saturated_zero, otsukaSpinPol_jj_closed_peak, otsukaSpinPol_particle_hole_antisymm, and otsukaSpinPol_magic_and_iron_peak_values; Item 2 via otsuka_degeneracy_weighted_sum_zero, otsuka_zero_sum_doublet_factors_through_spinPol, otsuka_two_shell_monopole_matrix_identity, otsuka_interaction_vanishes_on_LS_closed_partner, and otsuka_spin_flip_minus_monopole_square; Item 3 via wigner_quasideuteron_T0_T1_pair_decomposition and quasideuteron_maximal_at_N_eq_Z; Item 4 via cumulativeOtsukaSpinPol_closed_LS_and_iron_peak.",
    },
  ],
});
