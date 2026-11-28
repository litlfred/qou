import { proof } from "../../schema/builders";

export default proof({
  label: "prf:generation-completeness",
  title: "Proof of Generation completeness: all embeddable knots are reachable",
  uses: ["thm:generation-completeness"],
});
