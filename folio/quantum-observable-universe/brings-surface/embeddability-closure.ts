import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:embeddability-closure",
  title: "Embeddability closure under knot-particle generation",
  tags: [
    "embeddability",
    "genus",
    "torus-knot",
    "generation",
    "descent",
    "localized-knot",
    "spectral-filter",
  ],
  lean: { ref: "qou:QOU.BringsSurface.EmbeddabilityClosure.embeddability_closure_block",
    validation: "not_checked",
  },
  uses: ["prop:torus-knot-generators"],
  proofs: ["prf:embeddability-closure"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Owner ruling 2026-12-11 (Formalise now). New Lean, sorry-free: `QOU.BringsSurface.EmbeddabilityClosure.embeddability_closure_block` in `QOU/BringsSurface/EmbeddabilityClosureBlock.lean`. The generator set is computed from the genus bound (`torus_generators_exact`: exactly six coprime pairs), produced links are an inductive closure under Hopf linking and colour-tube threading, and the genus bound on every component is proved by induction (`produced_components`); items 2 and 3 follow from the spectral-filter hypothesis for any localized-knot predicate. Cited and entering as definitions: the Seifert genera of torus knots and of the twist knots 4₁, 5₂, and that linking leaves each component's knot type unchanged. The older `QOU.Torsion.embeddability_closure` is kept.",
    },
  ],
});
