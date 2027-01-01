import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-constants-from-index",
  renamedFrom: ["meqou-annexes:prf:fivetwo-constants-from-index"],
  of: "prop:fivetwo-constants-from-index",
  title: "Proof: The $5_2$ Stokes constants 4 and 3 from the tetrahedron index",
  uses: ["prop:fivetwo-constants-from-index"],
  lean: { ref: "qou:QOU.QBeta.FiveTwoIndex.stokes52_matches_S0px52" },
});
