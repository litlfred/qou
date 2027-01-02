import { definition } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default definition({
  label: "def:em-coupling-form-b-additive",
  renamedFrom: ["conj:em-coupling-form-b-additive"],
  title: "Form B: the two-loop fine-structure fixed point with the $\\alpha^2$ term set to zero",
  lean: { ref: "qou:QOU.StandardModel.AlphaEmConditionalReduction.FormBMinimalKernelClass" },
  tags: ["alpha-em"],
  uses: ["def:alpha-em-two-loop-bloch-schwinger", "def:em-coupling-bring-zero-mode", "rem:photon-ir-zero-mode-bring"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap by Carl 2027-01-02 10:12:37Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHGnuBXVTqwL2qwgwE7APT2), option verbatim \"Relabel all three, choices as clauses\" on \"The three α conjectures are a reading and two choices; relabel them?\"; consequence on the card: \"IR zero mode becomes a remark; Bring zero mode joins the Form B definition; two-loop becomes the Form C definition with c₂ as its choice. Count and numbers unchanged. One PR.\" New clause 'Leading order': at order alpha^0 Form B is def:em-coupling-bring-zero-mode (was conj:em-coupling-bring-zero-mode), and the zero-mode reading (rem:photon-ir-zero-mode-bring, was conj:photon-ir-zero-mode-bring) is named as part of the choice. The two-loop block is now the definition Form C (def:alpha-em-two-loop-bloch-schwinger); its independence is prop:two-loop-coefficient-free. Former wording: \"The two-loop conjecture and Form B differ in exactly one premise\"; \"the conjecture sets it to the Bloch defect coefficient\"; \"(Lean `QOU.Transcendental.MassTheory.FormCTwoLoopIndependence`)\"; \"Form B and the two-loop conjecture have no common solution\"; \"The two-loop conjecture is the canonical form\". Register count unchanged. No number changes." },
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 16:52:05Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE), option \"Yes, all five, one PR each\", applying the one-rule ruling of 2027-01-01 (a choice becomes a definition; a fact becomes a proposition). Was conj:em-coupling-form-b-additive. Setting c2 = 0 is a choice, so the block is a definition; the proved fact that Form B and the two-loop conjecture exclude each other is now prop:form-b-two-loop-exclusive. Old text in fsh-guts/retired-blocks/one-rule-2027-01-01-dtg4/ (328ea2ad54). Bean qou-cuye. No number changes." },
    { kind: "note", date: "2026-12-15", body: "Owner card 2026-12-15 (thread \"Settle the canonical α form\", option A, \"Form C canonical, B kept beside\"): the two-loop conjecture is the canonical form; Form B stays, relabelled as the rival zero-defect statement. Previous title: \"Form B: one-loop truncation of the two-loop fine-structure fixed point\"; previous prose said \"Each piece is proved\", which over-stated mu1, the index 9 and the additive assembly." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The owner (2026-12-04) kept the two-loop form as the conjecture\"" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`formB_formC_exclusive`) | Lean: class `FormBMinimalKernelClass` in [`AlphaEmConditionalReduction.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/AlphaEmConditionalReduction.lean); exclusivity in [`AlphaEmFormBFormCExclusive.lean`](../../quantum-observable-universe/lean/QOU/Transcendental/StandardModel/AlphaEmFormBFormCExclusive.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-cuye: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
