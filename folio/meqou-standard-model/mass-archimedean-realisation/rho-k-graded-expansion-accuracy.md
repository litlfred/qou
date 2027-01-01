The truncated [graded expansion](#rem:rho-k-graded-expansion) can be compared with measured atomic masses. Truncated at the single-generator level, the expansion reaches a mean error of ${{ qou.computations.rho-k-graded-atomic-mass.data.mean_abs_err_pct | precision: 2 }}\%$ over $Z = 1..10$ (see [atomic braid mass](#rem:wedderburn-functional-atomic-reading)).

**Significance**

The graded expansion replaces the empirical leading-order ansatz of [atomic mass via GB-NF](#def:atomic-mass-gb-nf) with a categorical derivation:

- The leading-order piece acts as a theorem derived from Markov multiplicativity and free-constituent additivity.
- The single-generator piece is a binding correction whose form is chosen to match the data (${{ qou.computations.rho-k-graded-atomic-mass.data.mean_abs_err_pct | precision: 2 }}\%$ mean error); it is not derived.
- The pair-generator and higher pieces remain open work. Finding the precise Wedderburn-coupling structure closes the Kashaev limit of the conjectured unified mass formula at sub-percent accuracy.

Combined with the Hecke branching trace decomposition (refined Sub-lemma 2.1, operator-valued $A^\lambda_{\mu, \nu}(I)$ interface), the bound atomic case receives full coverage. The leading-order and single-generator pieces give $\rho_K$ to ${{ qou.computations.rho-k-graded-atomic-mass.data.mean_abs_err_pct | precision: 2 }}\%$ mean error; the higher pieces and the interface contribution are not added, and the residual is open.

**Production wiring**

The graded expansion has been computed end to end. The leading-order constituents $Z m_{\mathfrak{p}} + N m_{\mathfrak{n}} + Z m_e$ are the muon-anchored nucleon and electron masses. No CODATA \cite{codata2022} nucleon masses enter. The single-generator correction $\alpha \sum_i \ln|\hat V_i^{\mathrm{full}}|$ is evaluated at $60$ decimal places of precision, yielding ${{ qou.computations.rho-k-graded-atomic-mass.data.mean_abs_err_pct | precision: 2 }}\%$ mean error and ${{ qou.computations.rho-k-graded-atomic-mass.data.max_abs_err_pct | precision: 2 }}\%$ maximum error across the published $Z = 1..10$ table. The pair-generator tier is reported as the open residual only. It is never added to the mass, as its naive log-additive form degrades accuracy (see Table 1). Per-generator volumes carry the known $H_3$-weight convention of the published table. The dynamic $H_{3A}$ re-weighting remains a separate open correction.
