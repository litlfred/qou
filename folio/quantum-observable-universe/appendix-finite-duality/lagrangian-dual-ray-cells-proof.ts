import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lagrangian-dual-ray-cells",
  title: "Proof: cells and monotonicity of the Lagrangian dual function along the ray to a maximiser, and two polynomial threshold bounds",
  uses: ["prop:lagrangian-dual-ray-cells", "prop:lagrangian-dual-function"],
});
