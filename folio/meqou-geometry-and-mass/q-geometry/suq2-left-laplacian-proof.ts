import { proof } from "../../schema/builders";

export default proof({
  label: "prf:suq2-left-laplacian",
  title: "Proof that no left-linear Laplacian works",
  uses: ["prop:suq2-left-laplacian", "prop:podles-spinor-curvature-trace", "prop:suq2-weitzenbock"],
});
