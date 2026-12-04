import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind a conditional row of the accuracy scorecard (owner, 2026-12-04:
 * "condtional needs conjecture in a paper and llinked in things like accuracy dashboard").
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:tritium-mirror-coulomb-closure",
  title: "Tritium endpoint from the mirror Coulomb difference",
  lean: { ref: "qou:QOU.Nuclear.NineStrandConditionalDischarge.TritiumMirrorCoulombClosure" },
  tags: ["beta-decay", "tritium", "mirror-nuclei"],
});
