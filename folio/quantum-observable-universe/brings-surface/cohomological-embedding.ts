import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Owner card (2026-12-04): part (iii) restated as the proved rank bound. The six torus-knot evaluations on the irreducibles of $H_2(q) \\oplus H_3(q)$ form a block matrix of rank at most $4$, so they do not span the five irreducibles. The former Lean field `spanning_rank := 5` (set by `rfl`) is removed; Lean `QOU.BringsSurface.TorusEvaluationBlockRank.rank_le_four_of_support`. Bean qou-yd0p." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:cohomological-embedding",
  title:
    "Cohomological embedding: torus knot representations exhaust $H^1(\\Sigma_g)$",
  tags: [
    "cohomological-embedding",
    "torus-knot",
    "representation",
    "jones-polynomial",
    "genus",
    "completeness",
    "magic-numbers",
    "shell-model",
  ],
  lean: { ref: "qou:QOU.Archimedean.cohomological_embedding",
    validation: "not_checked",
  },
  uses: ["rem:fivefold-symmetry"],
  examples: ["rem:fivefold-symmetry"],
});
