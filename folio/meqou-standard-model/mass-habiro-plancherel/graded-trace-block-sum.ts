import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:graded-trace-block-sum",
  title: "The graded Markov trace on the energy blocks",
  lean: {
    ref: "qou:QOU.HeckeTL.BlockEnergyLevel.graded_trace_block_sum",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:block-energy-graded-markov-trace", 
    "def:confinement-level",
    "meqou-foundations:thm:markov-trace-ring-level",
  ],
  tags: ["gs-filtration", "graded-trace", "markov-trace", "wedderburn-block", "confinement-level"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Replaces conj:gs-graded-markov-trace-existence (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb). With the confinement level read from the block terms of the trace, the graded trace at index ℓ is the part of the trace carried by the blocks of energy index ℓ, and its existence, the sum rule and the vanishing above the level are proved. The descent of the trace to the quotients of a descending filtration is the separate prop:graded-markov-trace-from-gs-filtration. The old block is in the Recycle Bin (fsh-guts retired-blocks/mass-habiro-plancherel/2026-12-24-gs-trace-conjectures)." },
    { kind: "note", date: "2026-12-24", body: "Lean: `graded_trace_block_sum`, with `sum_gradedTrace` and `gradedTrace_eq_zero`, in `HeckeTemperleyLieb/BlockEnergyLevel.lean`, over any commutative ring." },
  ],
});
