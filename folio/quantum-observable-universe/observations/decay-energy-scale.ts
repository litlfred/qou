import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:decay-energy-scale",
  title: "C3: the nucleon mass-split scale",
  lean: { ref: "qou:QOU.Nuclear.SplitScale.NucleonSplitScale" },
  tags: ["beta-decay"],
  uses: ["def:sector-labelled-mass"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-tcnr: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
