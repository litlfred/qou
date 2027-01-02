*The QOU framework takes three external calibration inputs, denoted $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$:*

| Calibration | Canonical observable | What it fixes | Numerical proxy (source) |
| ------------------------------- | -------------- | ------------- | ------ |
| $\mathrm{Cal}_e$ | $m_e$ (leptonic mass scale) | the dimensional unit (scale) | $m_e$, CODATA \cite{codata2022} (:refterm[electron]{#electron-knot} mass) |
| $\mathrm{Cal}_q$ | $P_{\mathrm{skew}}^{\beta}$ (:refterm[neutron]{#categorical-neutron} $\beta$-sector bar-skew channel) | $q_0$, by the equation below | $m_p/m_e$, CODATA \cite{codata2022} (:refterm[proton]{#categorical-proton}-to-electron mass ratio, $\approx {{ qou.computations.q-pinning-50-digit.calibration_inputs.m_p_over_e_str | precision: 6 }}$); $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$ is the cross-check |
| $\mathrm{Cal}_\pi$ | $P_{\mathrm{avg}}^{\pi}$ (pion-sector bar-even channel) | the :refterm[meson]{#categorical-meson} scale, not fixed by the volume normalisation or the Hecke character ratios ([meson scale independence](#prop:meson-scale-independence)) | $m_\pi$, PDG \cite{pdg2024} (charged-pion mass) |

**:defterm[Definition (calibrated aether deformation parameter).]{#three-calibration-discipline}** Write $h = q - q^{-1}$ and $\hbar_q = 1 - q^{-1}$ ([quantum Planck constant](#meqou-foundations:def:quantum-planck-constant)), and let $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ be the hyperbolic volume of the figure-eight knot. For $q > 1$ put

$$
  \Phi_p(q) = \frac{2\,\mathrm{Vol}(4_1)}{\hbar_q^{2}}\cdot\frac{4 + h^2 - 3h^4 - h^6}{h^2 + 4}\cdot(1 + q^{-2})(1 + q^{-2} + q^{-4}) - 12 .
$$

For every real $m > -12$ the equation $\Phi_p(q) = m$ has exactly one root $q > 1$. The **calibrated :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}** $q_0$ is this root for $m = m_p/m_e$, the measured proton-to-electron mass ratio.

*Why there is exactly one root.* In $x = h^2$ the second factor is $(4 + x - 3x^2 - x^3)/(x + 4)$. Its derivative has numerator $-x\,(24 + 15x + 2x^2)$, so the factor falls strictly from $1$ and changes sign once, at some $q_* > 1$. The factors $\hbar_q^{-2}$ and $(1 + q^{-2})(1 + q^{-2} + q^{-4})$ are positive and also fall. So $\Phi_p$ falls strictly from $+\infty$ to $-12$ on $(1, q_*]$, and it stays below $-12$ beyond $q_*$.

On $(1, q_*)$ the second factor is the [Markov trace](#meqou-foundations:def:f-bor-borromean-observable) of the Borromean word, and the equation reads $m_p/m_e = 2\,\mathrm{Vol}(4_1)\,F_{\mathrm{Bor}}(q)/\hbar_q^{2} - 12$. This equation is a calibration and not a derivation: the factor $2$ is a named reading, the normaliser $[3]_q!/q^3$ inside $F_{\mathrm{Bor}}$ is asserted, and the integer $12$ is a fitted input.

The muon-to-electron ratio is an alternative pin, $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^{2}$. It is on hold ([the muon-ratio proxy as a Higgs-knot volume coupling](#meqou-annexes:rem:cal2-higgs-knot-coupling)) until the $4_1$ period coupling of the Higgs mass mechanism is rederived from the three-strand muon word $\sigma_0^4\sigma_1^{-1} \to T(2,4)$. With $q_0$ fixed by the proton ratio, $m_\mu = m_e\,\mathrm{Vol}(4_1)/\hbar_{q_0}^2$ is a forward prediction, $211.21\;\mathrm{ppb}$ above the measured value.

The definition makes no claim about how masses depend on the three inputs. The claim that every hadronic mass factors as $m_e^{a}\,m_\pi^{c}\,Q_X(q_0)$ with $Q_X \in \mathbb{Q}(q)$ is the conjecture [Three calibration inputs](#conj:three-calibration-inputs). The claim that the three inputs are the three real moduli of the polarised Hodge structure on $H^1(\text{Bring}) = 2(W \otimes \mathrm{sgn})$ ([sign-twisted module](#rem:equivariant-hodge-moduli-calibration-reading)) is a reading, not a theorem: [Reading $\mathrm{Cal}_e$ and $\mathrm{Cal}_q$ as the scale and period of the Hodge data on $H^1(\mathrm{Bring})$](#rem:calibration-cohomology-alignment).

**General QOU calibration count.** For a general Quantum Observable Universe (equipped with rigid strand duality, Haar-observable trace pairing, and fundamental volume form) having $k_{\mathrm{conf}}^{(\text{light-quark})}$ unbroken asymptotically free gauge sectors carrying light fundamental matter and $m_{\mathrm{irr}} \ge 1$ distinct $G$-isotypic irreducible Hodge blocks on $H^1(\Sigma_g; \mathbb{R})$, the calibration count is $N_{\mathrm{cal}}(\mathrm{QOU}) = 2 + k_{\mathrm{conf}}^{(\text{light-quark})} + (m_{\mathrm{irr}} - 1)$. Every confining QOU satisfies $N_{\mathrm{cal}} \ge 3$, with equality if and only if $k_{\mathrm{conf}}^{(\text{light-quark})} = 1$ and $m_{\mathrm{irr}} = 1$, uniquely saturated by the Standard Model on Bring's curve and invariant ($+0$) under adding a pure Yang–Mills dark sector such as $\mathrm{SU}(7)_{\mathrm{dark}}$ ($n_{\text{light}} = 0$).
