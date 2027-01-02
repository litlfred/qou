import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-normal-form",
  title: "Proof of the normal form of a trace",
  uses: ["prop:trace-normal-form", "prop:trace-prefix-causal-site"],
});
