import { remark } from "../../schema/builders";

export default remark({
  interprets: "cor:braid-rest-energy",
  label: "rem:mass-energy-equivalence-interpretation",
  title:
    "Legendre origin, boost-inertia hypothesis, and regime behaviour",
  uses: [
    "meqou-foundations:prop:mass-energy",
    "cor:braid-rest-energy",
    "meqou-geometry-and-mass:def:mass-identity-C",
    "rem:mass-energy-electron-check",
    "rem:mass-energy-pair-creation",
  ],
  authorNotes: [],
  foreshadows: [
    "rem:mass-energy-electron-check",
    "rem:mass-energy-pair-creation",
  ],
  cites: ["yekutieli2015"],
});
