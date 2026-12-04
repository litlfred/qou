import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:nucleon-elements-gamma-gamma-base",
  title: "C2: the nucleon elements are the \u03b3\u03b3 base",
  lean: { ref: "qou:QOU.QBeta.DecayConjectures.NucleonElementsAreGammaGammaBase" },
  tags: ["beta-decay"],
});
