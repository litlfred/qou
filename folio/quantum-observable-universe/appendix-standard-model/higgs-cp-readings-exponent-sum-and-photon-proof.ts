import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higgs-cp-readings-exponent-sum-and-photon",
  of: "prop:higgs-cp-readings-exponent-sum-and-photon",
  title: "Proof of conjugacy to the mirror forces exponent sum zero, the CP image of the photon representative keeps its shape, and the bar even part reading separates no word",
  lean: { ref: "qou:QOU.StandardModel.HiggsCPReadings.photon_cp_det_diff" },
  uses: ["prop:higgs-cp-readings-exponent-sum-and-photon"],
});
