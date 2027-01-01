The $Q$-value of a $\beta^-$ decay $(Z, N) \to (Z+1, N-1)$ is the energy freed when the parent nucleus turns one neutron into a proton. It is scored as a difference of binding energies,

$$
  Q_{\beta^-} = B(Z+1, N-1) - B(Z, N) + m_n - m_p - m_e,
$$

where $B$ is the binding of [the shared-core binding model](#meqou-standard-model:thm:lipkin-nogami-shared-core-qbeta-qalpha) and $m_n - m_p - m_e$ is the free-neutron $Q$-value. Nothing is fitted. Over the $1009$ measured $\beta^-$ transitions of AME2020 \cite{ame2020} the median relative error of this difference is ${{ qou.computations.nuclear.lipkin-nogami-shared-core-qbeta-qalpha.data.ablation_arms.arm_4_combined_ln_shared_hf_pauli_y1.qbeta_1009_two_mass_subtraction_median_pct | precision: 3 }}\%$.

[The table](#tbl:qvalue-observation-table-data) gives six benchmark decays. Their binding difference is the three-dimensional one of [the composite $\beta$ conjecture](#meqou-standard-model:conj:composite-beta-fns-and-3d-benchmark-qbeta): a symmetry step, a pairing step and a shell step, less the change in Coulomb energy, added to the free-neutron $Q$-value. The comparison value is the AME2020 ground-to-ground $Q$-value. The median error over the six is ${{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.summary.median_abs_rel_err_3D_sylvester_watson_vs_gs_pct | precision: 3 }}\%$.

See [Table](#tbl:qvalue-observation-table-data).

**Worked example: ${}^3\mathrm{H}$.**

Tritium decays to helium-3. The binding difference gives $Q \approx {{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.benchmarks.3H.Q_3D_sylvester_wigner_watson_gs_MeV | precision: 5 }}\,\mathrm{MeV}$ against $Q_{\mathrm{exp}} = {{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.benchmarks.3H.Q_exp_ground_to_ground_MeV }}\,\mathrm{MeV}$, an error of ${{ qou.computations.probes.composite-beta-halflives-and-benchmark-qbeta-probe.data.table34a_six_benchmark_qbeta_upgrade.benchmarks.3H.rel_err_3D_sylvester_watson_vs_gs_pct | precision: 3 }}\%$.

**Why the error is large where it is.**

The $Q$-value is a small difference of two large binding energies, so a small relative error in $B$ becomes a large relative error in $Q$: an error of $1\%$ in $Q$ needs $B$ to be right to $1\% \cdot Q/B$. The relative error is therefore largest where $Q$ is smallest: ${}^{14}\mathrm{C}$, whose measured $Q$ is about $0.16\,\mathrm{MeV}$.

**The skein term is not used.**

The bare transfer-matrix term $|\log_q(P_{\mathrm{dau}}/P_{\mathrm{par}})|\cdot\hbar_q\cdot m_e/3$ of [the spectral decomposition](#meqou-standard-model:cor:spectral-decomposition-qvalue) carries no binding, Coulomb or $m_n - m_p$ term, and it does not order the measured decays: across the measured $\beta^-$ decays of AME2020 it grows with the mass number $A$ while the measured $Q$-values fall, and at fixed $A$ it moves against the neutron excess where the measured values move with it. It is therefore not a $Q$-value prediction.
