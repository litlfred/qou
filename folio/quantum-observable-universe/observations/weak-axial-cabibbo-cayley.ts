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
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-wk5c: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
