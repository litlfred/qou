import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-18", body: "Current state (supersedes the caveat of 2026-11-29, which described a measured-window statement that no longer exists). No measured value enters the Lean: the decimal check `codata_ratio_in_range` and the measured decimals of the docstring are retired to fsh-guts `retired-lean/codata-ratio-in-range-2026-12-18/`, and the `q_approx` window field of the structure `LocalAetherQ` to `retired-lean/q-1-1097-literals-2026-12-11/`. `LocalAetherQ` now only bundles inputs $V$, $r$, a $q > 1$ and the defining equation; it proves nothing. The block's content, existence and uniqueness of the real root $q > 1$ of $(1 - q^{-1})^2 = V/r$ for $0 < V < r$, is proved by `local_aether_q_unique_root` (status note of 2026-12-07). Not formalised: that $V = \\mathrm{Vol}(4_1)$ is positive (taken as the hypothesis $0 < V$) and the numerical value of $q|_U$ at the measured ratio, which lives in the witness and rem:local-aether-q-comparison." },
    { kind: "status", date: "2026-12-07", body: "The root statement is proved sorry-free in `QOU.Experimental.local_aether_q_unique_root`: for real $0 < V < r$, $(1 - q^{-1})^2 = V/r$ has exactly one root $q > 1$, equal to $(1 - \\sqrt{V/r})^{-1}$. The block's Lean ref moved there from the structure `LocalAetherQ`, which names the measured value and proves nothing. Positivity of $\\mathrm{Vol}(4_1)$ is taken as the hypothesis $0 < V$." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:local-aether-q",
  renamedFrom: ["prop:local-substrate-q"],
  lean: { ref: "qou:QOU.Experimental.local_aether_q_unique_root",
    validation: "not_checked",
  },
  title: "Local Value of the Aether Deformation Parameter",
  uses: [
    "rem:photonic-hall",
  ],
  examples: [
    "rem:mass-from-generators",
    "meqou-empirics:rem:knot-formula-table",
    "meqou-empirics:rem:mass-comparison-table",
    "meqou-empirics:rem:w-boson-mass-discrepancy",
  ],
  proofs: ["prf:local-aether-q"],
  computation: {
    engine: "mpmath",
    script: "computations/q_pinning_50_digit.py",
    witness: "computations/q-pinning-50-digit.witness.json",
    status: "verified",
  },
  tags: ["substrate", "mass", "observation"],
});
