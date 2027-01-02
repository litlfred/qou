import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:live-blocks-audible",
  title: "The live blocks are the audible blocks",
  lean: { ref: "qou:QOU.LiveBlocksAudible.live_blocks_audible" },
  uses: ["def:confined-particle", "prop:gamma-gamma-endpoint-selection", "prop:photons-cannot-hear-tl-kernel", "meqou-foundations:thm:jones-markov-trace"],
  cites: ["wenzl1988", "goodman-delaharpe-jones1989"],
  tags: ["markov-trace", "wedderburn-blocks", "confinement", "ilp", "isospectral", "vacuum-ring", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.LiveBlocksAudible.live_blocks_audible. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    {
      kind: "note",
      date: "2026-12-14",
      body: "Step 5 of the drum restatement (owner, 2026-12-14: \"Add proposition. The ILP I was talking about was for the solving the gamma gamma interaction. It's used a bunch of places\"). Lean `QOU.LiveBlocksAudible` over any commutative ring, abstract central orthogonal idempotents and additive block characters, no matrices: `trace_block`, `silent_block_inaudible`, `live_block_audible`, `radical_iff_live_blocks_vanish`, `live_character_mod_radical`. The Wedderburn form of the Markov trace and non-degeneracy of the block characters are cited, not proved here.",
    },
    { kind: "status", date: "2026-12-22", body: "The block decomposition of the Markov trace, the weights (unit for at most two rows, zero otherwise) and the radical are proved for every number of strands in `QOU.SchurWeyl.JonesMarkovTrace.jones_markov_trace`. This replaces the 2026-12-14 note that the Lean statement was pending." },
  ],
});
