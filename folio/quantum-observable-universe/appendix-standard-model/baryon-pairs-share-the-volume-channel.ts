import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:baryon-pairs-share-the-volume-channel",
  title: "In a torsion-free three-strand state, the antisymmetric channel on one adjacent pair forces it on every pair, and mixed channels need the quantum integer two to be a torsion element",
  lean: { ref: "qou:QOU.StandardModel.MatterPairChannelClasses.baryon_pairs_forced" },
  uses: ["prop:hecke-sign-channel-is-fermi"],
  tags: ["hecke-algebra", "baryon", "pair-channel", "antisymmetriser"],
  proofs: ["prf:baryon-pairs-share-the-volume-channel"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers MatterPairChannelClasses. Commutative ring, any module. . Sorry-free, no measured value." },
  ],
});
