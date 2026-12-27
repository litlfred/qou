import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:t35-character-collapse-forces-weights",
  title: "On the three-strand Hecke algebra the weighted character sum of the torus word T(3,5) equals q to the 10 minus q to the minus 10 only for the weights 1, 0, minus 1",
  lean: { ref: "qou:QOU.AlphaEM.T35Linchpin.t35_weights_unique" },
  uses: ["conj:em-coupling-bring-zero-mode"],
  tags: ["torus-knot", "hecke-algebra", "character", "alpha-em"],
  proofs: ["prf:t35-character-collapse-forces-weights"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers T35TenLinchpinFromH3 (namespace QOU.AlphaEM.T35Linchpin). Commutative ring with q a unit; the weight statement over Q. . Sorry-free, no measured value." },
  ],
});
