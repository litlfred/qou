import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Owner card (2026-12-04): part (iii) restated as the proved rank bound. The six torus-knot evaluations on the irreducibles of $H_2(q) \\oplus H_3(q)$ form a block matrix of rank at most $4$, so they do not span the five irreducibles. The former Lean field `spanning_rank := 5` (set by `rfl`) is removed; Lean `QOU.BringsSurface.TorusEvaluationBlockRank.rank_le_four_of_support`. Bean qou-yd0p." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:cohomological-embedding",
  title:
    "Cohomological embedding: the Seifert-genus criterion forces genus $4$",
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
  // `cohomological_embedding_forced` derives g = 4, χ = −6 and the six-knot list
  // (`embeddable_genus_four_iff`) from the hypotheses of (iv), and carries the
  // rank bound (iii). Items (i), (ii) are definitions (`embeddable`, k_max).
  lean: { ref: "qou:QOU.Archimedean.cohomological_embedding_forced",
    validation: "not_checked",
  },
  uses: ["rem:fivefold-symmetry"],
  examples: ["rem:fivefold-symmetry"],
});
