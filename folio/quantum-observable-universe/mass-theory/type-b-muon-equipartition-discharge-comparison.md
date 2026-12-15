[The Type-B $(2,1)$ reflection defect and $\mathbb{Z}/3\mathbb{Z}$ color-singlet equipartition theorem](#thm:type-b-muon-equipartition-discharge) resolves both structural mechanisms separating the closed-braid lepton ratio $M_\mu(q) = \mathrm{Vol}(4_1)/\hbar_q^2$ from the three-strand baryon calibration at $q_0$:

1. *Pole-order-one cancellation versus pole-order-two Euler promotion.* By Item 4, any ratio of two first-order $q$-dilogarithm tower observables $(a\,\xi)/(b\,\xi)$ ($\xi = \hbar_q^{-1}$) cancels its homogeneous $\hbar_q^{-1}$ singularity identically; at the proton-calibrated modulus $q_0$, the symmetric Habiro $q$-dilogarithm ratio $\mathrm{Li}_2^q\bigl(-F_{\mathrm{Bor}}(q_0)\bigr)/\mathrm{Li}_2^q(-1) \approx :val[tb_eq_li2q_ratio_O1]$ remains of order unity rather than $m_\mu / m_e \approx 206.77$. Applying the logarithmic Euler differential operator $\mathcal{E}_q = 1 - q\,\partial_q$ promotes $\xi(q) = q/(q - 1) = \hbar_q^{-1}$ to the pole-order-two carrier $\xi - q\,\partial_q\xi = q^2/(q - 1)^2 = \hbar_q^{-2}$ while annihilating $q$-independent topological constants under $\partial_q$.
2. *Pure-$(2,1)$ baryon localization and $\mathbb{Z}/3\mathbb{Z}$ color-singlet valence sharing.* By Items 1--3, the Borromean core defect $V^3 - 1 \in H_3(R, h)$ vanishes identically on both one-dimensional representations $(3)$ and $(1,1,1)$, while at the canonical $\mathrm{SL}_2$ Markov weight $z = q^3/(q^2 + 1)$ \cite{wenzl1988} the antisymmetric $(1,1,1)$ Wedderburn weight vanishes on all of $H_3(R, h)$. Consequently $\mathrm{tr}_{M,3}(z_0, h_0; V^3 - 1) \approx :val[tb_eq_trM3_V3m1_q0]$ is supported purely on the two-dimensional $(2,1)$ baryon representation. Coupling this $(2,1)$ core to the Type-B boundary reflection defect $\mathrm{tr}(I_2 - T_0^{-1}) = 1 - q_0^{-2} \approx :val[tb_eq_defect_trace_q0]$ \cite{martin-saleur1994,ariki1996} produces the four-strand boundary trace $\mathrm{tr}_{M,4}(P_1) = (h_0 z_0)\,\mathrm{tr}_{M,3}(z_0, h_0; V^3 - 1) \approx :val[tb_eq_trM4_P1_q0]$, and $\mathbb{Z}/3\mathbb{Z}$ color-singlet symmetry across the $N_c = 3$ valence quark legs partitions that shift equally on the Borromean complement hyperbolic scale $\Lambda_{\mathrm{Bor}} = 8 G$ ($G$ Catalan's constant):
$$
\delta k(q_0) = -\frac{1}{3}\,\mathrm{tr}_{M,4}(P_1)\,(8 G) \approx :val[tb_eq_delta_k_q0], \qquad 12 - \delta k(q_0) \approx :val[tb_eq_twelve_minus_dk].
$$

**Proton-calibrated $m_\mu$ uncertainty propagation and downstream $Q = 2/3$ Koide $m_\tau / m_e$ consistency**

Propagating the CODATA-2022 uncertainties of the admitted calibration inputs $(m_e, m_p / m_e)$ \cite{codata2022} through the implicit first-order jet derivative of $M_\mu(q)\,C_p(q) - \bigl(12 - \delta k(q)\bigr) = m_p / m_e$ yields the pole-corrected muon rest mass
$$
\mathfrak{m}_\mu^{\mathrm{TypeB}} = :val[tb_eq_m_mu_pred_MeV] \pm :val[tb_eq_m_mu_sigma_MeV]\;\mathrm{MeV}.
$$
Against the direct CODATA-2022 measurement $m_\mu^{\mathrm{exp}} = 105.6583755(23)\;\mathrm{MeV}$ \cite{codata2022}, the relative discrepancy drops by a factor of $:val[tb_eq_reduction_factor]\times$, from $+:val[tb_eq_m_mu_bare_ppb]\;\mathrm{ppb}$ at the bare constant $12$ to $:val[tb_eq_m_mu_ppb]\;\mathrm{ppb}$ ($:val[tb_eq_m_mu_pull_sigma]\,\sigma_{\mathrm{exp}}$).

Propagating $s_\mu = \sqrt{\mathfrak{m}_\mu^{\mathrm{TypeB}} / m_e}$ into the cleared $Q = 2/3$ Koide quadratic $P_{\mathrm{Koide}}(1, s_\mu, s_\tau) = 0$ of Item 4 \cite{koide1983prd} yields
$$
\left(\frac{\mathfrak{m}_\tau}{m_e}\right)^{\mathrm{TypeB}} = s_\tau^2 \approx :val[tb_eq_mtau_me_pred],
$$
collapsing the internal offset between the model-welded Koide evaluation and the measured-$m_\mu$ Koide evaluation from $+:val[tb_eq_koide_gap_bare_ppb]\;\mathrm{ppb}$ down to $:val[tb_eq_koide_gap_tb_ppb]\;\mathrm{ppb}$, while matching the CODATA-2022 ratio $m_\tau / m_e = 3477.23(23)$ \cite{codata2022} to $+:val[tb_eq_mtau_me_ppm]\;\mathrm{ppm}$ ($+:val[tb_eq_mtau_me_pull_sigma]\,\sigma_{\mathrm{exp}}$).
