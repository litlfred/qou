import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observability-q-independent",
  renamedFrom: ["rem:observability-q-independent-sketch"],
  title: "Proof that observability is independent of the aether section",
  uses: ["prop:observability-q-independent"],
});
