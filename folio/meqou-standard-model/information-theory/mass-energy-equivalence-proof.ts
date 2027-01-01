import { remark } from "../../schema/builders";

export default remark({
  interprets: "cor:braid-rest-energy",
  label: "rem:mass-energy-not-crossing-energy",
  title: "Energy is not crossing energy",
  uses: ["cor:braid-rest-energy", "def:crossing-energy", "meqou-geometry-and-mass:def:mass-identity"],
  cites: ["reshetikhin1991"],
});
