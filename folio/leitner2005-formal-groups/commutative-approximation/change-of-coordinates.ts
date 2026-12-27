import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:change-of-coordinates",
  title: "Proposition 6.3.1 (Change of coordinates)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistMorphism.change_of_coordinates", validation: "leanok" },
  proofs: ["prf:change-of-coordinates"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "`provedIn` removed: the result is proved here. The proof block (section \"Proof (this edition)\") writes out every step, and the Lean theorem in `lean.ref` proves the statement over any nontrivial commutative ring of characteristic $p$. The proof of this edition is new: it replaces the appeal to the commutative models by the two presentations of $\\mathrm{Dist}(G)$." },
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistMorphism.change_of_coordinates` (`Leitner2005/Thesis/DistMorphism.lean`) proves the statement: the two coordinate systems are two laws `Gx`, `Gy` with an isomorphism between them that maps each axis to itself, and $f$ is an isomorphism of algebras that respects comultiplication and counit and is skew-Poisson. The coordinates $x$ enter through a formal group law $G$ in 1-geometric coordinates with commutative one-parameter subgroups (`IsOneGeometric G H`, $H = \\prod H_i$), over a nontrivial commutative ring of characteristic $p$; the families $F_i$ are one homomorphism $f$ whose component $f_j$ involves only the $x_i$ with $j_i = j$ (`IsAxisHom`), and compatible orderings mean that $i\\mapsto j_i$ is strictly increasing. The skew-Poisson condition (`IsSkewPoissonMap`) is on letters, modulo $I'$ (erratum E6.7). `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["change-of-coordinates", "skew-poisson-morphism"],
  uses: ["prop:skew-poisson-from-group", "rem:tensor-decomposition", "lem:commutator-lemma"],
  cites: ["leitner2005"],
});
