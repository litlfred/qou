import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fold-level-ladder-scaling",
  title: "Proof of the fold-level ladder scaling identities",
  uses: ["prop:fold-level-ladder-scaling", "conj:pauli-ladder-fermi-spacing"],
  lean: { ref: "qou:QOU.Nuclear.FoldLevelLadder.fold_level_ladder_scaling" },
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QOU.Nuclear.FoldLevelLadder: three_mul_foldClosure, closure_mul_spacing, sd_affine, sd_quadratic, sd_classicalCasimir, flavour_logLinear, sd_exp, sd_exp_succ, sd_exp_strictMono, qCasimir_bar, qCasimir_linkage" },
  ],
});
