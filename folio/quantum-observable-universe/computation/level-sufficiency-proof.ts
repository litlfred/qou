import { proof } from "../../schema/builders";

export default proof({
  label: "prf:level-sufficiency",
  title: "Proof of level sufficiency: the Markov trace does not change when idle strands are added",
  uses: ["prop:level-sufficiency", "thm:jones-markov-trace"],
});
