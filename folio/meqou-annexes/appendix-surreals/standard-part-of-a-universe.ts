import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:standard-part-of-universe",
  title: "The standard part of a surreal universe",
  lean: { ref: "qou:QOU.StandardPartOfUniverse.standard_part_of_universe" },
  uses: ["meqou-geometry-and-mass:prop:standard-part-qou-universe", "meqou-foundations:prop:weight-model", "meqou-foundations:def:quantum-observable-universe", "def:standard-part-functor", "prop:infinitesimal-relaxations-collapse"],
  tags: ["surreal-numbers", "standard-part", "categorical", "braiding", "chirality"],
  cites: ["robinson1966"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean model differs from the model of the page. qFaithfulQOU lives on the graded modules CartanCat R q without a group action, its aether is the matrix algebra M_2(R) with a Frobenius form, it has no invariant integral, and so it does not satisfy W1 of def:quantum-observable-universe. The page uses modules with an action of a dihedral group G and the aether R[G]. Lean proves part 2 and the statements on braidings on CartanCat. They transfer to the page: braiding and twist of the modules with G-action are those of the underlying graded modules, forgetting the action is faithful, and V is the same doublet with trivial action. That M_F(q) satisfies N0, N2 and W0 to W3 for a field F of characteristic 0 and q^2 different from 1 comes from the proof of exists_qouModel_timeMoves (prop:weight-model), whose statement is existential in p and whose construction qouModel, taken with p = 3, gives M_F(q). It does not come from this theorem, whose universe claims are Nonempty statements. Part 1 for every entry is read off the definition of the model; Lean proves it for the powers of q." },
    {
      kind: "status",
      date: "2026-12-28",
      body: "Lean: QOU.StandardPartOfUniverse.standard_part_of_universe, axioms propext, Classical.choice, Quot.sound. It settles the former conj:archimedean-stpart in the negative: that conjecture said that the standard part sends every surreal universe to a universe over the reals. The model is QOU.QFaithfulWitness.qFaithfulQOU. The Lean theorem states part 1 for the powers of q; that these powers and integers are the only entries of the model is read off its definition. Bean qou-juij.",
    },
  ],
});
