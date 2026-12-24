---
name: vertex-average-strong-em
description: 2026-12-06 vertex-average rule on strong/EM vertices, q-ILP, consumers; PR 12534, issue 12533
---
- Rule factor per vertex of writhe w: 1/(1+tanh(w ln q)); strong V, V^3 (w=0) exactly 1; alpha_EM excludes a handed photon factor (-17.9 % vs ppb). Rule stays weak-only, Conditional.
- q-ILP weight q^-cost at cost step 2 = Gibbs p-/p+ exactly (identity). Consumer scan vs decoys: null hit 0.37/target, no signal; nothing derives w or k for n-p unit or shell term.
- EM vertex: not exempt, but Form B/C tree prefactor q already equals p_plus x dimension product (k=1), so no extra factor. Dirac mirrored writhe and R-matrix tilt: no signal. Vertex counts N=1..4 on tau_n, V_ud, g_A: 4-10 % off, no row reachable. (1+o)^-2 on Q worsens tau_n ~+2.1 %.
- Lean (QOU/Nuclear/VertexAverageIdentities.lean, sorry-free): qilp_weight_is_gibbs_up, em_tree_avg_times_one_add, gibbs_mean_sigma_eq_markov (z_D = Gibbs mean of sigma), em_tree_is_gibbs_up_times_dim.
- Exponent 2 reading (not proof): k = number of dimension-2 doublet lines at a charged-current vertex; only discriminator would be a scored weak process with different line count (2nubb, N=4).
- FGL thread (PR 12505): H_q = Fock trace, no single fugacity matches Gibbs 1/(1+-o); Hecke-only series is bar-even; so H_q exponent 2 is not the vertex-count argument. FGL thread owns that.
- Env: precision-gates.sh --changed did not finish in cloud container (10+ min); mutates witnesses, restore with git checkout. Needs pip install sympy mpmath and -e tools/qou-substrate.
