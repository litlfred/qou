import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-apply-transfer",
  title: "Proof of Bar-transfer principle: one-sided bounds on bar-invariant properties extend for free",
  uses: ["prop:bar-apply-transfer", "prop:bar-t-duality-aether"],
});
