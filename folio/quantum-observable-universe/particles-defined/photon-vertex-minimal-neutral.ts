import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:photon-vertex-minimal-neutral",
  title: "The photon vertex is the shortest neutral word, and the two-photon factorisation of the vertex cube fixes the weights",
  lean: { ref: "qou:QOU.PhotonSupportAndMinimalNeutral.neutral_two_letter" },
  uses: ["def:photon", "prop:photon-vertex-class", "prop:photon-pair-cubic", "prop:two-photon-exponent-three", "prop:borromean-photon-factorisations"],
  tags: ["photon", "u1-neutral", "vertex", "named-choice"],
  proofs: ["prf:photon-vertex-minimal-neutral"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster B). Covers PhotonSupportAndMinimalNeutral and PhotonSupportFromVertex (attack on N1, N2). Commutative ring; the weight statement needs a domain. Sorry-free." },
  ],
});
