import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:triangle-signature-defect",
  title: "Spherical, Euclidean and hyperbolic triangle signatures, and the three smallest hyperbolic defects",
  lean: { ref: "qou:QOU.BringsSurface.HurwitzTriangleStatements.triangle_defect_statement" },
  cites: ["hurwitz1892", "farkas-kra1992"],
  tags: ["brings-surface", "triangle-group", "hurwitz-bound", "signature", "riemann-hurwitz"],
  proofs: ["prf:triangle-signature-defect"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, over ℤ with no division: `QOU/BringsSurface/HurwitzBoundAndTriangleGroups.lean` (`defectNum`, `spherical_defect_iff`, `euclidean_defect_iff`, `min_hyperbolic_defect`, `second_hyperbolic_defect`, `min_non_23r_hyperbolic_defect`), bundled as `triangle_defect_statement` in `QOU/BringsSurface/HurwitzTriangleStatements.lean`.",
    },
  ],
});
