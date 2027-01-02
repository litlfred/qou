import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:network-prefers-swaps",
  title: "An electrical network prefers swaps to a one-way loop",
  lean: { ref: "qou:QOU.Nuclear.NetworkPrefersSwaps.tree_swaps_ge_loop" },
  uses: ["prop:neutral-bonds-least-action", "prop:gain-for-neutral-bonds"],
  cites: ["chaiken1982"],
  proofs: ["prf:network-prefers-swaps"],
  tracking: ["qou-6ldx"],
  tags: ["nuclear-binding", "colour-neutrality", "electrical-network"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free, `QOU/Nuclear/NetworkPrefersSwaps.lean`: item 1 is `swaps_ge_loop`, item 2 is `tree_swaps_ge_loop` (linked), item 3 is `tree_swaps_energy_le`. The matrix-tree theorem, which turns the sums of item 2 into determinants, is cited and not part of the Lean, and neither is the count of crossings. Bean qou-6ldx. Audit docs/audits/2027-01-02-strands-as-conductors.md." },
  ],
});
