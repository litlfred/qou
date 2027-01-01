import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:seniority-alpha-preformation-and-qalpha-split",
  lean: {
    ref: "qou:QOU.Nuclear.SeniorityAlphaPreformation.seniority_alpha_preformation_and_qalpha_split_package",
  },
  title:
    "Self-consistent $Q_\\alpha$ error decomposition and Mayer--Jensen seniority-$0$ $\\alpha$-preformation algebra",
  uses: [
    "meqou-foundations:prop:independent-product-single-site-flip-factorisation",
  ],
  cites: ["mayer1949", "mayer1955", "gamow1928"],
  proofs: ["prf:seniority-alpha-preformation-and-qalpha-split"],
  tags: [
    "alpha-decay",
    "q-value",
    "preformation",
    "seniority",
    "mayer-jensen",
    "shell-closure",
    "binding-slope",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-02",
      body: "Machine-checked (`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports) in `QOU/Nuclear/SeniorityAlphaPreformation.lean` (building on `QOU/Nuclear/AlphaQInheritance.lean`, `QOU/Nuclear/AlphaPreformationBound.lean`, and `QOU/Nuclear/AlphaSeniorityPreformation.lean`): `selfConsistentQAlpha`, `mixed_minus_selfConsistent_qalpha_eq`, `selfConsistent_qalpha_error_split`, `selfConsistent_endothermic_of_constant_step`, `mayerJensenFourWeight_eq_four_racah`, `mayerJensenFourWeight_particle_hole_symm`, `omega_sq_sub_racah_decomp`, `two_pair_sublinear_deficit`, `mayerJensenDegNorm_single_pair_eq_inv_deg`, `mayerJensenDegNorm_admissible`, `seniority_cannot_close_barrier_excess`, `transLead_intruder_preformation_table`, and `seniority_alpha_preformation_and_qalpha_split_package`. Companion 85-dps witnesses: `computations/probes/alpha_qalpha_inheritance/alpha_qalpha_inheritance_probe.witness.json` and `computations/probes/alpha_seniority_preformation/alpha_seniority_preformation_probe.witness.json`.",
    },
  ],
});
