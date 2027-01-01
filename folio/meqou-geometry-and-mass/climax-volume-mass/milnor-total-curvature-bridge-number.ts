import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:milnor-total-curvature-bridge-number",
  title: "Milnor's theorem: infimal total curvature of a tame link equals $2\\pi$ times its bridge number",
  lean: {
    ref: "qou:QOU.Transcendental.Knot.MilnorSmooth.milnor_bridge_three",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:milnor-total-curvature-bridge-number"],
  cites: ["milnor1950"],
  tags: ["total-curvature", "bridge-number", "fary-milnor", "knot-theory"],
});
