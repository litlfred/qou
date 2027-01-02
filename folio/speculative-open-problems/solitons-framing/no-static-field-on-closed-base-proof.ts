import { proof } from "../../schema/builders";

export default proof({
  label: "prf:no-static-field-on-closed-base",
  title: "Proof that static self-dual fields are flat",
  uses: ["prop:no-static-field-on-closed-base"],
});
