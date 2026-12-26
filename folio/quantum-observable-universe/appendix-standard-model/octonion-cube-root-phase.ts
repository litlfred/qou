import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:octonion-cube-root-phase",
  title: "A complex structure gives a central cube root of unity once the square root of three is adjoined, and none over the rationals",
  lean: { ref: "qou:QOU.StandardModel.OctonionCubeRootPhase.cubeRootPhase_cube" },
  uses: ["prop:sm-colour-product-crossing-not-hecke"],
  tags: ["octonion", "colour", "central-phase", "cube-root-of-unity"],
  proofs: ["prf:octonion-cube-root-phase"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers OctonionCubeRootPhase. Commutative ring with s^2 = 3 and 2 invertible; the obstruction is over Q. . Sorry-free, no measured value." },
  ],
});
