import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:buchberger-criterion",
  title: "Theorem 3.1.3 (Buchberger)",
  lean: { ref: "leitner2005:Leitner2005.DistPresentation.compositionDiamond_of_unit_lc", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean (related statement): `Leitner2005.DistPresentation.compositionDiamond_of_unit_lc` (sorry-free) proves, for the free algebra $k\\langle G\\rangle$ over a commutative ring and a rewriting system with unit leading coefficients, that all compositions (S-polynomials) reduce to zero if and only if the normal-form monomials are a $k$-basis of the quotient (Composition-Diamond lemma, Bokut-Chen-Li 2011 Thm. 4.4). This is Buchberger's criterion with 'Gröbner basis' read as 'normal forms are a basis of $A/I$'; the equivalence with the representation condition of the Gröbner-basis definition, and a general $A$ with an admissible system, are not formalised." },
  ],
  tags: ["groebner-shirshov", "buchberger", "s-polynomial"],
  uses: ["def:admissible-system", "thm:division"],
  tracking: ["qou-2scr"],
  provedIn: { cite: "leitnerpawloski2004", locator: "§2, Thm. 8" },
  cites: ["leitner2005", "leitnerpawloski2004"],
});
