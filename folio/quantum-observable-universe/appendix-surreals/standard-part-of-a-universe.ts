import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:standard-part-of-universe",
  title: "The standard part of a surreal universe",
  lean: { ref: "qou:QOU.StandardPartOfUniverse.standard_part_of_universe" },
  uses: ["prop:quantum-observable-universe-exists", "def:quantum-observable-universe", "def:standard-part-functor", "prop:infinitesimal-relaxations-collapse"],
  tags: ["surreal-numbers", "standard-part", "categorical", "braiding", "chirality"],
  cites: ["robinson1966"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: QOU.StandardPartOfUniverse.standard_part_of_universe, axioms propext, Classical.choice, Quot.sound. It settles the former conj:archimedean-stpart in the negative: that conjecture said that the standard part sends every surreal universe to a universe over the reals. The model is QOU.QFaithfulWitness.qFaithfulQOU. The Lean theorem states part 1 for the powers of q; that these powers and integers are the only entries of the model is read off its definition. Bean qou-juij.",
    },
  ],
});
