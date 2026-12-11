import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration LocalAetherQ names the proposition |q − q_measured| ≤ Δq and is not proved; the existence and uniqueness of the real root q > 1 of (1 − q⁻¹)² = Vol(4₁)/(m_μ/m_e) are not formalised." },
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
    "rem:knot-formula-table",
    "rem:mass-comparison-table",
    "rem:w-boson-mass-discrepancy",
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
