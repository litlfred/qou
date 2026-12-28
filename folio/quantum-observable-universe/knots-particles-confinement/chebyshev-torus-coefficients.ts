import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Formulas corrected (owner tap 2026-12-28 \"Correct page, Lean and table\"; bean qou-4jbd). The recurrence had an extra term c_n, the closed form lacked the powers of i, and the formula for d_n was false at n = 1. Lean, sorry-free: `crossingStep_iterate` (n crossings act by T(c_n, d_n)), `sigma_pow` (the power of the generator) and `cCoeff_eq_chebyshev` (the closed form).",
    },
  ],
  label: "def:chebyshev-torus-coefficients",
  defines: ["chebyshev-torus-coefficients"],
  title: "Chebyshev crossing coefficients of $T_{2,n}$",
  tags: [
    "torus-knot",
    "chebyshev",
    "transfer-matrix",
    "hecke-algebra",
    "recurrence",
  ],
  lean: {
    ref: "qou:QOU.Archimedean.chebyshevTorusCoefficients",
    validation: "not_checked",
  },
});
