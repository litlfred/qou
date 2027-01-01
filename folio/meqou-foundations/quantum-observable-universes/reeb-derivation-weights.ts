import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reeb-derivation-weights",
  title: "The Reeb derivation at an infinitesimal step",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.ReebEpsilon.derivation_weights" },
  uses: ["def:reeb-epsilon", "def:categorical-reeb-derivation", "meqou-annexes:def:standard-part-functor"],
  tags: ["reeb", "infinitesimal", "derivation", "surreal"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: QOU.AlgebraicSubstrate.ReebEpsilon.derivation_weights, axioms propext, Classical.choice, Quot.sound. It replaces the two claims that the Reeb infinitesimal is a positive element of Der(A) and is smaller than every multiple of the identity, which are false: the derivation kills the unit and changes sign with the weight. Literature: Bernoulli's inequality. Bean qou-juij.",
    },
  ],
});
