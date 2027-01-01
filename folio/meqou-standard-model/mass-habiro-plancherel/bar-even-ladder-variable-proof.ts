import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-even-ladder-variable",
  title: "Proof that bar-evenness is detected by the variable $q\\,u$",
  uses: ["prop:bar-even-ladder-variable"],
});
