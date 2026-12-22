import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:buchberger-converse",
  title: "Theorem 8 (Buchberger), converse direction",
  tags: ["groebner-basis", "buchberger", "s-polynomial"],
  meta: {
    paperNumber: "8",
    paperLocation: "§2, p. 8",
  },
  uses: [
    "def:admissible-system",
    "def:unital",
    "def:groebner-basis",
    "def:s-polynomial",
    "def:division-algorithm",
    "thm:buchberger",
  ],
  cites: ["leitnerpawloski2004"],
  tracking: ["qou-bk8c"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Split from thm:buchberger under the owner's standing rule of 2026-12-11 (keep the proved part; an unproved part is a conjecture with a bean), applied on the owner's \"Fix all 14 (standing rule)\" card of 2026-12-18. The source (Leitner & Pawloski, arXiv:math/0409565v2, Theorem 8) states the equivalence and its printed proof argues this direction; the argument is kept verbatim in rem:buchberger-converse-source-argument. It has no Lean proof in this generality. Related formal statement: `Leitner2005.DistPresentation.compositionDiamond_of_unit_lc` proves both directions for the free algebra $k\\langle G\\rangle$ with 'Gröbner basis' read as 'normal forms are a basis of the quotient'. Bean `qou-bk8c`: formalise this direction over `UGB.UnitalGroebner.Defs` (one route: Disjointness of `(𝒢)` and the normal-word span, which by `isGroebnerBasis_iff_isCompl_of_unital` is Def. 5.1).",
    },
  ],
});
