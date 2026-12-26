import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ckm-mirror-is-vacuum-deck",
  title: "The CKM mirror condition is the deck q to q inverse on the rank-two vacuum algebra, and the deck does not fix the sign of the coupling",
  lean: { ref: "qou:QOU.StandardModel.CkmVacuumMirrorDeck.mirror_iff_deck" },
  uses: ["conj:ckm-hodge-dual-coupling", "prop:ckm-fibre-is-h1-multiplicity-plane"],
  tags: ["ckm", "vacuum-algebra", "deck-involution", "cp-phase"],
  proofs: ["prf:ckm-mirror-is-vacuum-deck"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers CkmVacuumMirrorDeck. Commutative ring (a domain in part 4, an ordered ring under the premise of part 3). VacuumMirrorCouplingPremise has no instance. Sorry-free, no measured value." },
  ],
});
