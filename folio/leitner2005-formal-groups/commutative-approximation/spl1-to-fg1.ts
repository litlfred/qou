import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spl1-to-fg1",
  title: "Proposition 6.3.2 (Morphisms of SPL1 integrate)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistMorphism.spl1_to_fg1", validation: "leanok" },
  proofs: ["prf:spl1-to-fg1"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "`provedIn` removed: the result is proved here. The printed proof with the section that closes erratum E6.26 writes out every step, and the Lean theorem in `lean.ref` proves the statement over any nontrivial commutative ring of characteristic $p$." },
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistMorphism.spl1_to_fg1` (`Leitner2005/Thesis/DistMorphism.lean`) proves the statement for laws `G`, `G'` whose skew brackets are the given ones, as Proposition 6.2.13 provides them. The step from a bialgebra map to a homomorphism $G\\to G'$ is `Leitner2005.Thesis.DistHom.exists_isFormalHom`. The coordinates $x$ enter through a formal group law $G$ in 1-geometric coordinates with commutative one-parameter subgroups (`IsOneGeometric G H`, $H = \\prod H_i$), over a nontrivial commutative ring of characteristic $p$; the families $F_i$ are one homomorphism $f$ whose component $f_j$ involves only the $x_i$ with $j_i = j$ (`IsAxisHom`), and compatible orderings mean that $i\\mapsto j_i$ is strictly increasing. The skew-Poisson condition (`IsSkewPoissonMap`) is on letters, modulo $I'$ (erratum E6.7). `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["morphisms", "functor"],
  uses: ["def:spl1", "def:fg1", "prop:integration", "lem:commutator-lemma"],
  cites: ["leitner2005"],
});
