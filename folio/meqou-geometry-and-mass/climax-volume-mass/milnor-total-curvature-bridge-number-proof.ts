import { proof } from "../../schema/builders";

export default proof({
  label: "prf:milnor-total-curvature-bridge-number",
  of: "prop:milnor-total-curvature-bridge-number",
  title: "Proof of Milnor's total-curvature and bridge-number theorem",
  uses: ["prop:milnor-total-curvature-bridge-number"],
  lean: { ref: "qou:QOU.Transcendental.Knot.MilnorSmooth.milnor_bridge_three" },
  cites: ["milnor1950"],
});
