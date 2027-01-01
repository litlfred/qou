import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ladder-kernel-constraints",
  title: "What the first ladder coefficients say about its modes",
  lean: { ref: "qou:QOU.QBeta.LadderKernelConstraints.ladder_kernel_constraints", validation: "leanok" },
  proofs: ["prf:ladder-kernel-constraints"],
  uses: ["meqou-foundations:prop:formal-q-exponential-ladder-mode-obstructions", "prop:ladder-recursion-from-q-difference", "conj:q-beta-c-k-recursion-from-habiro-q-difference"],
  tags: ["q-beta", "precision-ladder", "recursion", "q-bessel"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block (bean qou-5zag). It restates the constraints of `QOU.BraidKnot.ck_a2_eq_c2_depth_two`, `ck_a1_eq_neg_c3_depth_two` and `ck_c4_constant_depth_two_prediction` for the corrected recursion, which is for (q;q)_k c_k. Item 4 refutes the sentence of the notation register that identified the ladder coefficients with the Hahn-Exton coefficients. The parity of the Hecke rates is `QOU.SchurWeyl.HeatKernelRate.modeRate_bar`, and the invariance under conjugation is `heatRate_eq_of_shape_transpose`." },
  ],
});
