import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "conj:wenzl-bridge-applicability-qou was a proposition until 2026-12-11 (result-completeness drain). The uses[] edge to it is not load-bearing: neither the statement nor the proof of this block depends on that conjecture." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "lean.ref repointed from branch_trace (which takes the block trace as the diagonal-block sum by definition) to branch_trace_of_branching, over any commutative ring: from the branching rule in the branched basis (ρ_λ(β₁) block diagonal with blocks ρ_μ(β₁) ⊗ 1, ρ_λ(β₂) with blocks 1 ⊗ ρ_ν(β₂); cited, Halverson–Ram 1998 Thm 2.4) it derives tr ρ_λ(β₁ I β₂) = Σ_p tr(A_p(I) · (ρ_μ(β₁) ⊗ ρ_ν(β₂))) by cyclicity and the Kronecker mixed-product rule. Conditional on the cited branching rule; the existence of the branched basis, the LR multiplicities and the Frobenius-norm identity of the corollary are not formalised. Sorry-free; axioms propext, Classical.choice, Quot.sound.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration branch_trace takes the block decomposition of the interface trace as fields of a class and sums over blocks; the branching of $V_\\lambda$ to $H_n \\otimes H_m$ and the existence of the operators $A^\\lambda_{\\mu,\\nu}(I)$ are not formalised." },
  ],
  label: "prop:hecke-branching-trace-decomposition",
  title:
    "Hecke branching trace decomposition: $\\mathrm{tr}_{V_\\lambda}(\\rho_\\lambda(\\beta_1 I \\beta_2)) = \\sum_{\\mu,\\nu} \\mathrm{tr}\\,A^\\lambda_{\\mu,\\nu}(I) \\cdot (\\rho_\\mu(\\beta_1) \\otimes \\rho_\\nu(\\beta_2))$",
  lean: {
    ref: "qou:QOU.MassEndomorphism.branch_trace_of_branching",
    validation: "not_checked",
  },
  uses: [
    "prop:hoefsmit-seminormal-form",
    "conj:wenzl-bridge-applicability-qou",
  ],
  cites: [
    "halverson_ram_1998",
    "wenzl1988",
    "hoefsmit1974",
  ],
  tags: [
    "hecke",
    "branching-rule",
    "littlewood-richardson",
    "wedderburn-decomposition",
    "hoefsmit-seminormal",
    "trace-decomposition",
    "operator-valued",
  ],
});
