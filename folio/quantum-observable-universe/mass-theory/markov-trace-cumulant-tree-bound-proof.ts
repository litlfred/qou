import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-cumulant-tree-bound",
  title: "Proof: tree-graph bound on the cumulants of the centred Temperley–Lieb generator sum",
  uses: ["prop:markov-trace-cumulant-tree-bound", "prop:markov-trace-cumulants-eventually-affine"],
});
