import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-21",
      body: "**Statement restated 2026-11-21 to what the Lean proves (owner ruling on the PR #8819 follow-up): ρ_k is now named explicitly and the formal part is the ℕ arithmetic.** **Lean scope (disclosure, not a change of claim).** The `lean.ref` theorem proves (k − 1) + (k − 1) + 1 = 2k − 1 for k ≥ 1, where `hCorner k` is defined as that arithmetic expression. No partition, Young diagram or hook is formalised. The narrative proves the claim for ρ_k = (k, k − 1, …, 1), a convention the statement does not state. Found by the blind round-trip audit (docs/audits/2026-11-20-roundtrip-blind-audit-pass1.md, block B10; bean qou-pwo1).",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean scope updated: `lean.ref` now points at `QOU.MassTheory.Backing.StaircaseCornerHook.staircase_corner_hook`, which formalises ρ_k as the cell set {(i, j) : i + j < k} (row i has k − i cells), defines arm and leg of the corner cell as cell counts, and proves arm = leg = k − 1 and hook = 2k − 1 for k ≥ 1. The caveat above about no Young diagram being formalised applies to the earlier ref.",
    },
  ],
  label: "lem:staircase-corner-hook",
  title: "Staircase corner hook $h_{\\mathrm{corner}}(\\rho_k) = 2k - 1$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.StaircaseCornerHook.staircase_corner_hook",
    validation: "not_checked",
  },
  uses: ["def:staircase-partition"],
  cites: ["stanley1999"],
  tags: [
    "staircase-partition",
    "hook-length",
    "corner-cell",
    "combinatorial-lemma",
    "ew-residual",
  ],
});
