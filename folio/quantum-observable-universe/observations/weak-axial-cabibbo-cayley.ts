import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:weak-axial-cabibbo-cayley",
  title: "Reflection-depleted axial coupling and the Cayley Cabibbo weight",
  lean: { ref: "qou:QOU.StandardModel.WeakAxialAndCabibboCayleyClass" },
  tags: ["weak-interaction", "axial-coupling", "cabibbo"],
  authorNotes: [
    { kind: "note", date: "2026-12-18", body: "Cabibbo clause restated as two-generation, leading order (owner card 2026-12-18, \"Restate as two-generation, leading order\"); the old wording asserted V_ub = 0 with three generations and is in fsh-guts at superseded-wording/2026-12-18-weak-axial-cabibbo-cayley/. Lean for the q-free sum rule: `QOU.StandardModel.WeakAxialCabibboCayleyStructure.q_free_sum_rule` in [`WeakAxialCabibboCayleyStructure.lean`](../lean/QOU/StandardModel/WeakAxialCabibboCayleyStructure.lean); audit docs/audits/2026-12-18-sm-conditional-vud-ga.md." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"(owner card 2026-12-04)\" after \"$V_{ub} = 0$\"." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): Lean: class `WeakAxialAndCabibboCayleyClass` and theorem `weak_axial_and_cabibbo_derived` in [`WeakDecayKMSPassivityAndCouplings.lean`](../lean/QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean)." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-wk5c: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
