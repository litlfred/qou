*The QOU framework takes exactly three external calibration inputs:*

| Calibration | Canonical observable | What it fixes | Numerical proxy (source) |
| ------------------------------- | -------------- | ------------- | ------ |
| CAL-1 | $m_e$ (leptonic mass scale) | the dimensional unit (scale) | $m_e$, CODATA \cite{codata2022} (:refterm[electron]{#electron-knot} mass) |
| CAL-2 | $P_{\mathrm{skew}}^{\beta}$ (:refterm[neutron]{#categorical-neutron} $\beta$-sector bar-skew channel) | $q_0$ via $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ | $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$; modulus pinned most precisely by $m_\mu/m_e$ (CODATA muon mass) |
| CAL-3 | $P_{\mathrm{avg}}^{\pi}$ (pion-sector bar-even channel) | the :refterm[meson]{#categorical-meson} scale, not fixed by the volume normalisation or the Hecke character ratios ([meson scale independence](#prop:meson-scale-independence)) | $m_\pi$, PDG \cite{pdg2024} (charged-pion mass) |

**:defterm[Definition (calibrated aether parameter).]{#three-calibration-discipline}** Let $r = \mathrm{Vol}(4_1)/(m_\mu/m_e)$, where $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ is the hyperbolic volume of the figure-eight knot. Since $0 < r < 1$, the equation

$$
  \bigl(1 - q^{-1}\bigr)^{2} = r
$$

has exactly one root $q > 1$, namely $q = 1/(1 - \sqrt{r})$, because $q \mapsto (1 - q^{-1})^2$ increases strictly from $0$ to $1$ on $(1, \infty)$. The **calibrated :refterm[aether parameter]{#aether-parameter}** $q_0$ is this root. In terms of the [quantum Planck constant](#def:quantum-planck-constant) $\hbar_q = 1 - q^{-1}$, the defining equation reads $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_{q_0}^{2}$.

This is the definition of $q_0$ in the ideal layer. In all active Physical-Observations evaluations, $q_0$ is pinned on the :refterm[proton]{#categorical-proton} ratio $m_p/m_e$ (which is measured more precisely), while the muon-ratio pin remains on hold ([the muon-ratio proxy as a Higgs-knot volume coupling](#rem:cal2-higgs-knot-coupling)) pending rederivation of the $4_1$ Higgs period coupling from the three-strand muon word $\sigma_0^4\sigma_1^{-1} \to T(2,4)$. That anchor substitution introduces no fourth calibration and turns $m_\mu = m_e\,\mathrm{Vol}(4_1)/\hbar_{q_0}^2$ into a $+211.21\;\mathrm{ppb}$ forward prediction.

The definition makes no claim about how masses depend on the three inputs. The claim that every hadronic mass factors as $m_e^{a}\,m_\pi^{c}\,Q_X(q_0)$ with $Q_X \in \mathbb{Q}(q)$ is the conjecture [Exactly three calibration inputs](#conj:three-calibration-inputs). The claim that the three inputs are the three real moduli of the polarised Hodge structure on $H^1(\text{Bring}) = 2(W \otimes \mathrm{sgn})$ ([sign-twisted module](#rem:equivariant-hodge-moduli-calibration-reading)) is the conjecture [CAL-1 and CAL-2 are the scale and period of the Hodge data on H¹(Bring)](#conj:calibration-cohomology-alignment).
