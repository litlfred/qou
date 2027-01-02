import { proof } from "../../schema/builders";

export default proof({
  sketch: false,
  label: "prf:jones-from-cup-and-cap",
  of: "thm:jones-from-cup-and-cap",
  title: "Proof that a cup and a cap give the Markov trace and the Jones polynomial",
  uses: ["thm:jones-from-cup-and-cap", "def:snake-identity", "prop:tl-relations-from-self-dual-strand"],
  cites: ["jones1987"],
  lean: { ref: "qou:QOU.BraidsAndKnots.CupCapJones.cup_cap_jones" },
});
