import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration electroweak_triplet_bring_embedding derives the canonical genera from the braid: the Euler characteristic of Seifert's algorithm surface ($2$ discs, $2k$ bands) and the number of closure components (cycles of the braid permutation). The minimality of the canonical surface is proved in prop:positive-braid-genus. The co-embedding in Bring's genus-4 fibre (prop:torus-embeddable-complete) and the Hoefsmit orthogonality (thm:hoefsmit-ew-cell-content) are consequences of other results, not formalised here." },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): closureComponents_even, isSeifertGenus_iff, isSeifertGenus_strictMono, ew_enumeration, electroweak_triplet_bring_embedding (lines 7-11)" },
  ],
  label: "prop:electroweak-triplet-bring-embedding",
  title:
    "The even-twist triplet $T(2,4), T(2,6), T(2,8)$ has canonical Seifert genera $1, 2, 3 \\leq g(\\Sigma_4)$",
  lean: {
    ref: "qou:QOU.ParticleInteractions.electroweak_triplet_bring_embedding",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:brings-surface",
    "meqou-geometry-and-mass:prop:torus-embeddable-complete",
    "meqou-foundations:prop:positive-braid-genus",
    "meqou-foundations:thm:hoefsmit-ew-cell-content",
  ],
  tags: [
    "electroweak",
    "torus-link",
    "seifert-genus",
    "bring-embedding",
    "provable",
  ],
});
