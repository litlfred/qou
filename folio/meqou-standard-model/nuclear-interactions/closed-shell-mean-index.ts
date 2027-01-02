import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-shell-mean-index",
  title: "The mean shell index of filled oscillator shells",
  lean: { ref: "qou:QOU.Nuclear.ClosedShellOscillatorIdentity.ratio_bounds" },
  proofs: ["prf:closed-shell-mean-index"],
  uses: ["prop:tetrahedral-simplicial-network-saturation"],
  tags: ["shell-closure", "oscillator", "surface-term"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, FCC cluster). Lean, sorry-free: `ClosedShellOscillatorIdentity.ratio_bounds` (upper bound and x > y) and `ratio_lower` (lower bound), for real x, y > 0 with x^3 - x = y^3; the two identities are `cubic_closed` and `mean_index_add`, with the sums `shell_count` and `shell_index_sum`. The expansion with O(A^(-4/3)) follows from the two bounds and is commentary." },
  ],
});
