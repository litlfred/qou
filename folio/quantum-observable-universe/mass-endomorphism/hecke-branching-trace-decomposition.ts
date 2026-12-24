import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The branching rule is now proved for every split, not only a one-strand second factor: QOU.MassEndomorphism.hecke_branching_trace_decomposition_general gives the identity with no hypothesis for the Hoefsmit module over any field at q ≠ 0 not a root of unity, on the blocks V_μ ⊗ V_ν ⊗ M_{μν} of the joint decomposition QOU.SchurWeyl.HeckeBranched.phi, with no choice of basis (branching_trace, branching_character; the block lemma LinearMap.trace_comp_eq_sum_blocks holds over any commutative ring); in characteristic 0 the multiplicity of (μ, ν) is the Littlewood–Richardson coefficient (HeckeBranched.finrank_M_eq_lrCoeff, from HeckeLR.pairMult_eq_lrCoeff). This is Halverson–Ram Thm 2.4 for r > 1 (bean qou-ihy2). Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "note", date: "2026-12-22", body: "The branching hypotheses h₁, h₂ are proved for the Hoefsmit module when the second factor has one strand: QOU.MassEndomorphism.hecke_branching_trace_decomposition_one_strand (with seminormal_heckeIncl_branched and seminormal_scalar_branched, in the branched basis HeckeTemperleyLieb.HoefsmitBranchingOneStrand.branchedBasis), over any commutative ring at a generic q; no sorry, standard axioms only. For two or more strands the branched basis is still cited (Halverson–Ram Thm 2.4); bean qou-ihyq." },
    { kind: "note", date: "2026-12-11", body: "conj:wenzl-bridge-applicability-qou was a proposition until 2026-12-11 (result-completeness drain). The uses[] edge to it is not load-bearing: neither the statement nor the proof of this block depends on that conjecture." },
    { kind: "note", date: "2026-12-11", body: "The dead class HeckeBranchingTraceDecomposition (q : ℝ) and its consumers branch_trace / branch_trace_character were removed from the Lean sibling; the original file is archived at fsh-guts/retired-lean/hecke-branching-trace-decomposition-class-2026-12-11/ (bean qou-ihyq follow-up). lean.ref is unchanged." },
    { kind: "note", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rules 2 and 3). The hidden hypothesis is now stated: the statement assumes a branched basis in which $\\beta_1$ and $\\beta_2$ act blockwise as $\\rho_\\mu(\\beta_1) \\otimes 1$ and $1 \\otimes \\rho_\\nu(\\beta_2)$ (the Lean hypotheses h₁, h₂), over any commutative ring; its existence for the Hoefsmit module at generic $q$ is the cited branching rule (Halverson–Ram Thm 2.4), stated after the italic statement, with Lean formalisation tracked in bean qou-ihyq. The corollary $\\chi^\\lambda(I) = \\sum_p \\mathrm{tr}\\,A_p(I)$ is now proved too. The Frobenius-norm (Hilbert–Schmidt) identity and the archimedean paragraph were removed from the statement: that identity is already stated and used in rem:operator-valued-magnitude-budget. New lean.ref QOU.MassEndomorphism.hecke_branching_trace_decomposition bundles branch_trace_of_branching and the corollary; sorry-free, axioms propext, Classical.choice, Quot.sound." },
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
    ref: "qou:QOU.MassEndomorphism.hecke_branching_trace_decomposition",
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
    "geckpfeiffer2000",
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
