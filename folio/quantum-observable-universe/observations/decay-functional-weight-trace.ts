import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:decay-functional-weight-trace",
  title: "C1: the decay functional is the weight-space trace",
  lean: { ref: "qou:QOU.QBeta.DecayConjectures.DecayFunctionalIsWeightTrace" },
  tags: ["beta-decay"],
});
