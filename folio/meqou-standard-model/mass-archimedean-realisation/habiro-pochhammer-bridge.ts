import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-pochhammer-bridge",
  title:
    "Habiro–Markov bridge via Pochhammer factorisation",
  lean: {
    ref: "qou:QOU.BraidKnot.habiro_pochhammer_bridge_complete",
    validation: "leanok",
  },
  uses: [
    "prop:habiro-precision-ladder-equivalence",
    "meqou-foundations:thm:markov-trace-ring-level",
    "meqou-geometry-and-mass:def:habiro-ring",
  ],
  cites: [
    "habiro2000",
    "jones1987",
  ],
  tags: [
    "habiro-ring",
    "pochhammer",
    "normalization-bridge",
    "1ppQ",
  ],
});
