[The Artin $B_3$ lepton-connector and first-order jet Fréchet Jacobian result](#thm:muon-n5-connector-and-frechet) unifies two previously separate aspects of the muon-to-electron carrier $M_\mu(q) = \mathrm{Vol}(4_1)/\hbar_q^2$ ($\hbar_q = 1 - q^{-1}$):

1. *Topological origin of the figure-eight carrier from the three-strand lepton words.* Although the standalone closure of $\beta_\mu = \sigma_0^4\sigma_1^{-1}$ is the torus link $T(2,4)$ rather than $4_1$, Item 1 shows in pure three-strand Artin braid algebra (prior to any ground ring or matrix representation) that the relative transition connector $\gamma_{\mu e} = \beta_\mu\beta_e^{-1}$ has four positive and four negative crossings (zero net writhe) and conjugates via $(\sigma_0^2)^{-1}(-)\sigma_0^2$ to the elementary hyperbolic step $V = \sigma_0\sigma_1^{-1}$ \cite{manin-marcolli2002}. Under the standard homomorphic representation $B_3 \to \mathrm{SL}(2, \mathbb{Z})$, $V$ maps to Arnold's cat matrix $\bigl(\begin{smallmatrix}2 & 1 \\ 1 & 1\end{smallmatrix}\bigr)$ (trace $3$), its quadratic propagator square $(\sigma_0^2)^{-1}\gamma_{\mu e}^2\sigma_0^2 = V^2 = W_{4_1}$ maps to $\bigl(\begin{smallmatrix}5 & 3 \\ 3 & 2\end{smallmatrix}\bigr)$ (trace $7$, closing to the figure-eight complement of hyperbolic volume $\mathrm{Vol}(4_1)$), and its cube $(\sigma_0^2)^{-1}\gamma_{\mu e}^3\sigma_0^2 = V^3 = W_{\mathrm{Bor}}$ maps to $\bigl(\begin{smallmatrix}13 & 8 \\ 8 & 5\end{smallmatrix}\bigr)$ (trace $18$, closing to the Borromean rings).

**Closed-form Fréchet elasticity $J_{\mu,12}$ and the $11.99955$ counterterm match**

In the proton calibration identity $M_\mu(q)\,C_p(q) - K_{12} = m_p / m_e$ ($K_{12} = 12$), cancelling $h^2 + 4 = (q + q^{-1})^2$ via Item 2 expresses the canonical Borromean proton carrier in closed rational form as
$$
C_p(q) = \frac{2(4 + h^2 - 3h^4 - h^6)(h^2 + 3)}{q^2(q^2 + 1)}, \qquad C_p(1) = 12,
$$
where the symmetric Habiro $q$-dilogarithm evaluates on the normalized Borromean trace $F_{\mathrm{Bor}}(q_0)$ to $\mathrm{Li}_2^q\bigl(-F_{\mathrm{Bor}}(q_0)\bigr) \approx :val[muon_n5_li2q_neg_fbor]$. At the proton-calibrated modulus $q_0 \approx :val[muon_n5_q0_85dps]$, one has $M_\mu(q_0) \approx :val[muon_n5_M_mu_bare]$, $C_p(q_0) \approx :val[muon_n5_C_p_q0]$, $(d\ln M_\mu / dq)_{q_0} = -2/\bigl(q_0(q_0 - 1)\bigr) \approx :val[muon_n5_d_ln_M_mu_dq]$, and effective carrier exponent $q_0(d\ln C_p / dq)_{q_0} \approx :val[muon_n5_q0_d_ln_Cp_dq]$. Dividing the cleared first-order jet identity of Item 2 by $(r_{pe} + K_{12})(2 C_p)M_\mu K_{12}$ yields the closed-form logarithmic Fréchet elasticity
$$
J_{\mu,12} := \left(\frac{\partial \ln M_\mu}{\partial \ln K_{12}}\right)_{K_{12}=12} = \frac{12 / (m_p / m_e + 12)}{1 + \eta_p}, \qquad \eta_p := -\frac{q_0(q_0 - 1)}{2}\left(\frac{d\ln C_p}{dq}\right)_{q_0} \approx :val[muon_n5_eta_p],
$$
lowering the frozen-carrier sensitivity $J_{\mu,12}^{(0)} = 12/(m_p/m_e + 12) \approx :val[muon_n5_J_frozen]$ to $J_{\mu,12} \approx :val[muon_n5_J_exact]$.

Because $1 + \eta_p > 0$, $J_{\mu,12}$ is strictly positive: any upward deformation $K_{12}^{\mathrm{eff}} > 12$ ($dK_{12} > 0$, such as polynomial quantum dimensions $[k]_{q_0} > k$) displaces $M_\mu$ upward, whereas reducing the $+:val[muon_n5_bare_rel_ppb]\;\mathrm{ppb}$ bare muon residual against CODATA 2022 \cite{codata2022} requires a positive counterterm subtraction $K_{12} \mapsto 12 - \delta_{12}$ ($\delta_{12} > 0$). Inverting the calibration relation at the direct CODATA-2022 muon mass requires
$$
K_{12}^{\mathrm{target}} \approx :val[muon_n5_K12_target_direct], \qquad \delta_{12}^{\mathrm{target}} = 12 - K_{12}^{\mathrm{target}} \approx :val[muon_n5_delta12_target_direct].
$$
By the final identity of Item 2 \cite{rozansky1995,rozansky1997,ohtsuki2016}, the canonical four-strand Markov trace on the Type-B boundary-pole operator $P_1 = (V^3 - 1)(\sigma_0^2 - 1)$ is strictly negative for every $q > 1$, so the zero-parameter per-quark hyperbolic counterterm $\delta k(q_0) := -\tfrac{1}{3}\,\mathrm{tr}_M(P_1)\,(8 G) \approx :val[muon_n5_type_b_dk]$ automatically carries the required positive sign and gives
$$
12 - \delta k(q_0) \approx :val[muon_n5_type_b_12mdk].
$$
Applying the linear Fréchet elasticity $-J_{\mu,12}\,\delta k(q_0)/12$ predicts a residual of $:val[muon_n5_frechet_rel_ppb]\;\mathrm{ppb}$ against direct CODATA-2022 $m_\mu$, matching the exact nonlinear pole-corrected residual of $:val[muon_n5_type_b_rel_ppb]\;\mathrm{ppb}$ ($:val[muon_n5_type_b_pull_sigma]\,\sigma_{\mathrm{exp}}$) to within $2 \times 10^{-4}\;\mathrm{ppb}$.
