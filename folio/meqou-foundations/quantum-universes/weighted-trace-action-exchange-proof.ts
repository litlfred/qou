import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weighted-trace-action-exchange",
  renamedFrom: ["prf:exchange-from-trace-action"],
  title: "Proof: quadratic exchange in a weighted trace action",
  uses: ["prop:weighted-trace-action-exchange"],
});
