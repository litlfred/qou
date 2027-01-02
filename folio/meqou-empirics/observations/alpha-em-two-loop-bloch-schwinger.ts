import { definition } from "../../schema/builders";

/**
 * Form C: a choice of the model (owner tap 2027-01-02 10:12:37Z). The 1/alpha rows
 * that rest on it are Selected.
 */
export default definition({
  label: "def:alpha-em-two-loop-bloch-schwinger",
  renamedFrom: ["conj:alpha-em-two-loop-bloch-schwinger"],
  title: "Form C: the two-loop Bloch–Schwinger fixed point for the fine-structure constant",
  uses: ["def:em-coupling-bring-zero-mode"],
  lean: { ref: "qou:QOU.Archimedean.FormCTwoLoopIndependence.FormCInWindow" },
  tags: ["fine-structure-constant", "two-loop", "bloch-group", "key-result"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap by Carl 2027-01-02 10:12:37Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHGnuBXVTqwL2qwgwE7APT2), option verbatim \"Relabel all three, choices as clauses\" on \"The three α conjectures are a reading and two choices; relabel them?\"; consequence on the card: \"IR zero mode becomes a remark; Bring zero mode joins the Form B definition; two-loop becomes the Form C definition with c₂ as its choice. Count and numbers unchanged. One PR.\" Kind conjecture -> definition (Form C), under the one rule of 2027-01-01 (a choice becomes a definition). The value c2 of the alpha^2 term is the choice: the other terms do not decide it (QOU.Archimedean.FormCTwoLoopIndependence.independent) and the ring relation fixes alpha only once c is given (QOU.Electromagnetism.ZeroModeReadingFree.twoLoop_coeff_existsUnique); these facts are now prop:two-loop-coefficient-free. The premises that would derive c2 (slot, carrier, continuum, the period share) are definitions relative to the paper (docs/audits/2026-12-25-alpha-em-premise-b-photon-mode-count.md); deriving c2 from a functional stays a programme in bean qou-3l2l. Old text: fsh-guts/retired-blocks/one-rule-2027-01-02-em-relabel/. Audit docs/audits/2027-01-02-em-conjectures-drain.md. No number changes; the 1/alpha rows were already Selected." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [proton assembly](#def:proton-borromean-assembly) | Lean: `FormCPinned` (the class `AlphaEmTwoLoopBlochSchwingerClass` with the defect fixed to $\\zeta(3) - \\mathrm{Li}_3(q^{-2})$) in [`AlphaEmFormCConditionalContent.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/MassTheory/AlphaEmFormCConditionalContent.lean); it excludes the [Form B assembly](#def:em-coupling-form-b-additive) (`formB_formC_exclusive` in [`AlphaEmFormBFormCExclusive.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/StandardModel/AlphaEmFormBFormCExclusive.lean))." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-3l2l: what proves, refutes or supersedes this conjecture.",
    },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Condition $T\\alpha \\le 1$ added (owner card, 2026-12-23): with $\\alpha > 0$ alone the equation has a second positive solution once $\\pi < 48(q - q^{-1})$ (`formC_second_root`); with the condition there is exactly one for every $q > 1$ (`formCInWindow_existsUnique`). The other terms do not decide the coefficient (`independent`). Audit: `docs/audits/2026-12-23-two-loop-alpha-independence.md`.",
    },
  ],
});
