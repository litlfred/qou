import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:alpha-em-two-loop-bloch-schwinger",
  title: "Two-loop Bloch–Schwinger fixed point for the fine-structure constant",
  lean: { ref: "qou:QOU.Archimedean.AlphaEmFormCConditionalContent.FormCPinned" },
  tags: ["fine-structure-constant", "two-loop", "bloch-group", "key-result"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [proton assembly](#conj:proton-borromean-assembly) | Lean: `FormCPinned` (the class `AlphaEmTwoLoopBlochSchwingerClass` with the defect fixed to $\\zeta(3) - \\mathrm{Li}_3(q^{-2})$) in [`AlphaEmFormCConditionalContent.lean`](../lean/QOU/Transcendental/MassTheory/AlphaEmFormCConditionalContent.lean); it excludes the [Form B assembly](#conj:em-coupling-form-b-additive) (`formB_formC_exclusive` in [`AlphaEmFormBFormCExclusive.lean`](../lean/QOU/Transcendental/StandardModel/AlphaEmFormBFormCExclusive.lean))." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-3l2l: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
