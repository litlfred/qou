import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gs-graded-markov-trace-existence",
  title: "Proof of the existence of the graded Markov trace",
  uses: ["prop:gs-graded-markov-trace-existence", "thm:markov-trace-ring-level"],
  cites: ["geckpfeiffer2000"],
});
