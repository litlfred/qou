import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:markov-block-measure",
  title: "The block measure carried by the character expansion of a normalised trace",
  lean: { ref: "qou:QOU.MassTheory.BlockMeasure.FrobeniusPairingData.block_measure_every_item",
    validation: "trivial",
  },
  proofs: ["prf:markov-block-measure"],
  uses: ["prop:markov-trace-frobenius-selection"],
  cites: [],
  tags: ["markov-trace", "characters", "block-measure", "normalisation"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean rewrites with the structure field `D.pairing` (trM = Σ y χ, assumed) and then uses dim·dim⁻¹ = 1; the expansion itself is an input, not a result. Marked trivial after a hand check of the RT-3 blind-audit flag, under the owner ruling of 2026-12-22 and the owner card of 2026-12-29 17:39Z; bean qou-da6d." },
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.MassTheory.BlockMeasure.FrobeniusPairingData.block_measure_every_item (TwistedFrobeniusHopf/BlockMeasureEveryItem.lean); before, it named part 2 only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-25", body: "(Superseded 2026-12-28.) New block for a TwistedFrobeniusHopf Lean module with no block (bean qou-j1fx, epic qou-qm2d; owner card 2026-12-25 18:04Z \"Write all 21, plus fix the 2 copies\"), in the style of the U_q(sl2) sample (PR 19426). The module has no sorry and no axiom. Module: lean/TwistedFrobeniusHopf/BlockMeasureFromFrobeniusPairing.lean." },
    { kind: "status", date: "2026-12-25", body: "(Superseded 2026-12-28.) Parts 1, 3, 4 and 5 are blockMass_sum_eq_one, trM_eq_of_entangledSupp_empty, level_one_eq_top with level_le_level_one, and blockMass_nonneg with trM_le_of_normalised_le in the same module; lean.ref names part 2." },
  ],
});
