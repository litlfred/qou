import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rank-two-no-colour-junction",
  title: "An odd tensor power of the rank-two fibre has no K-invariant vector, so three weak strands carry no colour junction",
  lean: { ref: "qou:QOU.StandardModel.RankTwoColourJunction.no_K_invariant_odd_tensor" },
  uses: ["prop:transcription-fibre-rank-two"],
  tags: ["colour", "rank-two", "trivalent-vertex", "weak-isospin"],
  proofs: ["prf:rank-two-no-colour-junction"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers RankTwoColourJunction. Commutative domain R, q a unit that is not a root of unity. Only K-invariants are used. Sorry-free, no measured value." },
  ],
});
