# Audit Report — N43 Wave-10: Zero-Fit Double-$\Lambda$ Hypernuclei ($^{\;\;6}_{\Lambda\Lambda}\mathrm{He}$ Nagara Event), $\Xi^-$-Hypernuclei ($^{15}_\Xi\text{C}$ Kiso/Ibuki/Kinka & $^{12}_\Xi\text{Be}$) & Full Strange-Octet ($n, p, \Lambda, \Sigma^-, \Xi^-$) Neutron-Star Threshold Hierarchy

- **Date:** 2026-12-24
- **Branch:** `antigravity/n43-wave10-double-lambda-xi-hypernuclei-and-octet-ns`
- **Lean 4.24.0 Module:** [`QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/DoubleLambdaXiHypernucleiAndOctetNS.lean) (**23** pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` forbidden tokens)
- **Certified Probe:** [`double_lambda_xi_hypernuclei_and_octet_ns_probe.py`](file:///home/antigravity/wt/w10/computations/nuclear/double_lambda_xi_hypernuclei_and_octet_ns_probe.py) (`105-dps` `flint.arb` + `95-dps` `mpmath` cross-check `6.00e-83`, `85-dps` output, `0` float64 literals, `q0Anchor = "proton"`)
- **Certified Witness:** [`double-lambda-xi-hypernuclei-and-octet-ns.witness.json`](file:///home/antigravity/wt/w10/computations/nuclear/double-lambda-xi-hypernuclei-and-octet-ns.witness.json) (`fitted_parameters = 0`, `selected = "none"`, `10/10` assertions PASS)

---

## 1. Zero-Fit Protocol & Upstream QOU Inputs

All parameters are consumed directly from merged zero-fit QOU witnesses (`#18975`, `#18955`, KSRF vector mesons) with **zero new fitted parameters** (`fitted_parameters = 0`, `selected = "none"`):

| Input | Source Witness | QOU Zero-Fit Value | Empirical Reference (Comparison Only) |
| :--- | :--- | :---: | :---: |
| $M_N, M_\Lambda, M_\Sigma, M_\Xi$ | Wave-19 (`#18955`) | `938.91`, `1115.96`, `1177.39`, `1328.80 MeV` | PDG: `938.92`, `1115.68`, `1193.15`, `1318.28` (`Ξ⁻: 1321.71`) |
| $U_S^N(\rho_0), U_V^N(\rho_0), r_0^{\text{FCC}}$ | Wave-5 (`#18975`) | `-437.437 MeV`, `+359.043 MeV`, `1.17206 fm` | Dirac RMF saturation |
| $m_\sigma = 4 m_\pi, m_{\sigma^*}^{\text{GMO}}$ | QOU + Wave-19 | `558.28 MeV`, `871.87 MeV` | $f_0(500)$, $f_0(980)$ |
| $m_\omega^{\text{KSRF}}, m_\phi^{\text{GMO}}$ | KSRF + Wave-19 | `826.07 MeV`, `1063.42 MeV` | PDG: `782.66`, `1019.46 MeV` |
| $R_{\omega N} : R_{\omega\Lambda} : R_{\omega\Xi}$ | Exact $SU(6)$ quark counting | **`3 : 2 : 1`** (`1, 2/3, 1/3`) | Exact conserved baryon current |

---

## 2. Pillar 1 — Double-$\Lambda$ Hypernuclei & The Nagara Event ($^{\;\;6}_{\Lambda\Lambda}\mathrm{He}$)

Using the exact normalized $1s$ Woods–Saxon radial wavefunction of $^{5}_\Lambda\text{He}$ ($B_\Lambda(1s) = 3.481\,\text{MeV}$, contact overlap $\int \rho_{1s}^2 d^3r = 0.00707\,\text{fm}^{-3}$) and exact s-wave finite-range Yukawa overlaps $J(m)$ for $\sigma(558\,\text{MeV})$, $\omega(826\,\text{MeV})$, $\sigma^*(872\,\text{MeV})$, and $\phi(1063\,\text{MeV})$ on Wave-5/Wave-9's unified `unified_eta_zm_QOU` RMF arm ($\zeta_f = \eta_{\text{TV}}(q_0), \xi_{\omega\rho} = z_m(q_0)$):

| Meson-Exchange Arm (`unified_eta_zm_QOU`, `selected = "none"`) | $\Delta B_{\Lambda\Lambda}$ (Yukawa) | Nagara Pull (`0.67 ± 0.17 MeV`) | $\Delta B_{\Lambda\Lambda}$ (Contact) | $B_{\Lambda\Lambda}(^{\;\;6}_{\Lambda\Lambda}\mathrm{He})$ | $H$-Dibaryon Upper Bound $B_H$ |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`sigma_omega_only`** (standard $\sigma, \omega$) | **`+0.670 MeV`** | **`-0.000σ`** | `+1.099 MeV` | `7.632 MeV` | `≤ 7.63 MeV` |
| `sigma_omega_phi_SU6_no_sigstar` ($\phi$ without $\sigma^*$) | `-1.216 MeV` | `-11.09σ` (repulsive!) | `-0.795 MeV` | `5.747 MeV` | Over-repulsive ablation |
| **`SU6_phi_plus_SU6_sigstar_2over9`** (exact $SU(6)$ $R_\phi^2 = R_{\sigma^*}^2 = 2/9$) | **`+0.530 MeV`** | **`-0.82σ`** | `+0.995 MeV` | **`7.492 MeV`** | **`≤ 7.49 MeV`** |
| `SU6_phi_plus_zm_sigstar_half_zm2` ($R_{\sigma^*}^2 = \frac{1}{2} z_m^2$) | `+0.259 MeV` | `-2.42σ` | **`+0.717 MeV`** (`+0.28σ`) | `7.221 MeV` | `≤ 7.22 MeV` |
| `SU6_phi_plus_sigstar_zm_over_3` ($R_{\sigma^*}^2 = z_m/3$) | `+0.389 MeV` | `-1.66σ` | `+0.850 MeV` | `7.351 MeV` | `≤ 7.35 MeV` |

**Physical Conclusion:** Adding hidden-strangeness $\phi$-meson repulsion ($R_\phi^2 = 2/9$, required to solve the neutron-star hyperon puzzle in `#19020`) without $\sigma^*$ drives $\Delta B_{\Lambda\Lambda}$ strongly negative (`-1.22 MeV`), reproducing Schaffner et al. (1994). Including its exact $SU(6)$ scalar partner $\sigma^*$ ($R_{\sigma^*}^2 = 2/9$) partially cancels $\phi$ repulsion and lands at **`ΔB_{ΛΛ} = +0.530 MeV` (`-0.82σ` on Nagara `0.67 ± 0.17 MeV`)**, cleanly ruling out a deeply bound $H$-dibaryon ($B_H \le 7.49\,\text{MeV}$).

---

## 3. Pillar 2 — $\Xi^-$-Hypernuclei ($^{15}_\Xi\text{C}$ Kiso/Ibuki/Kinka & $^{12}_\Xi\text{Be}$ J-PARC E05/E07)

Because $\Xi$ carries one light quark versus two in $\Lambda$, exact light-quark halving $R_{\sigma\Xi} = \frac{1}{2} z_m(q_0) = 0.30634$ with $R_{\omega\Xi} = 1/3$ gives the exact algebraic identity proved in Lean (`threeU_xi_exact_half_lambda`):
$$U_\Xi^{\text{QOU}}(\rho_0) = \frac{1}{2} U_\Lambda^{\text{QOU}}(\rho_0) = \mathbf{-14.325\,\text{MeV}}.$$
Solving the radial Schrödinger equation with QOU Woods–Saxon + exact uniform-sphere attractive Coulomb potential for $^{15}_\Xi\text{C}$ ($^{14}\text{N}+\Xi^-$) and $^{12}_\Xi\text{Be}$ ($^{11}\text{B}+\Xi^-$):

| Zero-Fit Scalar Arm (`selected = "none"`) | $U_\Xi(\rho_0)$ [MeV] | $^{15}_\Xi\text{C}$ $1s$ (full / nuc-only) | $^{15}_\Xi\text{C}$ $1p$ (full) | Ibuki (`1.27±0.21`) / Kiso (`1.03±0.18`) / Kinka (`8.00±0.77`) | $^{12}_\Xi\text{Be}$ $1s$ |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`qou_half_zm_exact`** ($\frac{1}{2} z_m(q_0)$) | **`-14.325`** | **`7.749`** / `3.806 MeV` | **`1.160 MeV`** | **`-0.53σ` / `+0.72σ` / `-0.33σ`** | **`5.798 MeV`** (E885: `4.5–6.3`) |
| `qou_1over3_q0inv` ($\frac{1}{3} q_0^{-1}$) | `-11.684` | `6.112` / `2.346 MeV` | `0.716 MeV` | `-2.64σ` / `-1.75σ` / `-2.45σ` | `4.367 MeV` |
| `qou_1over3_sqrt_MN_MXi` | `-2.887` | `1.928` / unbound | `0.384 MeV` | `-4.22σ` / `-3.59σ` / `-7.89σ` | `1.075 MeV` |
| `pure_SU6_1over3` (naive $1/3$) | `-26.131` | `16.030` / `11.697 MeV` | `5.758 MeV` | `+21.4σ` / `+26.3σ` / `+10.4σ` (**FALSIFIED**) | `13.352 MeV` |

---

## 4. Pillar 3 — Full Strange-Octet ($n, p, \Lambda, \Sigma^-, \Xi^-$) Neutron-Star Threshold Hierarchy & Deleptonization

Solving exact weak $\beta$-equilibrium ($\mu_\Lambda = \mu_n$, $\mu_{\Xi^-} = \mu_{\Sigma^-} = \mu_n + \mu_e$) with exact $SU(6)$ $\phi$-meson hidden-strangeness couplings ($g_{\phi\Lambda} : g_{\phi\Sigma} : g_{\phi\Xi} = 1 : 1 : 2$) across all three Wave-5 RMF arms:

| Wave-5 RMF Arm | $n_\Lambda^{\text{onset}}$ [$\rho_0$] | $n_{\Xi^-}^{\text{onset}}$ (QOU / PDG) [$\rho_0$] | $n_{\Sigma^-}^{\text{onset}}$ ($U_\Sigma = +60.7\,\text{MeV}$) | $n_{\Sigma^-}^{\text{onset}}$ (Pauli $R_{\omega\Sigma}=1$, $U_\Sigma = +67.4\,\text{MeV}$) | Hierarchy |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`bb_vac_stable_zeta_eta_hp_zm`** | **`2.150`** (`0.319 fm⁻³`) | **`2.794` / `2.666`** | `3.502` (PDG) / `3.034` (QOU) | **Suppressed (`> 9 ρ_0`)** | $\Lambda < \Xi^- < \Sigma^-$ (suppressed) |
| `bb_vac_stable_zeta_h0_hp_invq0` | `2.337` (`0.347 fm⁻³`) | `3.294` / `3.106` | `3.682` / `3.181` | `7.202` / `5.455` | $\Lambda < \Xi^- < \Sigma^-$ (suppressed) |
| `linear_walecka_qou_rho` | `1.813` (`0.269 fm⁻³`) | `2.183` / `2.109` | `3.579` / `3.095` | **Suppressed (`> 9 ρ_0`)** | $\Lambda < \Xi^- < \Sigma^-$ (suppressed) |

**Coupled `npeμΛΞ⁻` Deleptonization (`bb_vac_stable_zeta_eta_hp_zm`):**
Once $\Xi^-$ populates above `2.79 ρ_0`, its negative charge replaces electrons and muons ($Y_{\text{lep}} < Y_p$):
- At `4.67 -> 5.70 -> 6.77 ρ_0`, $Y_{\Xi^-}$ rises `0.058 -> 0.072 -> 0.082`, dropping $\mu_e$ by **`Δμ_e = 21.4 -> 29.8 -> 37.5 MeV`** relative to `npeμΛ` and holding Pauli-repelled $\Sigma^-$ **`91–105 MeV` below threshold** across the entire neutron-star core, with full 7-species Gibbs–Duhem Euler identity verified to `< 1e-13`.

*(Note on Wave-9 `#19020` cross-reference: Wave-9's TOV curves and $M_{\max} = 2.062\,M_\odot$ solved `npeμΛ` accurately across the full grid, while its diagnostic onset bisection checked post-equilibrium `μ_n - μ_Λ` rather than `y_Λ = 0` background `d0`; Wave-10 certifies the exact `y_Λ = 0` background onset `n_Λ = 2.150 ρ_0` matching Glendenning & Moszkowski 1991 / Weissenborn et al. 2012.)*

---

## 5. Stage-T2 Lean 4.24.0 Formalization (`QOU.Nuclear.DoubleLambdaXiHypernucleiAndOctetNS`)

**23 theorems**, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `critical=0, major=0, minor=0`:
- **§1 (5 theorems):** Exact $SU(6)$ $3:2:1$ vector progression, vector midpoint identity, exact half-$\Lambda$ light-quark identity `2 U_Ξ = U_Λ`, strict shallower boundness `U_Λ < U_Ξ < 0`, and repulsive $\Sigma$ criterion.
- **§2 (7 theorems):** $\Delta B_{\Lambda\Lambda}$ additivity, strict attractiveness iff, $(\sigma, \omega) + (\sigma^*, \phi)$ sector split, $\phi$ reduction & $\sigma^*$ enhancement inequalities, exact Nagara $H$-dibaryon stability criterion, and weak-attraction upper bound on $B_H$.
- **§3 (3 theorems):** Exact Coulomb well deepening, Coulomb binding enhancement, and neutron-rich $\Xi^-/\Xi^0$ isovector splitting.
- **§4 (3 theorems):** Exact $\mu_{\Xi^-} - \mu_\Lambda = \mu_e$, $\mu_{\Xi^-} = \mu_{\Sigma^-}$, and flagship **7-species `npeμΛΣ⁻Ξ⁻` Euler identity** `∑ ρ_i μ_i = ρ_B μ_n`.
- **§5 (5 theorems):** Strict $\mu_e$ boost, exact $\Sigma^-$ suppression threshold criterion `U_{Σ^-} > U_{Ξ^-} + (M_Ξ - M_Σ) -> n_{Ξ^-} < n_{Σ^-}`, double isovector repulsion of $\Sigma^-$, exact $\Lambda$-first precedence criterion, and exact charge-neutrality deleptonization theorem `ρ_e + ρ_μ < ρ_p`.

---

## 6. Literature References

1. **J. Schaffner, C. B. Dover, A. Gal, C. Greiner, D. J. Millener, and H. Stöcker**, *Multiply strange nuclear systems*, Ann. Phys. (N.Y.) **235** (1994) 35–76.
2. **P. Khaustov et al. (BNL E885)**, *Evidence of $\Xi$ hypernuclear production in the $^{12}\text{C}(K^-, K^+)^{12}_\Xi\text{Be}$ reaction*, Phys. Rev. C **61** (2000) 054603.
3. **H. Takahashi et al. (KEK E373 Nagara)**, *Observation of a $^{\;\;6}_{\Lambda\Lambda}\text{He}$ double hypernucleus*, Phys. Rev. Lett. **87** (2001) 212502.
4. **H. Noumi et al.**, *$\Sigma$-nucleus potential in $A = 28$*, Phys. Rev. Lett. **89** (2002) 072301.
5. **Y. Fujiwara, Y. Suzuki, and C. Nakamoto**, *Baryon-baryon interactions in the $SU_6$ quark model and their applications to light nuclear systems*, Prog. Part. Nucl. Phys. **58** (2007) 439–520.
6. **S. Weissenborn, D. Chatterjee, and J. Schaffner-Bielich**, *Hyperons and massive neutron stars: vector repulsion and $SU(3)$ symmetry*, Nucl. Phys. A **881** (2012) 62–77.
7. **J. K. Ahn et al. (KEK E373)**, *Double-$\Lambda$ hypernuclei observed in a hybrid emulsion experiment*, Phys. Rev. C **88** (2013) 014003.
8. **K. Nakazawa et al. (Kiso)**, *The first evidence of a deeply bound state of $\Xi^--^{14}\text{N}$ system*, Prog. Theor. Exp. Phys. **2015** (2015) 033D02.
9. **A. Gal, E. V. Hungerford, and D. J. Millener**, *Strangeness in nuclear physics*, Rev. Mod. Phys. **88** (2016) 035004.
10. **S. H. Hayakawa et al. (J-PARC E07 Ibuki)**, *Observation of Coulomb-assisted nuclear bound state of $\Xi^--^{14}\text{N}$ system*, Phys. Rev. Lett. **126** (2021) 062501.
11. **M. Yoshimoto et al. (J-PARC E07 Irrawaddy)**, *First observation of a nuclear $s$-state of $\Xi$ hypernucleus $^{15}_\Xi\text{C}$*, Prog. Theor. Exp. Phys. **2021** (2021) 073D02.
12. **E. Friedman and A. Gal**, *Constraints on $\Xi^-$ nuclear interactions from capture events in emulsion*, Phys. Lett. B **820** (2021) 136555.
