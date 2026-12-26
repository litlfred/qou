import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binding-per-nucleon-single-maximum",
  of: "prop:binding-per-nucleon-single-maximum",
  title: "Proof: Volume, surface and Coulomb energy give the binding per nucleon exactly one maximum",
  uses: ["prop:binding-per-nucleon-single-maximum"],
  lean: { ref: "qou:QOU.Nuclear.AlphaClusterFccSaturationAndPeak.virial_saturation_unique_peak_and_turnover" },
});
