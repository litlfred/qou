import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:genus-four-large-actions",
  title: "Branching data of order at least 120 in genus four",
  lean: { ref: "qou:QOU.BringsSurface.HurwitzTriangleStatements.genus_four_large_action_statement" },
  uses: ["prop:triangle-signature-defect", "prop:hurwitz-bound-combinatorial-surface"],
  cites: ["kimura2003", "macbeath1961"],
  tags: ["brings-surface", "hurwitz-bound", "riemann-hurwitz", "triangle-group", "symmetric-group", "signature"],
  proofs: ["prf:genus-four-large-actions"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free: `QOU/BringsSurface/HurwitzBoundAndTriangleGroups.lean` (`BranchedRH`, `genus_four_branchedRH_ge_120_classification`, `VonDyckGroup`, `vonDyck245ToS5_surjective`, `vonDyck_237_hom_commGroup_trivial`, `genus_four_no_hurwitz_group_and_bring_120`), with `bring_surface` and `bring_bary_euler_and_genus` from `EquivariantSurfaceAndBranchedPullback.lean`; bundled as `genus_four_large_action_statement` in `HurwitzTriangleStatements.lean`. The maximum is proved for every compact Riemann surface of genus 4: `RiemannSurfaceField.card_biholo_genus_four` (at most 120 biholomorphic maps; 120 exactly for Bring's curve, with group S5), from `card_le_of_genus_four` for function fields.",
    },
  ],
});
