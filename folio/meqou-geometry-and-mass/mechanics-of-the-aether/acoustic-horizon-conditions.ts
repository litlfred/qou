import { remark } from "../../schema/builders";

export default remark({
  label: "rem:acoustic-horizon-conditions",
  renamedFrom: ["prop:acoustic-horizon-conditions"],
  lean: { ref: "qou:QOU.FluidDynamics.acoustic_horizon_conditions", validation: "not_checked" },
  title: "Acoustic horizon formation and gravitational emergence",
  uses: ["def:q-navier-stokes", "meqou-foundations:rem:gr-aether-geometry"],
  tags: ["acoustic-metric", "horizon", "analogue-gravity", "black-hole", "hawking"],
});
