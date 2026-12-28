This remark compares with measured couplings. Nothing here enters a proof. Take [the conjecture](#conj:higgs-pair-scale) as given, together with one coupling at the energy where all gauge couplings meet, so that $\sin^2\theta_W = \tfrac38$ there.

*Input.* The energy at which the running Higgs self-coupling reaches zero, computed as in \cite{buttazzo-etal2013} from the paper's own Higgs and top masses, for two values of $\alpha_s$. It is taken once at two loops and once with an estimated shift for the third loop. The four values of $\log_{10}(M_R/\mathrm{GeV})$ lie between ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.2loop.rows.arm_cks_as_0_117702_2L.log10_MR_GeV | precision: 4 }}$ and ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.2loop.rows.arm_upward_as_0_11795_3L_NNLO_est.log10_MR_GeV | precision: 4 }}$. The measured $\alpha_{\mathrm{EM}}(M_Z)$ is used as well \cite{pdg2024}.

*Output.* $\sin^2\theta_W$ at the $Z$ mass:

| Running of the gauge couplings | $\sin^2\theta_W(M_Z)$, over the four inputs | shift for one standard error of $m_t$, $m_H$ and $\alpha_s$ |
|---|---|---|
| one loop | ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.1loop.sin2_min | precision: 4 }}$ to ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.1loop.sin2_max | precision: 4 }}$ | ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.1loop.one_sigma_total | precision: 2 }}$ |
| two loops | ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.2loop.sin2_min | precision: 4 }}$ to ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.2loop.sin2_max | precision: 4 }}$ | ${{ qou.computations.standard_model.higgs-pair-scale.data.runs.2loop.one_sigma_total | precision: 2 }}$ |
| measured | $0.23122(4)$ | |

At two loops the measured value lies inside the range. No number was adjusted and no row was selected. The measured angle would need $\log_{10}(M_R/\mathrm{GeV}) \approx {{ qou.computations.standard_model.higgs-pair-scale.data.runs.2loop.log10_MR_needed_by_measured_angle | precision: 4 }}$ at two loops.

*How much this shows.* It is a relation between numbers of the Standard Model, and not a value derived from $q$. It is not a blind test: Hall and Harigaya found the same agreement in 2018 \cite{hall-harigaya2018}, and it was known here before the run. Corrections at $M_R$, to the self-coupling and to the gauge couplings, are not included, nor are mass splittings where the couplings meet. Hall and Harigaya estimate that such effects allow $M_R$ anywhere from about $10^9$ to $3 \cdot 10^{12}\;\mathrm{GeV}$.
