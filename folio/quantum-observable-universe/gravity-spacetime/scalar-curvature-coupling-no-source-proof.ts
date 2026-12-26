import { proof } from "../../schema/builders";

export default proof({
  label: "prf:scalar-curvature-coupling-no-source",
  title: "Proof that a scalar coupled to the curvature cancels the Einstein tensor",
  uses: ["prop:scalar-curvature-coupling-no-source"],
});
