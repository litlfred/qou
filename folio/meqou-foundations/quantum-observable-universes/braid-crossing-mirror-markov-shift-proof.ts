import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-crossing-mirror-markov-shift",
  title: "Proof of prop:braid-crossing-mirror-markov-shift",
  proves: "prop:braid-crossing-mirror-markov-shift",
  tags: ["braid-group", "crossing-mirror", "writhe-character", "markov-trace", "bar-involution"],
  lean: { ref: "qou:QOU.BraidsAndKnots.p_from_braid_mirror_package", validation: "leanok" },
  cites: ["jones1987", "kassel1995"],
  uses: ["prop:braid-crossing-mirror-markov-shift"],
});
