import { proof } from "../../schema/builders";

export default proof({
  label: "prf:seniority-alpha-preformation-and-qalpha-split",
  of: "prop:seniority-alpha-preformation-and-qalpha-split",
  title:
    "Ring expansion, Kramers-pair algebra, and rational subshell evaluation",
  uses: [
    "prop:seniority-alpha-preformation-and-qalpha-split",
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.SeniorityAlphaPreformation.seniority_alpha_preformation_and_qalpha_split_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Machine-checked item-by-item in `QOU/Nuclear/SeniorityAlphaPreformation.lean` (`0` `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`): Item 1 via `mixed_minus_selfConsistent_qalpha_eq`, `selfConsistent_qalpha_error_split`, and `selfConsistent_endothermic_of_constant_step`; Item 2 via `mayerJensenFourWeight_eq_four_racah`, `mayerJensenFourWeight_particle_hole_symm`, `two_pair_sublinear_deficit`, and `omega_sq_sub_racah_decomp`; Item 3 via `mayerJensenDegNorm_single_pair_eq_inv_deg`, `mayerJensenDegNorm_eq_racah_div_two_omega_sq`, `mayerJensenDegNorm_admissible`, and `seniority_cannot_close_barrier_excess`; Item 4 via `transLead_intruder_preformation_table`.",
    },
  ],
});
