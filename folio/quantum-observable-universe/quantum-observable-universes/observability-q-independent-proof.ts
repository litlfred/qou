import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observability-q-independent-sketch",
  sketch: true,
  of: "conj:observability-q-independent",
  renamedFrom: ["prf:observability-q-independent", "rem:observability-q-independent-sketch"],
  title: "Section-independence of observability",
  uses: ["conj:observability-q-independent"],
});
