import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mtower-markov-moves",
  of: "prop:mtower-markov-moves",
  title: "Proof of the Markov-move statement",
  lean: { ref: "qou:QOU.MassTheory.Backing.MtowerMarkovMoves.mtower_markov_moves_slot_ratios" },
  uses: ["prop:mtower-markov-moves"],
});
