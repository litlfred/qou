import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxs. Lean: QOU/BraidsAndKnots/GenBraid/TorusKnotCount.lean, for knots in three-space and every genus bound N: the list of torus knots of genus at most N is finite, its members are pairwise different, and for N = 4 there are seven. The word embeds is defined on the page by the genus bound." },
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
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.torus_knots_genus_le_four", },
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
