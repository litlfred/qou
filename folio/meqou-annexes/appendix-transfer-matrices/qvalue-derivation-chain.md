The $\beta^-$ decay $(Z, N) \to (Z+1, N-1)$ $Q$-value is computed as a difference of binding energies, with no fitted parameter. The chain is:

$$
  q \xrightarrow{\text{binding model}}
  B(Z, N),\ B(Z+1, N-1)
  \xrightarrow{\text{difference}}
  B(Z+1, N-1) - B(Z, N)
  \xrightarrow{+\,Q_n}
  Q_{\beta^-}
$$

**Step 1.** Evaluate the binding $B$ of parent and daughter with [the shared-core binding model](#meqou-standard-model:thm:lipkin-nogami-shared-core-qbeta-qalpha) at $q_0$.

**Step 2.** Form the binding difference and add the free-neutron $Q$-value $Q_n = m_n - m_p - m_e$:

$$
  Q_{\beta^-} = B(Z+1, N-1) - B(Z, N) + Q_n .
$$

The decay is allowed when $Q_{\beta^-} > 0$. Over the $1009$ measured $\beta^-$ transitions of AME2020 \cite{ame2020} the median relative error is ${{ qou.computations.nuclear.lipkin-nogami-shared-core-qbeta-qalpha.data.ablation_arms.arm_4_combined_ln_shared_hf_pauli_y1.qbeta_1009_two_mass_subtraction_median_pct | precision: 3 }}\%$.

**Step 3.** For the six benchmark decays the binding difference is split into its three-dimensional parts ([composite $\beta$ conjecture](#meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta)):

$$
  Q_{\beta^-} = Q_n + \Delta B_{\mathrm{sym}} + \Delta B_{\mathrm{pair}} + \Delta B_{\mathrm{shell}} - \Delta E_C ,
$$

the symmetry step from the rank-two Fermi hop, the Wigner $\mathrm{SU}(4)$ pairing step, the shell step and the change in Watson–FCC Coulomb energy. The median error over the six against the AME2020 ground-to-ground $Q$-value is ${{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.summary.median_abs_rel_err_3D_sylvester_watson_vs_gs_pct | precision: 3 }}\%$; the rows are in [the observations chapter](#meqou-empirics:tbl:qvalue-observation-table-data).

**Error amplification.** Because $Q$ is a small difference of two large binding energies, a $Q$ accurate to $1\%$ needs $B$ accurate to $1\% \cdot Q/B$. The transfer-matrix term of [the spectral decomposition](#meqou-standard-model:cor:spectral-decomposition-qvalue) is not used here: it does not order the measured decays ([the $Q$-value comparison](#meqou-empirics:rem:qvalue-observation)).
