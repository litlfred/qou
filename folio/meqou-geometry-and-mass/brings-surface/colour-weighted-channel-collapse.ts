import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-weighted-channel-collapse",
  title: "A colour-weighted crossing collapses to one Hecke parameter",
  uses: ["meqou-foundations:def:hecke-normal-form"],
  proofs: ["prf:colour-weighted-channel-collapse"],
  lean: { ref: "qou:QOU.BraidsAndKnots.ColourWeightedChannelCollapse.colour_weighted_collapse" },
  tags: ["color-tube", "channel-assignment", "inter-nucleon", "hecke-algebra", "bar-involution"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidsAndKnots.ColourWeightedChannelCollapse.colour_weighted_collapse. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    { kind: "status", date: "2026-12-15", body: "Braid side of conj:inter-nucleon-channel-color-tube, split out by the braid-pullback series (brief I; owner \"work newly tractable\", 2026-12-15). Lean QOU/BraidsAndKnots/ColourWeightedChannelCollapse.lean: `colourWeighted_eq` (1), `two_smul_colourWeighted` (2), `colourWeighted_sub_swap` (3), `colourWeighted_comm` (4), `colourWeighted_single` (the three production crossings). Over any commutative ring, no fractions; axioms propext, Classical.choice, Quot.sound." },
  ],
});
