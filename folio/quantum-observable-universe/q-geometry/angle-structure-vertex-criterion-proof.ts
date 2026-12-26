import { proof } from "../../schema/builders";

export default proof({
  label: "prf:angle-structure-vertex-criterion",
  title: "Proof: the vertex criterion for edge angles",
  uses: ["prop:angle-structure-vertex-criterion", "prop:ordered-ring-farkas"],
});
