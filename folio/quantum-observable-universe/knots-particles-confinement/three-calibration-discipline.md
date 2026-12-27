*The QOU framework takes three external calibration inputs, denoted $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$:*

| Calibration | Canonical observable | What it fixes | Numerical proxy (source) |
| ------------------------------- | -------------- | ------------- | ------ |
| $\mathrm{Cal}_e$ | $m_e$ (leptonic mass scale) | the dimensional unit (scale) | $m_e$, CODATA \cite{codata2022} (:refterm[electron]{#electron-knot} mass) |
| $\mathrm{Cal}_q$ | $P_{\mathrm{skew}}^{\beta}$ (:refterm[neutron]{#categorical-neutron} $\beta$-sector bar-skew channel) | $q_0$ via $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ (or active proton ratio $m_{\mathfrak{p}}/m_e$) | $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$; modulus pinned on $m_{\mathfrak{p}}/m_e$ in active evaluations ($m_\mu/m_e$ on hold) |
| $\mathrm{Cal}_\pi$ | $P_{\mathrm{avg}}^{\pi}$ (pion-sector bar-even channel) | the :refterm[meson]{#categorical-meson} scale, not fixed by the volume normalisation or the Hecke character ratios ([meson scale independence](#prop:meson-scale-independence)) | $m_\pi$, PDG \cite{pdg2024} (charged-pion mass) |

**:defterm[Definition (calibrated aether deformation parameter).]{#three-calibration-discipline}** Let $r = \mathrm{Vol}(4_1)/(m_\mu/m_e)$, where $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ is the hyperbolic volume of the figure-eight knot. Since $0 < r < 1$, the equation

$$
  \bigl(1 - q^{-1}\bigr)^{2} = r
$$

has one root $q > 1$, namely $q = 1/(1 - \sqrt{r})$, because $q \mapsto (1 - q^{-1})^2$ increases strictly from $0$ to $1$ on $(1, \infty)$. The **calibrated :refterm[aether deformation parameter]{#aether-parameter}** $q_0$ is this root. In terms of the [quantum Planck constant](#def:quantum-planck-constant) $\hbar_q = 1 - q^{-1}$, the defining equation reads $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_{q_0}^{2}$.

This is the definition of $q_0$ in the ideal layer. In all active Physical-Observations evaluations, $q_0$ is pinned on the :refterm[proton]{#categorical-proton} ratio $m_p/m_e$ (which is measured more precisely), while the muon-ratio pin remains on hold ([the muon-ratio proxy as a Higgs-knot volume coupling](#rem:cal2-higgs-knot-coupling)) pending rederivation of the $4_1$ period coupling of the Higgs mass mechanism from the three-strand muon word $\sigma_0^4\sigma_1^{-1} \to T(2,4)$. That anchor substitution introduces no fourth calibration and turns $m_\mu = m_e\,\mathrm{Vol}(4_1)/\hbar_{q_0}^2$ into a $+211.21\;\mathrm{ppb}$ forward prediction.

The definition makes no claim about how masses depend on the three inputs. The claim that every hadronic mass factors as $m_e^{a}\,m_\pi^{c}\,Q_X(q_0)$ with $Q_X \in \mathbb{Q}(q)$ is the conjecture [Three calibration inputs](#conj:three-calibration-inputs). The claim that the three inputs are the three real moduli of the polarised Hodge structure on $H^1(\text{Bring}) = 2(W \otimes \mathrm{sgn})$ ([sign-twisted module](#rem:equivariant-hodge-moduli-calibration-reading)) is the conjecture [$\mathrm{Cal}_e$ and $\mathrm{Cal}_q$ are the scale and period of the Hodge data on $H^1(\mathrm{Bring})$](#conj:calibration-cohomology-alignment).
