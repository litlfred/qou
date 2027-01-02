import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fano-symmetries-lift-to-octonions",
  of: "prop:fano-symmetries-lift-to-octonions",
  title: "Proof that the symmetries of the Fano plane lift with signs",
  uses: ["prop:fano-symmetries-lift-to-octonions"],
  lean: { ref: "qou:QOU.EightfoldWay.FanoOctonionLift.fano_symmetries_lift" },
});
