import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kutzelnigg-hybridization-and-zero-fit-lvap",
  of: "prop:kutzelnigg-hybridization-and-zero-fit-lvap",
  title:
    "Wedderburn $[2]_q^2$ cancellation, Kutzelnigg $[3]_q$ square completion, and geometric nilpotent $R_N$ telescoping",
  uses: [
    "prop:kutzelnigg-hybridization-and-zero-fit-lvap",
    "prop:shell-capacity-self-square",
    "prop:symmetric-block-domain-weight",
  ],
  lean: {
    ref: "qou:QOU.PreTranscription.MolecularHybridizationAndBlochB3Jet.kutzelnigg_sp3_crossover_dichotomy",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body: "Machine-checked item-by-item at Stage T2 in `QOU/PreTranscription/MolecularHybridizationAndBlochB3Jet.lean` (`0` `sorry`, `0` `[Field]` binders, `0` `⅟n`, `0` `classical`, `0` `Matrix`/`ModuleCat`): Item 1 via `h3_wedderburn_partition_of_unity`, `emol_wedderburn_std_identity`, `ax4m_em_domain_weight_sum`, `h2o_ax2e2_domain_weight_sum`, `hA_sq_eq_jet_sq_mul`, and `lvap_h2o_cleared_rydberg_scaling`; Item 2 via `q_clebsch_gordan_inner_shells_one_two`, `threeQ_ge_three`, `coulson_group16_sp_promotion_count`, `coulson_orthogonality_cleared`, `kutzelnigg_sp3_crossover_dichotomy`, `kutzelniggInnerPCore_strictMono`, `pauling_coulson_stationary_cleared`, and `pauling_coulson_perturbative_bounds`; Item 3 via `suslin_pentagon_cleared_factorizations`, `suslin_pentagon_wedge_vanishes`, `blochModeCofactor_mul_cube`, `clearedDeltaB3Partial_at_one`, `clearedDeltaB3Partial_pos`, `q_inv_eq_jetInvPoly_in_RN`, `clearedC2BlochNum_eq_jetPoly_in_RN`, `clearedC2BlochNum_linear_jet_in_R1`, `woronowicz3d_dirac_and_reeb_select_mellin_two`, and `cleared_formB_formC_exclusive`.",
    },
  ],
});
