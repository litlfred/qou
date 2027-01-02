import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-branching-three-term",
  title: "Proof of branching coherence of the Markov trace via $[m+2]_q + [m]_q = [2]_q\\,[m+1]_q$",
  uses: ["prop:markov-branching-three-term"],
});
