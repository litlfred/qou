import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reversal-forces-bar-invariant-factor",
  title: "A factor that respects decay reversal must be invariant under $q \\mapsto q^{-1}$",
  lean: { ref: "qou:QOU.Nuclear.NeutronStaticReading.static_factor_every_item" },
  proofs: ["prf:reversal-forces-bar-invariant-factor"],
  uses: ["conj:decay-energy-scale", "def:beta-decay-skein", "def:decay-functional-weight-trace"],
  tags: ["beta-decay", "bar-involution", "energy-scale"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.NeutronStaticReading.static_factor_every_item (QOU/Nuclear/StaticFactorEveryItem.lean); before, it named static_factor_bar_invariant only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21321." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, beta-decay cluster). Lean, sorry-free: `NeutronStaticReading.static_factor_bar_invariant` (a), `factor_split`, `factor_bar` (b), `inv_part_ge_one` (c)." },
  ],
});
