import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-closures-not-exchange-form",
  title: "Jones's Theorem 7: infinitely many closed braids are not closures of a braid $U s^{-1} V s$",
  lean: { ref: "qou:QOU.LinkCarrier.jones_theorem_7",
    validation: "not_checked",
  },
  uses: ["def:braid-group", "prop:markov-theorem", "def:polygonal-link-type"],
  cites: ["jones1985"],
  proofs: ["prf:jones-closures-not-exchange-form"],
  tags: ["braid-closure", "markov-moves", "linking-number", "temperley-lieb", "markov-trace", "jones-polynomial", "classical"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.BraidsAndKnots Lean module with no block (bean qou-bun3, epic qou-qm2d). Modules: lean/QOU/BraidsAndKnots/JonesExchangeForm.lean, JonesExchangeExample.lean and JonesExampleGrowth.lean, no sorry, no admit, no native_decide and no axiom in their import closure. Part 1 is `QOU.LinkCarrier.jones_theorem_7` (JonesExchangeForm.lean), from `close_ne_exchange`, `colLink_exchange`, `pairLink_fullTwist_pos` and `close_pow_injective`; the invariance of the coloured linking numbers is `exists_equiv_of_close_eq` (ColouredLinking.lean). Part 2 is `QOU.LinkCarrier.ExchangeExample.jones_theorem_7_example` (JonesExchangeExample.lean), from `tau_exchange`, `energy_act`, `exists_bounded_words`, `exists_trace_bound`, `exampleOp_cube`, `exists_large_trace` and `four_strand_trace` (HeckeTemperleyLieb/TLFourStrandTrace.lean); the growth of the recurrence is `ExchangeExample.exists_large` (JonesExampleGrowth.lean). The Lean works with Markov classes (`BraidClosure`); the reading for link types is the remark after the statement, through Proposition prop:markov-theorem." },
  ],
});
