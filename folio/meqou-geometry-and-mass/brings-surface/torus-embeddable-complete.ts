import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "torus_embeddable_iff proves both directions, with embeddability in $\\Sigma_4$ formalised as the genus bound $g(T_{m,n}) \\le 4$ (torusKnotEmbeddable); that the genus bound decides whether a Seifert surface of smallest genus embeds in $\\Sigma_4$ is prop:torus-knot-generators (since 2027-01-01)." },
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
    "meqou-standard-model:rem:archimedean-chirality",
    "rem:light-cone-affine",
    "rem:chirality-trefoil",
    "meqou-empirics:rem:linking-relations-table",
    "meqou-empirics:rem:chirality-trefoil-electron-positron",
    "meqou-standard-model:rem:unmapped-torus-knots",
    "meqou-standard-model:rem:force-knot-identification",
    "meqou-empirics:rem:diophantine-valley",
    "ex:archimedean-yekutieli",
  ],
  proofs: ["prf:torus-embeddable-complete"],
});
