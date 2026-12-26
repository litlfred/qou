import { proof } from "../../schema/builders";

export default proof({
  label: "prf:scalar-curvature-coupling-no-source",
  title: "Proof that a function coupled to the scalar curvature supplies no fibre source",
  uses: ["prop:scalar-curvature-coupling-no-source"],
});
