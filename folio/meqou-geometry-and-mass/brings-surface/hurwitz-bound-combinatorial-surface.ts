import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hurwitz-bound-combinatorial-surface",
  title: "Hurwitz's bound 84(g − 1) on combinatorial surfaces",
  lean: { ref: "qou:QOU.BringsSurface.HurwitzTriangleStatements.hurwitz_bound_statement" },
  uses: ["prop:triangle-signature-defect"],
  cites: ["hurwitz1892", "farkas-kra1992"],
  tags: ["brings-surface", "hurwitz-bound", "riemann-hurwitz", "combinatorial-map", "automorphism-group"],
  proofs: ["prf:hurwitz-bound-combinatorial-surface"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free: `QOU/BringsSurface/HurwitzBoundAndTriangleGroups.lean` (`exists_branchedRH_of_orientable_surface`, `non_triangle_card_le_12_mul_genus_sub_one`, `triangle_branchedRH_defect_eq`, `branchedRH_card_le_84_mul_genus_sub_one`, `branchedRH_card_le_40_of_three_not_mem`, `hurwitz_card_le_84_mul_genus_sub_one`, `surface_card_le_40_mul_genus_sub_one_of_no_order_three_vertex`), with the barycentric subdivision from `EquivariantSurfaceAndBranchedPullback.lean`; bundled as `hurwitz_bound_statement` in `HurwitzTriangleStatements.lean`. The Lean works with combinatorial surfaces; the passage from a compact Riemann surface and its conformal automorphisms to such a surface is not formalised.",
    },
  ],
});
