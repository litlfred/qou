import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:milnor-total-curvature-bridge-number",
  renamedFrom: ["prop:milnor-total-curvature-bridge"],
  title: "Milnor's theorem: the least total curvature in an isotopy class is $2\\pi$ times the bridge number",
  tracking: ["qou-63xn"],
  lean: { ref: "qou:QOU.Transcendental.Knot.MilnorSmooth.milnor_bridge_three", validation: "leanok" },
  uses: [],
  proofs: ["prf:milnor-total-curvature-bridge-number"],
  cites: ["milnor1950"],
  tags: ["total-curvature", "bridge-number", "fary-milnor", "classical", "knot-theory"],
});
