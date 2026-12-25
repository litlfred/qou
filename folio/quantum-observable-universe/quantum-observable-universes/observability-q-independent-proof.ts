import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observability-q-independent",
  of: "prop:observability-q-independent",
  renamedFrom: ["prf:observability-q-independent-sketch", "rem:observability-q-independent-sketch"],
  title: "Proof that observability is independent of the aether section",
  uses: ["prop:observability-q-independent"],
});
