import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:morphism-to-skew-poisson",
  title: "Proposition 6.3.3 (Morphisms of FG1 give morphisms of SPL1)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistMorphism.morphism_to_skew_poisson", validation: "leanok" },
  proofs: ["prf:morphism-to-skew-poisson"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistMorphism.morphism_to_skew_poisson` (`Leitner2005/Thesis/DistMorphism.lean`) proves that $F$ is skew-Poisson; that $F$ respects products, comultiplications and counits is `Leitner2005.Thesis.DistHom.pushAlgHom`, `comulLin_push` and `push_apply_zero`. The coordinates $x$ enter through a formal group law $G$ in 1-geometric coordinates with commutative one-parameter subgroups (`IsOneGeometric G H`, $H = \\prod H_i$), over a nontrivial commutative ring of characteristic $p$; the families $F_i$ are one homomorphism $f$ whose component $f_j$ involves only the $x_i$ with $j_i = j$ (`IsAxisHom`), and compatible orderings mean that $i\\mapsto j_i$ is strictly increasing. The skew-Poisson condition (`IsSkewPoissonMap`) is on letters, modulo $I'$ (erratum E6.7). `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["morphisms", "functor"],
  uses: ["def:fg1", "def:spl1", "prop:change-of-coordinates", "lem:commutator-lemma"],
  provedIn: { cite: "leitner2005", locator: "§6.3, Prop. 6.3.3" },
  cites: ["leitner2005"],
});
