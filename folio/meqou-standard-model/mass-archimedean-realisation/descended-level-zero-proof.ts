import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descended-level-zero",
  of: "prop:descended-level-zero",
  title: "Proof that the transients are traceless in the Habiro evaluation",
  uses: ["prop:descended-level-zero", "prop:descended-counted-once", "rem:descended-level-zero-commutative-model", "meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion"],
  cites: ["habiro2008"],
  lean: { ref: "qou:QOU.Descent.HabiroTransient.habiro_transients" },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"Lean checks the regularisation identity (`QOU.Descent.HabiroTransient.geometric_regular_pair`, `even_regular_sum`, `even_regular_sum_eq_zero`); the evenness\"" },
  ],
  citedSteps: [{ cite: "habiro2008" }],
});
