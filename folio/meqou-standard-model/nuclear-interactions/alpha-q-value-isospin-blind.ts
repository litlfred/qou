import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:alpha-q-value-isospin-blind",
  title: "A binding law $c\\,A + g(N - Z)$ gives every nucleus the same $\\alpha$-decay energy",
  lean: { ref: "qou:QOU.Nuclear.AlphaQInheritance.qalpha_const_of_affine_isospin" },
  proofs: ["prf:alpha-q-value-isospin-blind"],
  uses: ["prop:seniority-alpha-preformation-and-qalpha-split"],
  tags: ["alpha-decay", "q-value", "binding-energy"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free: `AlphaQInheritance.qalpha_const_of_affine_isospin` with `alphaSlope_affine_isospin` and `Q_eq` (a); `AlphaStepLabelling.alphaStep_add_isovector` (b)." },
  ],
});
