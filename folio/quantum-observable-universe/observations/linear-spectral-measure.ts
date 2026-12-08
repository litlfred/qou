import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:linear-spectral-measure",
  title: "Linear spectral measure of the production pair weight",
  lean: { ref: "qou:QOU.Nuclear.ProductionBindingHypotheses.LinearSpectralMeasure" },
  tags: ["nuclear-binding"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Tracked by bean qou-e2gh: what proves, refutes or supersedes this conjecture.",
    },
  ],
});
