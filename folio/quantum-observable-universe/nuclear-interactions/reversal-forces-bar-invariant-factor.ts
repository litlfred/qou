import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:reversal-forces-bar-invariant-factor",
  title: "A factor that respects decay reversal must be invariant under $q \\mapsto q^{-1}$",
  lean: { ref: "qou:QOU.Nuclear.NeutronStaticReading.static_factor_bar_invariant" },
  proofs: ["prf:reversal-forces-bar-invariant-factor"],
  uses: ["conj:decay-energy-scale", "def:beta-decay-skein", "def:decay-functional-weight-trace"],
  tags: ["beta-decay", "bar-involution", "energy-scale"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, beta-decay cluster). Lean, sorry-free: `NeutronStaticReading.static_factor_bar_invariant` (a), `factor_split`, `factor_bar` (b), `inv_part_ge_one` (c)." },
  ],
});
