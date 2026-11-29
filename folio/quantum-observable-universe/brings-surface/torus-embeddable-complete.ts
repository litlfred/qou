import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration torus_embeddable_complete proves that a coprime pair $2 \\le m < n$ with $(m-1)(n-1) \\le 8$ lies in the six-element list; the converse direction and the equivalence between embeddability in $\\Sigma_4$ and the bound $(m-1)(n-1) \\le 8$ are not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:torus-embeddable-complete",
  title:
    "Completeness of torus knots embeddable in the Bring's surface",
  tags: [
    "torus-knot",
    "embeddability",
    "genus",
    "completeness",
    "seifert-genus",
    "brings-surface",
  ],
  lean: { ref: "qou:QOU.Archimedean.torus_embeddable_complete",
    validation: "not_checked",
  },
  uses: ["thm:embeddability-closure"],
  examples: [
    "rem:archimedean-chirality",
    "rem:light-cone-affine",
    "rem:chirality-trefoil",
    "rem:linking-relations-table",
    "rem:chirality-trefoil-electron-positron",
    "rem:unmapped-torus-knots",
    "rem:force-knot-identification",
    "rem:diophantine-valley",
    "ex:archimedean-yekutieli",
  ],
});
