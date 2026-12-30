import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mtower-two-slot-cumulant-vanishes",
  of: "cor:mtower-two-slot-cumulant-vanishes",
  title: "Proof that the grouped two-slot cumulant vanishes",
  lean: { ref: "qou:QOU.MassTheory.Backing.MtowerMarkovMoves.two_slot_cumulant" },
  uses: [
    "cor:mtower-two-slot-cumulant-vanishes",
    "meqou-foundations:thm:markov-moves-trace-identities"
  ],
  tags: [
    "mass-tower",
    "markov-trace"
  ],
});
