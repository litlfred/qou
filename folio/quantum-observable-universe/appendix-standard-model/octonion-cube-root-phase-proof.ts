import { proof } from "../../schema/builders";

export default proof({
  label: "prf:octonion-cube-root-phase",
  of: "prop:octonion-cube-root-phase",
  title: "Proof of a complex structure gives a central cube root of unity once the square root of three is adjoined, and none over the rationals",
  lean: { ref: "qou:QOU.StandardModel.OctonionCubeRootPhase.no_rational_cubeRoot_phase" },
  uses: ["prop:octonion-cube-root-phase"],
});
