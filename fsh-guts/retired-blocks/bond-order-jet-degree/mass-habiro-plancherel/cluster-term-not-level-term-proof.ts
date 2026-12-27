import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cluster-term-not-level-term",
  of: "prop:cluster-term-not-level-term",
  title: "Proof that the cluster terms are not traces on confinement levels",
  uses: ["prop:cluster-term-not-level-term", "thm:jones-markov-trace"],
});
