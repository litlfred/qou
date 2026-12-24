import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-peter-weyl-casimir",
  of: "prop:quantum-peter-weyl-casimir",
  title: "The Casimir operator is one scalar on each spin",
  uses: ["prop:quantum-peter-weyl"],
});
