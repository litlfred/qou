import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-top-window-tangent-numbers",
  title: "Proof: the top-window cumulant sum is a tangent number",
  uses: ["prop:markov-trace-top-window-tangent-numbers", "prop:markov-trace-cumulants-eventually-affine"],
});
