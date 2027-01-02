import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-affine-convergence",
  proves: "thm:q-affine-convergence",
  uses: ["prop:q-affine-bounded-window", "prop:q-affine-syracuse-lift"],
});
