import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-braids-under-the-markov-moves",
  of: "prop:closed-braids-under-the-markov-moves",
  title: "Proof: Markov moves do not change the closed braid",
  uses: ["prop:closed-braids-under-the-markov-moves"],
  lean: { ref: "qou:PLDiagram.reidemeisterEquiv_of_markovEquiv" },
});
