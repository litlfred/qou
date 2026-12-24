import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:field-gs-criterion",
  title: "Proposition 3.1.6",
  lean: { ref: "leitner2005:GroebnerShirshov.isGroebnerBasis_of_LM_divides", validation: "leanok" },
  proofs: ["prf:field-gs-criterion"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Proved here instead of cited: `isGroebnerBasis_of_LM_divides` (`Leitner2005/RingTheory/GroebnerShirshov/LeadingMonomialCriterion.lean`) is the ring statement without the hypothesis that products of basis monomials do not vanish, `proposition_3_1_6` is the case of a field, and `isGroebnerBasis_iff_LM_divides_unital` contains the converse. Issue #18683." },
    { kind: "note", date: "2026-12-16", body: "Lean (`qou-abi9`): `GroebnerShirshov.isGroebnerBasis_iff_LM_divides_unital` and `GroebnerShirshov.isGroebnerBasis_of_LM_generated_field` (`Leitner2005/RingTheory/GroebnerShirshov/BuchbergerCriterion.lean`, aliased as `Leitner2005.Thesis.prop_3_1_6_gs_criterion`) lift Proposition 3.1.6 ring-first to any nontrivial commutative ring $k$ for unital $\\mathcal{G} \\subseteq I$, proving directly in terms of $\\mathrm{LM}(g)$ that $(\\mathrm{LM}(g) \\mid g \\in \\mathcal{G}) = (\\mathrm{LM}(f) \\mid f \\in I)$ if and only if $\\mathcal{G}$ generates $I$ and is a Gröbner–Shirshov basis of $I$, and specialising to fields whenever $0 \\notin \\mathcal{G}$. Sorry-free; `#print axioms` shows no `sorryAx`." },
  ],
  tags: ["groebner-shirshov"],
  uses: ["def:admissible-system"],
  cites: ["leitner2005", "li2002"],
});
