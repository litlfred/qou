import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-closure-geometry",
  of: "prop:braid-closure-geometry",
  title: "Proof of the closed-braid geometry",
  uses: ["prop:braid-closure-geometry"],
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidClosure.braid_closure_geometry" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-30",
      body:
        "Lean by item: 1: `strandPerm`, `componentLengths`, `sum_componentLengths`, `lcm_componentLengths`, `period_iff` (Mathlib `Equiv.Perm.lcm_cycleType`, `Equiv.Perm.partition`); 2: `rotor_pair_dist`, `spectator_clear`; 3: `seifert_genus`; 4: `three_strand_period`, `sign_strandPerm`, `odd_word_two_components`, `nucleon_words_genus_four`.",
    },
  ],
});
