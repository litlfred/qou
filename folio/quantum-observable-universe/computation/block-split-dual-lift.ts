import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:block-split-dual-lift",
  title: "Dual lift: a block-split dual problem cannot lose value when blocks are added",
  lean: { ref: "qou:QOU.BraidKnot.shell_closure_stability_statement" },
  uses: ["prop:confinement-sdp"],
  tags: ["sdp", "duality", "shadow-price", "ring-first"],
  proofs: ["prf:block-split-dual-lift"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-29",
      body: "Moved to Volume I from the general argument of `prf:shell-closure-stability`, so that Volume II applies it to the dressing chain in one line (owner plan DR-3662, issue #21446, step 5; owner card \"All five\", 2026-12-29). Lean, sorry-free and already general over any ordered commutative ring: `QOU/BraidsAndKnots/ShellClosureStability.lean` — `dual_lift_le_optimum` (item 1), `dualLift_zero_multiplier_iff` and `dualLift_positive_multiplier_tightens` (item 2), `marginalPeak_compatible_with_monotone` (item 3), bundled as `shell_closure_stability_statement` (items 1 and 3). No Lean change; the file keeps its Volume II name until the Lean 4.35 port lands.",
    },
  ],
});
