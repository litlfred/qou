import { conjecture } from "../../schema/builders";

/**
 * Hypothesis behind the conditional "strand-pair fold" mirror-Coulomb row of the accuracy
 * scorecard (owner card 2026-12-05 10:41Z, "Add a Lean class, then wire"; bean qou-fcct).
 * Axiomatised as a content-bearing Lean class with no instance.
 */
export default conjecture({
  label: "conj:charge-surface-is-strand-pair-fold",
  title: "The nuclear charge surface is the strand-pair Yukawa fold",
  lean: { ref: "qou:QOU.Nuclear.ChargeSurfaceStrandPairFold.ChargeSurfaceIsStrandPairFold" },
  uses: ["conj:coulomb-cell-fibre-steps"],
  tags: ["nuclear-radius", "coulomb"],
});
