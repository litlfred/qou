The three-calibration discipline ([Three-calibration discipline ($m_e$, $m_\mu$, $m_\pi$) aligned to (co)homological data](#def:three-calibration-discipline)) uses $m_e$, $m_\mu/m_e$, and $m_\pi$ as CODATA \cite{codata2022}/PDG \cite{pdg2024} inputs. It maps them bijectively to three cohomological data of the Bring Hodge structure $H^1 = 2(W \otimes \mathrm{sgn})$ ([sign-twisted module](#rem:equivariant-hodge-moduli-calibration-reading)): the $W$-plane scale, the $W$-plane modulus, and the orthogonal $\mathrm{Vol}(\mathrm{Hopf})=0$ :refterm[meson]{#categorical-meson} class. This remark states the epistemic status of each input.

The parameter $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$ proxies $\mathrm{Cal}_q$ (the :refterm[neutron]{#categorical-neutron} $\beta$-sector bar-skew channel $P_{\mathrm{skew}}^{\beta}$). It is not a fourth calibration. In the ideal-layer formulation the $\mathrm{Cal}_q$ modulus is pinned by $m_\mu/m_e$, whereas active evaluations pin it on $m_p/m_e$. Reproducing $\mathfrak{Q}_\beta$ from $q_0$ is a calibration cross-check ([calibration inputs](#rem:calibration-inputs)). $\mathrm{Cal}_\pi$ is the pion-sector bar-even channel $P_{\mathrm{avg}}^{\pi}$ (proxy $m_\pi$).

No fourth calibration or numerological substitution is introduced. The clauses of [Exactly three calibration inputs](#conj:three-calibration-inputs) remain in force.

**$\mathrm{Cal}_e$ ($m_e$) — unit choice + cohomological period**

$\mathrm{Cal}_e$ has two roles:

| Role | Type | Status |
|---|---|---|
| Unit of mass (MeV $\leftrightarrow$ natural units) | dimensional convention | :refterm[calibration]{#estimate-status-calibration} (unit) |
| Numerical value $m_e(\text{natural}) = \mathrm{Li}_2(q^{-2}) / \hbar_q^2 \approx 112$ | dimensionless | :refterm[derived]{#estimate-status-derived} |

The framework requires the conversion factor $m_e(\text{MeV})/m_e(\text{natural}) \approx 4.57 \times 10^{-3}$ MeV. This is a unit choice, not a fundamental constant.

**$\mathrm{Cal}_q$ ($m_p/m_e$ active proton pin; $m_\mu/m_e$ muon pin on hold) --- aether $q_0$ pin**

In the ideal three-calibration formulation, $\mathrm{Cal}_q$ specifies $q_0$ via $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$, where $4_1$ is the amphichiral period-coupling knot of the Higgs mass mechanism, while the muon's own three-strand carrier is $\sigma_0^4\sigma_1^{-1} \to T(2,4)$ (with $T(2,5)$ retained as the two-strand backup). In all active evaluations, the muon-ratio pin is **on hold** pending rederivation of the $4_1$ period coupling from the three-strand muon braid word, and $q_0$ is anchored solely on the proton-to-electron ratio $m_p/m_e$:

- $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) = 6\,\Lambda(\pi/3) \approx 2.0299$ is pure cohomology (no CODATA input).
- $\hbar_q = (q-1)/q$ is pure algebra (no CODATA input).
- The on-hold ideal-layer muon root $q_0^{(\mu)} \approx {{ qou.computations.q-pinning-50-digit.derived_50_digit.q | precision: 6 }}$ solves $\mathrm{Vol}(4_1)/\hbar_q^2 =$ ${{ qou.computations.q-pinning-50-digit.calibration_inputs.m_mu_over_e_str | precision: 10 }}$, whereas the active proton pin solves $2(\mathrm{Vol}(4_1)/\hbar_q^2)F_{\mathrm{Bor}}(q) - 12 = m_p/m_e$ at $q_0^{(p)} \approx 1.1099785827513808$, in which the offset $12$ is a fitted input, not yet derived.

Under the on-hold muon pin, $m_\mu = m_e \times \mathrm{Vol}(4_1)/\hbar_q^2$ is tautological by construction; under the active proton pin $q_0^{(p)}$, $m_\mu$ is computed rather than input, but it rests on the muon-ratio relation, which is kept as a calibration and is not derived; it is therefore :refterm[conditional]{#estimate-status-conditional} and, at $+211.21\;\mathrm{ppb}$ ($+9.70\,\sigma_{\mathrm{exp}}$ vs CODATA), :refterm[discrepant]{#estimate-status-discrepant}. Originally, the ideal-layer formula motivated the muon relation through the self-duality of the knot $4_1$ of the Higgs mass mechanism, whose Neumann--Zagier complex volume is real ([The Higgs mass mechanism ($4_1$) has a real complex volume ($\mathrm{CS}=0$)](../knots-particles-confinement/self-dual-higgs-real-volume.md)). In contrast, the proton pins $m_p/m_e$ through the Borromean binding endomorphism $F_{\mathrm{Bor}}(q)$. The residual $\mu$--$p$ tension ($\approx 11.6$ ppb in $q_0$) is the genuine aether floor. The neutron-decay observable does **not** supply an independent third determination of the same modulus, and the $\mu$--$p$ tension is **not** a three-way consistency test. Both would follow from the point $q^{*}$ of [The $S = 0$ point $q^{*}$ is conditional on $c_3^{\mathrm{even}} = -\mathrm{Vol}(4_1)$](../mass-archimedean-realisation/rem-qstar-decay-sector-q0.md) coinciding with neither mass pin nor their precision-weighted mean, were that argument not circular: $q^{*}$ is *defined* as the root of $S(q) = c_3(q) + \mathrm{Vol}(4_1)$, so locating it presupposes $c_3^{\mathrm{even}} = -\mathrm{Vol}(4_1)$ --- the hypothesis such a test would have to be independent of. It is independent of the two *mass* pins, which is a different and weaker statement.

Quantitatively, the CODATA-2022 extraction of $c_3$ (a unit-free coefficient: the measured $Q_\beta$ offset from the base value, in units of $u^3\approx6.2\times10^{-7}$; $-1.7605$ at the proton anchor, $-1.7110$ at the muon anchor, $\sigma(c_3)\approx 0.79$) puts the window $(-c_3(\mu), -c_3(\mathfrak{p})) = (1.7110, 1.7605)$ entirely below $\mathrm{Vol}(4_1) = 2.0299$, so $S = c_3 + \mathrm{Vol}(4_1)$ is positive at both anchors and has **no sign change between them** on this dataset: with the AME-2020 $Q_\beta$ instead (window $(2.0202, 2.0693)$), $q^{*}$ would sit $80.30\%$ of the way between the anchors and $c_3(q_0)\approx -\mathrm{Vol}(4_1)$ to $0.48\%$; both are properties of that dataset, not of the model. $\mathrm{Vol}(4_1)$ differs from $-c_3$ by $15$--$19\%$, about $0.3$--$0.4\,\sigma(c_3)$, so the data neither support nor exclude $c_3^{\mathrm{even}}=-\mathrm{Vol}(4_1)$.

So the aether rests on **two** pins, and the $\mu$–$p$ tension ($\approx 11.6$ ppb) is a two-way tension. What the decay sector does supply is a falsifiable lever of a different kind: a sharper neutron $Q$-value shrinks $\sigma(c_3)$ (currently $\approx 0.79$, set by $\sigma(Q_\beta)$ with $dc_3/dQ\approx 2.07\times10^{6}\,\mathrm{MeV}^{-1}$); on the CODATA-2022 dataset the sensitivity is $dq^{*}/d\mathfrak{Q}_\beta \approx -0.539\ \mathrm{MeV}^{-1}$.

**Which pin the numbers actually use**

The paragraph above argues that the muon is the *structurally* preferred anchor. It is not the pin the computed values use.

| Layer | Pins $q_0$ on | $q_0$ | Status of $m_\mu$ |
|---|---|---|---|
| Ideal (on hold pending $T(2,4)$ rederivation) | $m_\mu/m_e$ --- $\mathrm{Cal}_q$ proxy for $P_{\mathrm{skew}}^{\beta}$ | ${{ qou.computations.q-pinning-50-digit.derived_50_digit.q | precision: 17 }}\ldots$ | :refterm[calibration]{#estimate-status-calibration} (on hold); :refterm[by construction]{#estimate-status-by-construction} |
| Active (Physical-Observations proton pin) | $m_p/m_e$ | $1.1099785827513808\ldots$ | computed, :refterm[conditional]{#estimate-status-conditional} on the muon-ratio relation, :refterm[discrepant]{#estimate-status-discrepant} ($+211.21\;\mathrm{ppb}$, $+9.70\sigma$) |

The two differ by $\approx 11.6$ ppb — the $\mu$–$p$ tension itself. Production compute takes the experimental pin, for one reason: $m_p/m_e$ is known to $0.017$ ppb against the muon ratio's $22$ ppb, so pinning there puts the unavoidable theory residual where it costs least. Anchoring on the muon instead would leave the proton wrong by $\approx 1.4 \times 10^{4}\,\sigma$; anchoring on the proton leaves the muon wrong by $9.5\sigma$. Neither is a free choice, and the arithmetic — not a preference — selects the second.

This is a *precision substitution within one overdetermined datum*, not a fourth calibration and not a redefinition of $\mathrm{Cal}_q$. The canonical triple $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ is unchanged; only the numerical evaluation moves.

Two consequences follow:

- **An $m_\mu$ reproduced at the muon-anchored $q_0$ is not an accuracy result.** It is the calibration restated. Quoting it as a prediction double-counts the input.
- **The two layers must never be mixed inside a single computed quantity.** A number built from an ideal-layer input and an experimental-layer input carries the $11.6$ ppb tension as a silent error term, regardless of how small the final discrepancy looks.

**$\mathrm{Cal}_\pi$ ($P_{\mathrm{avg}}^{\pi}$, proxy $m_\pi$) and $\mathrm{Cal}_q$ proxy $\mathfrak{Q}_\beta$**

$\mathrm{Cal}_\pi$ is the pion-sector bar-even channel $P_{\mathrm{avg}}^{\pi}$ (proxy $m_\pi$). This is independent of $(m_e, q_0)$. The parameter $\mathfrak{Q}_\beta$ proxies $\mathrm{Cal}_q$.

The derived $\mathfrak{Q}_\beta$ fixes the hadronic scale $\mathfrak{E}_0$ via $\mathfrak{Q}_\beta = |\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| \cdot \mathfrak{E}_0$, the convention-D Markov trace of the neutron–proton difference.

- Values and status of the reproduction: see [calibration inputs](#rem:calibration-inputs).
- Higher-order corrections correspond to traces over Khovanov-Rozansky strata.

**Summary table**

| Calibration | Pinned quantity | Cohomological derivation candidate | Status |
|---|---|---|---|
| $\mathrm{Cal}_e$ | $m_e$ | $\mathrm{Li}_2(q^{-2}) / \hbar_q^2$ | :refterm[calibration]{#estimate-status-calibration} (unit) and :refterm[derived]{#estimate-status-derived} (value) |
| $\mathrm{Cal}_q$ | $q_0$ via $m_p/m_e$ (muon pin on hold) | $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ and $F_{\mathrm{Bor}}(q)$ | :refterm[calibration]{#estimate-status-calibration} (proton pin); $\Delta_{\mu p}$ :refterm[open]{#estimate-status-open} |
| $\mathrm{Cal}_\pi$ | $m_\pi$ | independent of $(m_e,q_0)$ | :refterm[calibration]{#estimate-status-calibration} |
| *(derived)* | $\mathfrak{E}_0$ via $\mathfrak{Q}_\beta$ | Khovanov-Rozansky strata | :refterm[open]{#estimate-status-open} |

**Scope exclusions**

This analysis:
- Proposes no fourth calibration.
- Does not claim $q_0$ is cohomologically derived.
- Retains the three-calibration discipline.
- Introduces no fitting inputs.

It structuralizes the framework's calibrations.

**Significance**

The framework aims to reduce the Standard Model's 26 free parameters (19 without neutrino masses and mixing) to a single unit choice, a categorically extracted $q_0$, and a derived hadronic residual.
