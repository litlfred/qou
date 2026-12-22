import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:main-equivalence",
  title: "Theorem 1.0.1",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistEquivalence.toSPL1_isEquivalence", validation: "leanok" },
  tags: ["main-theorem", "equivalence-of-categories"],
  uses: ["intro-one-geometric", "def:fgl1", "def:spl1", "prop:skew-poisson-from-group", "rem:strong-multiplicativity-descends", "prop:integration", "prop:spl1-to-fg1", "prop:morphism-to-skew-poisson"],
  proofs: ["prf:main-equivalence"],
  cites: ["leitner2005"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistEquivalence.toSPL1_isEquivalence` (`Leitner2005/Thesis/DistEquivalence.lean`) proves that the functor `toSPL1 : FGL1 R p ⥤ SPL1 R p` is an equivalence of categories; `fgl1_equivalent_spl1` states the equivalence itself. The ground ring is any nontrivial commutative ring $R$ of characteristic $p$, and the commutativity of the $H_i$, automatic over a field, is part of the objects. An object of either category has $n \\ge 1$ one-parameter subgroups. `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
    { kind: "status", date: "2026-12-18", body: "*Superseded 2026-12-22 by the note above.* Stated in the thesis as Theorem 1.0.1. Restated as a conjecture under the owner's standing rule of 2026-12-11 (a result with no proof is a conjecture with a tracking bean) and the owner's 2026-12-18 card \"Fix all 14 (standing rule)\": the thesis gives no proof (erratum E1.3), and no published proof was found." },
  ],
});
