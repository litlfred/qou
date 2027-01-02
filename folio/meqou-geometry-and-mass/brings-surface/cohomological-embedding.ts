import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain: (iv) is now derived in Lean (`genus_four_forced`: the admissibility hypotheses give $g = 4$; `embeddable_at_four_iff`: the six knots are exactly those admitted at genus $4$ among all coprime $2 \\le r < s$), and (ii) has its monotonicity (`fiber_degree_monotone`). lean.ref names the bundle `cohomological_embedding_statement`; the old ref fixed the genus by construction. The knot-basis sentence and the Hodge display move to `rem:cohomological-embedding-hodge` (rule 3)." },
    { kind: "note", date: "2026-12-04", body: "Owner card (2026-12-04): part (iii) restated as the proved rank bound. The six torus-knot evaluations on the irreducibles of $H_2(q) \\oplus H_3(q)$ form a block matrix of rank at most $4$, so they do not span the five irreducibles. The former Lean field `spanning_rank := 5` (set by `rfl`) is removed; Lean `QOU.BringsSurface.TorusEvaluationBlockRank.rank_le_four_of_support`. Bean qou-yd0p." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-12-04", body: "Item (iii) corrected: it previously claimed completeness, which is false. Lean: QOU.BringsSurface.TorusEvaluationBlockRank (moved from prose)." },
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
  lean: { ref: "qou:QOU.Archimedean.cohomological_embedding_statement",
    validation: "not_checked",
  },
  uses: ["rem:fivefold-symmetry", "prop:torus-knot-generators"],
  examples: ["rem:fivefold-symmetry"],
});
