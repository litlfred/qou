import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-instanton-exists",
  title: "Proof of the existence of categorical instantons",
  uses: ["prop:categorical-instanton-exists", "def:categorical-connection"],
});
