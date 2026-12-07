import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-lagrangian-exists",
  title: "Proof of existence of the categorical Lagrangian",
  uses: ["prop:categorical-lagrangian-exists", "prop:categorical-dirac-operator-exists", "def:categorical-lagrangian"],
});
