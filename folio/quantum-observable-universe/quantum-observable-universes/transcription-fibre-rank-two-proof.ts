import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transcription-fibre-rank-two",
  title: "Proof that classical specialization forces fibre rank two and rational emergent unitarity",
  uses: [
    "prop:transcription-fibre-rank-two",
    "def:quantum-observable-universe",
    "lem:su2-emergence-dagger-unitarity",
    "conj:fibre-rank-naturality",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): These two steps are checked formally by `bichon_rank_two_discriminant_identities` and `rank_two_emergent_unitarity`; items 1 and 3 are bundled in `transcription_fibre_rank_two_statement`." },
  ],
});
