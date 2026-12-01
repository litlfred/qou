The three-calibration discipline ([Three-calibration discipline ($m_e$, $m_\mu$, $m_\pi$) aligned to (co)homological data](#def:three-calibration-discipline)) uses $m_e$, $m_\mu/m_e$, and $m_\pi$ as CODATA/PDG inputs. It maps them bijectively to three cohomological data of the Bring Hodge structure $H^1 = 2(W \otimes \mathrm{sgn})$ ([sign-twisted module](#rem:equivariant-hodge-moduli-calibration-reading)): the $W$-plane scale, the $W$-plane modulus, and the orthogonal $\mathrm{Vol}(\mathrm{Hopf})=0$ :refterm[meson]{#categorical-meson} class. This remark states the epistemic status of each input.

The parameter $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$ proxies CAL-2 (the :refterm[neutron]{#categorical-neutron} $\beta$-sector bar-skew channel $P_{\mathrm{skew}}^{\beta}$). It is not a fourth calibration. The CAL-2 modulus is most precisely pinned by $m_\mu/m_e$. Reproducing $\mathfrak{Q}_\beta$ from $q_0$ provides a $0.17\%$ cross-check. CAL-3 is the pion-sector bar-even channel $P_{\mathrm{avg}}^{\pi}$ (proxy $m_\pi$).

No fourth calibration or numerological substitution is introduced. The clauses of [Exactly three calibration inputs](#conj:three-calibration-inputs) remain in force.

## CAL-1 ($m_e$) — unit choice + cohomological period

CAL-1 has two roles:

| Role | Type | Status |
|---|---|---|
| Unit of mass (MeV $\leftrightarrow$ natural units) | dimensional convention | :refterm[calibration]{#estimate-status-calibration} (unit) |
| Numerical value $m_e(\text{natural}) = \mathrm{Li}_2(q^{-2}) / \hbar_q^2 \approx 112$ | dimensionless | :refterm[derived]{#estimate-status-derived} |

The framework requires the conversion factor $m_e(\text{MeV})/m_e(\text{natural}) \approx 4.57 \times 10^{-3}$ MeV. This is a unit choice, not a fundamental constant.

## CAL-2 ($m_p/m_e$ active proton pin; $m_\mu/m_e$ muon pin on hold) --- aether $q_0$ pin

In the ideal three-calibration formulation, CAL-2 specifies $q_0$ via $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$, where $4_1$ is the amphichiral Higgs period-coupling knot while the muon's own three-strand carrier is $\sigma_0^4\sigma_1^{-1} \to T(2,4)$ (with $T(2,5)$ retained as the two-strand backup). In all active evaluations, the muon-ratio pin is **on hold** pending rederivation of the $4_1$ period coupling from the three-strand muon braid word, and $q_0$ is anchored solely on the proton-to-electron ratio $m_p/m_e$:

- $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) = 6\,\Lambda(\pi/3) \approx 2.0299$ is pure cohomology (no CODATA input).
- $\hbar_q = (q-1)/q$ is pure algebra (no CODATA input).
- The on-hold ideal-layer muon root $q_0^{(\mu)} \approx {{ qou.computations.q-pinning-50-digit.derived_50_digit.q | precision: 6 }}$ solves $\mathrm{Vol}(4_1)/\hbar_q^2 =$ ${{ qou.computations.q-pinning-50-digit.calibration_inputs.m_mu_over_e_str | precision: 10 }}$, whereas the active proton pin solves $2(\mathrm{Vol}(4_1)/\hbar_q^2)F_{\mathrm{Bor}}(q) - 12 = m_p/m_e$ at $q_0^{(p)} \approx 1.1099785827513808$.

Under the on-hold muon pin, $m_\mu = m_e \times \mathrm{Vol}(4_1)/\hbar_q^2$ is tautological by construction; under the active proton pin $q_0^{(p)}$, $m_\mu$ is computed rather than input, but it rests on the muon-ratio relation, which is kept as a calibration and is not derived; it is therefore :refterm[conditional]{#estimate-status-conditional} and, at $+211.21\;\mathrm{ppb}$ ($+9.70\,\sigma_{\mathrm{exp}}$ vs CODATA), :refterm[discrepant]{#estimate-status-discrepant}. Originally, the ideal-layer formula motivated the muon relation through the self-duality of the Higgs period knot $4_1$, whose Neumann--Zagier complex volume is real ([The self-dual Higgs ($4_1$) has a real complex volume ($\mathrm{CS}=0$)](../braids-and-knots/self-dual-higgs-real-volume.md)). In contrast, the proton pins $m_p/m_e$ through the Borromean binding endomorphism $F_{\mathrm{Bor}}(q)$. The residual $\mu$--$p$ tension ($\approx 11.6$ ppb in $q_0$) is the genuine aether floor. The neutron-decay observable does **not** supply an independent third determination of the same modulus, and the $\mu$--$p$ tension is **not** a three-way consistency test. Both would follow from the point $q^{*}$ of [The $S = 0$ point $q^{*}$ is conditional on $c_3^{\mathrm{even}} = -\mathrm{Vol}(4_1)$](../mass-theory/rem-qstar-decay-sector-q0.md) coinciding with neither mass pin nor their precision-weighted mean, were that argument not circular: $q^{*}$ is *defined* as the root of $S(q) = c_3(q) + \mathrm{Vol}(4_1)$, so locating it presupposes $c_3^{\mathrm{even}} = -\mathrm{Vol}(4_1)$ --- the hypothesis such a test would have to be independent of. It is independent of the two *mass* pins, which is a different and weaker statement.

Quantitatively, $q^{*}$'s placement carries no information beyond $\mathrm{Vol}(4_1)$'s own value. Every constant $V$ in the window $(-c_3(\mu), -c_3(\mathfrak{p})) = (2.0202, 2.0693)$ puts a zero between the anchors, and as $V$ sweeps that window $q^{*}_V$ sweeps the whole anchor interval; $\mathrm{Vol}(4_1) = 2.0299$ sits $80.30\%$ of the way from the proton end, which is exactly the "$\approx 80.3\%$ muon-ward" figure quoted for $q^{*}$. The placement is a restatement of $c_3(q_0) \approx -\mathrm{Vol}(4_1)$ to $0.48\%$, not a decay-sector preference.

So the aether rests on **two** pins, and the $\mu$–$p$ tension ($\approx 11.6$ ppb) is a two-way tension. What the decay sector does supply is a genuine falsifiable lever of a different kind: $dq^{*}/d\mathfrak{Q}_\beta \approx -0.539$, so a sharper neutron $Q$-value sharpens $q^{*}$ — but sharpening a quantity defined by an assumed offset tests the offset, not the modulus.

### Which pin the numbers actually use

The paragraph above argues that the muon is the *structurally* preferred anchor. It is not the pin the computed values use.

| Layer | Pins $q_0$ on | $q_0$ | Status of $m_\mu$ |
|---|---|---|---|
| Ideal (on hold pending $T(2,4)$ rederivation) | $m_\mu/m_e$ --- CAL-2 proxy for $P_{\mathrm{skew}}^{\beta}$ | ${{ qou.computations.q-pinning-50-digit.derived_50_digit.q | precision: 17 }}\ldots$ | :refterm[calibration]{#estimate-status-calibration} (on hold); :refterm[by construction]{#estimate-status-by-construction} |
| Active (Physical-Observations proton pin) | $m_p/m_e$ | $1.1099785827513808\ldots$ | computed, :refterm[conditional]{#estimate-status-conditional} on the muon-ratio relation, :refterm[discrepant]{#estimate-status-discrepant} ($+211.21\;\mathrm{ppb}$, $+9.70\sigma$) |

The two differ by $\approx 11.6$ ppb — the $\mu$–$p$ tension itself. Production compute takes the experimental pin, for one reason: $m_p/m_e$ is known to $0.017$ ppb against the muon ratio's $22$ ppb, so pinning there puts the unavoidable theory residual where it costs least. Anchoring on the muon instead would leave the proton wrong by $\approx 1.4 \times 10^{4}\,\sigma$; anchoring on the proton leaves the muon wrong by $9.5\sigma$. Neither is a free choice, and the arithmetic — not a preference — selects the second.

This is a *precision substitution within one overdetermined datum*, not a fourth calibration and not a redefinition of CAL-2. The canonical triple is unchanged; only the numerical evaluation moves.

Two consequences follow:

- **An $m_\mu$ reproduced at the muon-anchored $q_0$ is not an accuracy result.** It is the calibration restated. Quoting it as a prediction double-counts the input.
- **The two layers must never be mixed inside a single computed quantity.** A number built from an ideal-layer input and an experimental-layer input carries the $11.6$ ppb tension as a silent error term, regardless of how small the final discrepancy looks.

## CAL-3 ($P_{\mathrm{avg}}^{\pi}$, proxy $m_\pi$) and CAL-2 proxy $\mathfrak{Q}_\beta$

CAL-3 is the pion-sector bar-even channel $P_{\mathrm{avg}}^{\pi}$ (proxy $m_\pi$). This is independent of $(m_e, q_0)$. The parameter $\mathfrak{Q}_\beta$ proxies CAL-2.

The derived $\mathfrak{Q}_\beta$ fixes the hadronic scale $\mathfrak{E}_0$ via $\mathfrak{Q}_\beta = |\Delta(\mathrm{net})| \cdot \mathfrak{E}_0$.

- The leading-order $\Delta$ base $\mathfrak{Q}_\beta = |\varepsilon(\Delta)| \cdot \mathfrak{E}_0$ evaluates $\varepsilon$ as the Markov trace at $z = q^3/(q^2+1)$. With the tower-summed $\mathfrak{E}_0$ this gives $0.4491$ MeV, a $-42.59\%$ residual ($0.4447$ MeV with the order-zero $\mathfrak{E}_0$), with the $z = q^3/(q^2+1)$ $c_k$ ladder still open. The scored value applies the $T^3$ weight split of the $z = q^3/(q^2+1)$ trace to the $\gamma\gamma$ base $V^3 = (\sigma_0\sigma_1^{-1})^3$ and gives $\mathfrak{Q}_\beta \approx 0.3254$ MeV ($-58.40\%$) ([Symbolic $Q$-value of free neutron decay](../nuclear-interactions/neutron-qvalue-symbolic.md)). The $\Delta$ value is kept as an unscored comparison.
- The +0.17% match of the retired Form A ($\varepsilon$ weighting every basis element by $1$, the trace at $z = 1$) is either a truncation residual or an aether artefact. It is kept only as a historical cross-check.
- Higher-order corrections correspond to traces over Khovanov-Rozansky strata.

## Summary table

| CAL | Pinned quantity | Cohomological derivation candidate | Status |
|---|---|---|---|
| CAL-1 | $m_e$ | $\mathrm{Li}_2(q^{-2}) / \hbar_q^2$ | :refterm[calibration]{#estimate-status-calibration} (unit) and :refterm[derived]{#estimate-status-derived} (value) |
| CAL-2 | $q_0$ via $m_p/m_e$ (muon pin on hold) | $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ and $F_{\mathrm{Bor}}(q)$ | :refterm[calibration]{#estimate-status-calibration} (proton pin); $\Delta_{\mu p}$ :refterm[open]{#estimate-status-open} |
| CAL-3 | $m_\pi$ | independent of $(m_e,q_0)$ | :refterm[calibration]{#estimate-status-calibration} |
| *(derived)* | $\mathfrak{E}_0$ via $\mathfrak{Q}_\beta$ | Khovanov-Rozansky strata | :refterm[open]{#estimate-status-open} |

## Scope exclusions

This analysis:
- Proposes no fourth calibration.
- Does not claim $q_0$ is cohomologically derived.
- Retains the no-fourth-CAL discipline.
- Introduces no fitting inputs.

It structuralizes the framework's calibrations.

## Significance

The framework aims to reduce the Standard Model's 19 free parameters to a single unit choice, a categorically extracted $q_0$, and a derived hadronic residual.
