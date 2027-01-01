import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braid-crossing-mirror-markov-shift",
  renamedFrom: ["prop:p-from-braid-mirror", "conj:p-from-braid-mirror"],
  title: "Braid crossing-mirror involution, writhe character negation, and the Markov parameter-shift law",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.p_from_braid_mirror_package",
    validation: "leanok",
  },
  uses: ["def:bar-involution"],
  cites: ["kassel1995", "jones1987", "kauffman1991"],
  proofs: ["prf:braid-crossing-mirror-markov-shift"],
  tags: ["braid-group", "crossing-mirror", "writhe-character", "markov-trace", "bar-involution"],
});
