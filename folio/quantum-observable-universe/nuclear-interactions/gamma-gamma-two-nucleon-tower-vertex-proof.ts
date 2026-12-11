import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gamma-gamma-two-nucleon-tower-vertex",
  title:
    "Proof of linking-neutral chiral-vertex reduction, staircase telescoping, and $H_{12} \\to H_6 \\to H_3$ Ocneanu factorisation",
  of: "prop:gamma-gamma-two-nucleon-tower-vertex",
  uses: ["prop:gamma-gamma-two-nucleon-tower-vertex"],
  tags: [
    "pair-production",
    "two-photon",
    "hecke-tower",
    "ocneanu-trace",
  ],
});
