import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Corrected per owner card 2026-12-26 13:15Z (option A, broad meaning): recursion had an extra +c_n, closed form had the wrong sign from n = 3, d_n formula was spurious." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:chebyshev-torus-coefficients",
  defines: ["chebyshev-torus-coefficients"],
  title: "Chebyshev crossing coefficients of $T_{2,n}$",
  uses: ["meqou-foundations:def:hecke-chebyshev-crossing-coefficients"],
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
