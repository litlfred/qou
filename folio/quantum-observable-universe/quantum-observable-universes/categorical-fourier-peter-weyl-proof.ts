import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-fourier-peter-weyl",
  of: "prop:categorical-fourier-peter-weyl",
  title: "Proof of the transform in components",
  uses: ["prop:categorical-fourier-peter-weyl", "prop:quantum-peter-weyl"],
});
