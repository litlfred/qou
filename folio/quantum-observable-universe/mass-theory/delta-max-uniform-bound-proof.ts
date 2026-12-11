import { proof } from "../../schema/builders";

export default proof({
  label: "prf:delta-max-uniform-bound",
  title: "Proof of the uniform bound on the per-level jet residual",
  uses: ["prop:delta-max-uniform-bound", "prop:jet-tower-convergence"],
});
