import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `electroweak_triplet_bring_embedding` proves that the genera $k-1$ at $k = 2, 3, 4$ equal $1, 2, 3$, increase strictly and are at most $4$; the genus formula $g(T(2,2k)) = k-1$ is taken as a definition, and the co-embedding in the Seifert fibre of Bring's surface and the orthogonality of the Hoefsmit idempotents are not formalised here." },
  ],
  label: "prop:electroweak-triplet-bring-embedding",
  title:
    "The even-twist triplet $T(2,4), T(2,6), T(2,8)$ co-embeds in Bring's genus-$4$ fiber",
  lean: {
    ref: "qou:QOU.ParticleInteractions.electroweak_triplet_bring_embedding",
    validation: "not_checked",
  },
  uses: [
    "def:brings-surface",
    "prop:torus-embeddable-complete",
    "thm:hoefsmit-ew-cell-content",
  ],
  tags: [
    "electroweak",
    "torus-link",
    "seifert-genus",
    "bring-embedding",
    "provable",
  ],
});
