import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-eigenbasis-detection",
  of: "prop:knot-eigenbasis-detection",
  title: "Proof that every summand is detected by a knotted closure",
  uses: ["prop:knot-eigenbasis-detection", "prop:knot-eigenbasis-complete"],
  cites: ["jones1987", "rolfsen", "lickorish1997"],
  lean: { ref: "qou:QOU.BraidsAndKnots.KnotClosureDetection.exists_odd_powers_ne_zero" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: (In the Lean the generators are numbered from $0$, so $\\sigma_i$ here is $s_{i-1}$ there and the number of generators is $N = n - 1$.)" },
  ],
});
