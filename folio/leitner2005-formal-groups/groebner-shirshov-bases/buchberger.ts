import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:buchberger-criterion",
  title: "Theorem 3.1.3 (Buchberger)",
  lean: { ref: "leitner2005:GroebnerShirshov.buchberger_criterion_unital", validation: "leanok" },
  authorNotes: [
    { kind: "caveat", date: "2026-12-22", body: "Erratum E3.12: the Lean theorems carry a hypothesis that the printed statement lacks (`b u * b i * b v ≠ 0`, or `LT(u · LT(g) · v) = LT(u · g · v)` on nonzero products). It cannot be dropped: `GroebnerShirshov.BuchbergerCounterexample.buchberger_converse_fails` gives a counterexample over every nontrivial commutative ring. Axioms: propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-16", body: "Lean (`qou-2scr`): `GroebnerShirshov.buchberger_criterion_unital` and `GroebnerShirshov.buchberger_criterion_of_lt_compat` (`Leitner2005/RingTheory/GroebnerShirshov/BuchbergerCriterion.lean`, aliased as `Leitner2005.Thesis.thm_3_1_3_buchberger`) prove Theorem 3.1.3 over any commutative ring $k$ for any $k$-algebra $A$ free on an admissible monomial basis $(b, <)$ and any unital set $\\mathcal{G}$ (`IsUnital b G`): $\\mathcal{G}$ is a Gröbner–Shirshov basis of $(\\mathcal{G})$ (`IsGroebnerBasis b G`, Def. 5.1) if and only if every constructible S-polynomial (`SPolyConstructible`) has zero remainder under the division algorithm (`HasZeroDivisionRemainder b G`). Sorry-free; `#print axioms` shows no `sorryAx`." },
  ],
  tags: ["groebner-shirshov", "buchberger", "s-polynomial"],
  uses: ["def:admissible-system", "thm:division"],
  provedIn: { cite: "leitnerpawloski2004", locator: "§2, Thm. 8" },
  cites: ["leitner2005", "leitnerpawloski2004"],
});
