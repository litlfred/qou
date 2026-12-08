import { remark } from "../../schema/builders";

export default remark({
  label: "rem:observability-q-independent-sketch",
  renamedFrom: ["prf:observability-q-independent"],
  interprets: "conj:observability-q-independent",
  title: "Argument sketch for the section-independence of observability",
  uses: ["conj:observability-q-independent"],
});
