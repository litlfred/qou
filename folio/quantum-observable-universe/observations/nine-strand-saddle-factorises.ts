import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:nine-strand-saddle-factorises",
  title: "C9-F: the nine-strand saddle factorises",
  lean: { ref: "qou:QOU.Nuclear.NineStrandBetaAmplitude.NineStrandSaddleFactorises" },
  tags: ["beta-decay", "nine-strand", "neutron"],
});
