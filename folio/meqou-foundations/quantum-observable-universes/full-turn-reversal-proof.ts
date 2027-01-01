import { proof } from "../../schema/builders";

export default proof({
  label: "prf:full-turn-reversal",
  title: "Proof that word reversal fixes a full turn and the mirror inverts it",
  lean: { ref: "qou:QOU.BraidsAndKnots.FullTurnReversal.reversal_and_mirror_of_turns" },
  uses: ["lem:full-turn-reversal", "def:braid-group"],
  cites: ["garside1969", "kassel2008"],
});
