import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:proton-borromean-assembly",
  title: "Proton Borromean mass assembly",
  lean: { ref: "qou:QOU.AppendixQValues.ProtonBorromeanAssembly" },
  tags: ["proton-mass", "muon-mass"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-w9n2: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
