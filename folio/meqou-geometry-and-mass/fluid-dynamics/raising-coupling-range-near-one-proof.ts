import { proof } from "../../schema/builders";

export default proof({
  label: "prf:raising-coupling-range-near-one",
  of: "prop:raising-coupling-range-near-one",
  title: "Proof: How far up the spectrum the raising coupling reaches as q tends to 1",
  uses: ["prop:raising-coupling-range-near-one"],
  lean: { ref: "qou:QOU.FluidDynamics.QLegendreClassical.raising_coupling_range" },
});
