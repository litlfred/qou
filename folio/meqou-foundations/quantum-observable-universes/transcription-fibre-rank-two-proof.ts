import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transcription-fibre-rank-two",
  title: "Proof of fibre rank two from polynomial growth or classical specialization, and rational emergent unitarity",
  lean: { ref: "qou:MathlibExt.ExteriorSquareRank.transcription_fibre_every_item" },
  uses: [
    "prop:transcription-fibre-rank-two",
    "def:quantum-observable-universe",
    "lem:su2-emergence-dagger-unitarity",
    "conj:fibre-polynomial-growth",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Title names both routes to rank two: polynomial growth of the fibre (N46, item 3) and classical specialization (item 1). Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix C4." },
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): These two steps are checked formally by `bichon_rank_two_discriminant_identities` and `rank_two_emergent_unitarity`; items 1 and 3 are bundled in `transcription_fibre_rank_two_statement`." },
  ],
});
