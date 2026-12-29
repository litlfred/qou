import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:type-b-folding-cpt",
  title:
    "Type-B Coxeter folding realises CPT via Hecke-algebra $\\mathbb{Z}/2$ fixed points",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.TypeBFoldingCpt",
    validation: "not_checked",
  },
  uses: [
    "prop:diagram-fold-fixed-subgroup",
    "prop:type-b-folding-half-twist",
    "prop:cpt-d6-d7-d8-closure",
    "conj:c-from-color-flavor-swap",
    "prop:p-from-braid-mirror",
    "prop:t-from-trace-cyclicity",
    "rem:breit-wheeler-vertex",
  ],
  cites: [
    "kashiwara1991",
    "khovanovlauda2009",
    "brundankleshchev2009",
    "lecouvey2007",
    "geck-lambropoulou-2004",
    "lusztig2003",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Bean qou-lodm: `TypeBFoldingCpt` has an instance, `TypeBFold.instTypeBFoldingCpt`: type A_{n-1}, any nonzero commutative ring, any h in T_i T_i = h T_i + 1, any n. The general fold is in `HeckeTemperleyLieb/DiagramFold.lean`: any Coxeter system, any symmetry of its diagram, unequal parameters; it permutes the basis T_w (`fold_Tw`), and an element is fixed exactly when its coordinates are constant on orbits (`fold_eq_self_iff`). The class does not state the C·P·T reading, so the block stays a conjecture.",
    },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Restated (owner card \"All six as proposed\", 2026-12-15; issue #14952): the type-B claim is now at the level of Coxeter groups only. The fixed algebra of θ is not the type-B Hecke algebra: θ permutes the T_w basis, so dim H_n(q)^θ = (n! + |C(w₀)|)/2 (4, 16, 64 for n = 3, 4, 5) against |W(B_⌊n/2⌋)| = 2, 8, 8. Proved and added: θ is conjugation by the half twist, so stable matter is the centraliser of Δ_n (prop:type-b-folding-half-twist). The C·P·T reading stays the conjecture. Superseded wording in fsh-guts retired-content/2026-12-15-t2-restatements/.",
    },
    {
      kind: "note",
      date: "2026-11-15",
      body: "Scope at fixed q (owner decision D-H5 = D, relayed 2026-11-15; bean qou-hlx7). Lean, `QOU/QuarkState/HelicityCommonSource.lean`: Klein four-group `flip_flip`, `swap_swap`, `flip_neg`, `flip_swap`, `neg_hecke`; profiles `flip_Pp`, `swap_Pp`, `neg_Pp`, `electronTimeReversed_ne_electron` (named `positron_ne_electron` until 2026-12-05), `swap_electron`, `neg_electron`; non-linearity `no_linear_flip`, `no_linear_neg`. That q -> 1/q has no field automorphism of the reals behind it is a standard fact, not formalised. The conjecture's kind is unchanged.",
    },
  ],
  tags: [
    "type-b-folding",
    "duality-d22",
    "symmetric-crystal",
    "cpt",
    "matter-antimatter",
    "claude-md-7b",
    "axiom-class",
    "open-problem",
    "conditional-on-class",
  ],
});
