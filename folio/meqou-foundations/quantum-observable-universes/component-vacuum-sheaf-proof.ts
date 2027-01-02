import { proof } from "../../schema/builders";

export default proof({
  label: "prf:component-vacuum-sheaf",
  title: "Proof that chirality is chosen once for each connected component",
  uses: ["prop:component-vacuum-sheaf", "prop:causal-chirality-sheaf"],
});
