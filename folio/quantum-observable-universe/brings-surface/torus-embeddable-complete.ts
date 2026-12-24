import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "torus_embeddable_iff proves both directions, with embeddability in $\\Sigma_4$ formalised as the genus bound $g(T_{m,n}) \\le 4$ (torusKnotEmbeddable); that the genus bound is the right embedding criterion is the modelling choice of prop:torus-knot-generators, not a theorem about $\\Sigma_4$." },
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
  lean: { ref: "qou:QOU.Archimedean.torus_embeddable_iff",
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
  proofs: ["prf:torus-embeddable-complete"],
});
