import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:georgi-jarlskog-texture-exactness",
  title: "In the Georgi-Jarlskog texture the product relation is exact while an exact factor of three between the heavier eigenvalues forces a massless lightest one",
  lean: { ref: "qou:QOU.StandardModel.GeorgiJarlskogTextureExact.gj_exact_ratio_forces_massless" },
  uses: ["prop:heavy-quark-pendleton-ross-georgi-jarlskog"],
  cites: ["georgi-jarlskog1979"],
  tags: ["georgi-jarlskog", "flavour-texture", "mass-matrix", "exactness"],
  proofs: ["prf:georgi-jarlskog-texture-exactness"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers GeorgiJarlskogTextureExact. Commutative ring; integral domain with 8 nonzero for the second part. . Sorry-free, no measured value." },
  ],
});
