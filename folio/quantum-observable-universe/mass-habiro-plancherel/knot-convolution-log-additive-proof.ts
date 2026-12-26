import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-convolution-log-additive",
  title: "Proof: unipotent knot convolution operators, logarithm and exponential",
  uses: ["prop:knot-convolution-log-additive", "prop:gm-formal-logarithm", "prop:gm-formal-exponential"],
});
