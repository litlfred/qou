import { proof } from "../../schema/builders";

export default proof({
  label: "prf:variational-equations",
  title: "Proof of Variational equations of the categorical action",
  uses: ["prop:variational-equations", "prop:palatini-trace-reversal", "prop:positive-definite-dagger"],
});
