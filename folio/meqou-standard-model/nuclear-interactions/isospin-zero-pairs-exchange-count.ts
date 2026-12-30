import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:isospin-zero-pairs-exchange-count",
  title: "A state with $Z \\le N$ and lowest isospin contains $\\tfrac12 Z(N+1)$ pairs of isospin zero",
  lean: { ref: "qou:QOU.Nuclear.IsospinExchange.isospin_pairs_every_item" },
  proofs: ["prf:isospin-zero-pairs-exchange-count"],
  uses: ["prop:wigner-coefficient-from-channel-split"],
  tags: ["isospin", "pair-exchange", "nucleon-pairs", "highest-weight"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.IsospinExchange.isospin_pairs_every_item (QOU/Nuclear/IsospinPairsEveryItem.lean); before, it named one part only. The sum is over ordered pairs of different nucleons, as in the text. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, spin-isospin cluster). Lean, sorry-free, over any commutative ring: `IsospinExchange.pairDefect_of_lowerOp_eq_zero` (a), `pairDefect_diag` (b), `exists_highestWeight` (c), `deuteron_pairDefect`. The Lean sum runs over all ordered pairs (i, j); the terms i = j vanish." },
  ],
});
