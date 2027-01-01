import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fivetwo-cubic-field",
  renamedFrom: ["meqou-annexes:prf:fivetwo-cubic-field"],
  title: "Proof of the arithmetic of the $5_2$ cubic field",
  of: "prop:fivetwo-cubic-field",
  uses: ["prop:fivetwo-cubic-field", "prop:fivetwo-trace-field"],
});
