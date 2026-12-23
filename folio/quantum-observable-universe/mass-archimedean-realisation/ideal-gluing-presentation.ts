import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ideal-gluing-presentation",
  title:
    "The side and cycle relations present the group of an ideal gluing; Riley's representations of $4_1$ and $5_2$ are injective",
  tags: ["poincare-polyhedron", "ideal-tetrahedron", "figure-eight", "five-two", "holonomy"],
  lean: {
    ref: "qou:QOU.Archimedean.KnotComplementPoincare.ideal_gluing_presentation",
    validation: "leanok",
  },
  uses: ["prop:thurston-volume-additivity"],
  proofs: ["prf:ideal-gluing-presentation"],
  cites: ["ratcliffe", "riley1972"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean, no hypothesis left: local step `QOU.Core.EdgeLoopFree.eq_of_activeRel` (any group), cocycle step `MathlibExt` `exists_label_of_cocycle`, item 1 `placed_presentation` and `placed_presentation_injective`, items 2 and 3 `rileyHolonomy₄₁_injective_free`, `rileyHolonomy₅₂_injective_free` on the words of `QOU.Core.RileyGluingPresentation`. Tracking: bean qou-idglpres0z2l.",
    },
  ],
});
