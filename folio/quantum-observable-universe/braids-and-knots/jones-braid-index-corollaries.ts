import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-braid-index-corollaries",
  title: "Jones's Corollaries 9 and 11: braids of minimal strand number, and the extreme value of the trace invariant",
  lean: { ref: "qou:QOU.LinkCarrier.jones_corollary_9",
    validation: "not_checked",
  },
  uses: ["prop:markov-theorem"],
  cites: ["jones1985"],
  proofs: ["prf:jones-braid-index-corollaries"],
  tags: ["braid-index", "braid-closure", "temperley-lieb", "markov-trace", "jones-polynomial", "positivity", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Module: lean/QOU/BraidsAndKnots/JonesBraidIndexCorollaries.lean, no sorry, no admit, no native_decide and no axiom in its import closure. Part 1 is `QOU.LinkCarrier.jones_corollary_9` (the word form is `jones_corollary_9_word`); part 2 is `QOU.LinkCarrier.jones_corollary_11`, with the kernel form `jones_corollary_11_ker`. The proofs are `strands_le_of_roots` and `traceInvariant_eq_iff_of_roots` in JonesPositiveRoot.lean, from `strands_le_of_dvd_exponents`, `strands_le_of_scalar` and `jonesRep_σ_pow` (JonesTraceKernel.lean) and the positive roots `positiveRoot_rootS` (QOU/Transcendental/BraidsAndKnots/JonesBraidIndex.lean). Jones's Theorem 8 (`strands_le_of_scalar`, `strands_le_of_mem_ker`) and Theorem 10 (`traceInvariant_eq_iff`) are used in the proof and not stated here; a proposition for Theorem 8 is on an open pull request (PR 20129, `jones-braid-index-from-markov-kernel`), and once it is on main these two corollaries can cite it." },
  ],
});
