import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-trace-habiro-mittag-leffler",
  title: "Two exact expansions of a Markov trace agree: cyclotomic and partial-fraction",
  lean: { ref: "qou:QOU.MassTheory.MarkovTracePoleStructure.habiro_residue_sum_equivalence" },
  uses: ["prop:gb-residue-spectral-sum"],
  cites: ["habiro2004", "jones1987"],
  tags: ["habiro-ring", "cyclotomic-completion", "markov-trace", "residue", "ring-first"],
  proofs: ["prf:markov-trace-habiro-mittag-leffler"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-29",
      body: "Moved to Volume I from the statement and proof of `prop:habiro-residue-sum-equivalence`, which now applies it to the light atomic braids (owner plan DR-3662, issue #21446, step 5; owner card \"All five\", 2026-12-29). Lean: `habiro_residue_sum_equivalence` in QOU/MassTheory/MarkovTracePoleStructure.lean (`markovTrace_cleared`, `habiro_expansion`, `partialFraction_int`), sorry-free, over any commutative ring with u and u^4+1 units. No Lean change.",
    },
  ],
});
