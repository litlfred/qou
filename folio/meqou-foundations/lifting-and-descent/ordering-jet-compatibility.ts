import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-22", body: "After an independent review of PR #17497: the items are stated for words in the alphabets of the tower, which is what `ordering_jet_compatibility_items` proves. The former text stated them for a Hecke basis of $A_{n+1} = T(A_n)$; T is defined for commutative algebras only, its monomials are not words, and no Gröbner--Shirshov basis of T(A_n) is constructed. The passage from words to a basis of the level algebras is open." },
    { kind: "refined-framing", date: "2026-12-22", body: "The level object is written $A_{n+1} = T(A_n)$, as `def:recursive-brane-tower` defines it since the owner ruling of 2026-11-22; the text read $A_{n+1} = J^1(A_n)$. The Lean bundle now also proves item 4's leading monomial: existence, uniqueness, and independence of the level (`existsUnique_isLeadingMonomial`, `isLeadingMonomial_image`)." },
    { kind: "note", date: "2026-12-07", body: "Lean now backs all four items: `QOU.Torsion.ordering_jet_compatibility_items` bundles `ordering_extends` (item 1, strictly monotone relabelling), `ordering_compatible` (item 2), `wellfounded_at_level` (item 3) and `direct_limit_terminates` (item 4). The 2026-11-29 caveat refers to the previous target `degLex_wellFounded`." },
    { kind: "refined-framing", date: "2026-12-07", body: "Items 2 and 4 narrowed to what is proved (owner: \"Fix all as proposed\", 2026-12-07): compatibility is stated for monomials, and the direct-limit clause is stated for the union of the tower, whose elements are linear combinations of words, rather than for $\\varinjlim \\mathrm{End}(A_n)$. The previous item 2 read: \"If $a \\prec_{n+1} b$, then $c \\cdot a \\prec_{n+1} c \\cdot b$ and $a \\cdot d \\prec_{n+1} b \\cdot d$ for all $c, d \\in A_{n+1}$.\" The previous item 4 read: \"The direct limit algebra $\\mathcal{A}_\\infty = \\varinjlim \\mathrm{End}(A_n)$ carries a filtered admissible ordering $\\prec_\\infty = \\bigcup_n \\prec_n$. Every element $a \\in \\mathcal{A}_\\infty$ has a well-defined leading monomial $\\mathrm{LM}(a)$ with respect to $\\prec_\\infty$. The Gröbner--Shirshov reduction algorithm terminates on every element of $\\mathcal{A}_\\infty$ that belongs to a finite level $A_n$.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `degLex_wellFounded` proves that the degree-lexicographic order on words in $n$ letters is well-founded (item 3); the extension along the jet prolongation (item 1), compatibility with multiplication (item 2), and the filtered ordering on the direct limit (item 4) are not formalised by it." },
  ],
  label: "prop:ordering-jet-compatibility",
  lean: { ref: "qou:QOU.Torsion.ordering_jet_compatibility_items" },
  title:
    "The admissible ordering extends through the jet tower",
  tags: [
    "ordering",
    "jet-tower",
    "direct-limit",
    "admissible-system",
    "groebner",
    "time",
  ],
  uses: [
    "def:direct-limit-algebra",
    "def:jet-stratified-reduction",
  ],
});
