import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-eigenbasis-detection",
  of: "prop:knot-eigenbasis-detection",
  title: "Proof that every summand is detected by a knotted closure",
  uses: ["prop:knot-eigenbasis-detection", "prop:knot-eigenbasis-complete"],
  cites: ["jones1987", "rolfsen", "lickorish1997"],
  lean: { ref: "qou:QOU.BraidsAndKnots.KnotClosureDetection.exists_odd_powers_ne_zero" },
});
