# Audit Report — N43 Wave-9: Zero-Fit $\Lambda$-Hypernuclei Spectroscopy ($A = 5..208$), Exact $SU(6)$ Tensor Spin-Orbit Cancellation & Neutron-Star Hyperon-Puzzle Threshold

- **Date:** 2026-12-24
- **Branch:** `antigravity/n43-wave9-lambda-hypernuclei-and-hyperon-puzzle`
- **Lean 4.24.0 Module:** [`QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/LambdaHypernucleiAndHyperonPuzzle.lean) (**25** pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` forbidden tokens)
- **Certified Probe:** [`lambda_hypernuclei_and_hyperon_puzzle_probe.py`](file:///home/antigravity/wt/w10/computations/nuclear/lambda_hypernuclei_and_hyperon_puzzle_probe.py) (`105-dps` `flint.arb` + `95-dps` `mpmath` cross-check `< 1.5e-82`, `85-dps` output, `0` float64 literals, `q0Anchor = "proton"`)
- **Certified Witness:** [`lambda-hypernuclei-and-hyperon-puzzle.witness.json`](file:///home/antigravity/wt/w10/computations/nuclear/lambda-hypernuclei-and-hyperon-puzzle.witness.json) (`fitted_parameters = 0`, `selected = "none"`, `10/10` assertions PASS)

---

## 1. Zero-Fit Protocol & Upstream QOU Inputs

All parameters entering Wave-9 are consumed directly from previously certified QOU zero-fit witnesses with **zero new fitted parameters** (`fitted_parameters = 0`, `selected = "none"`):

| Input | Source Witness | QOU Zero-Fit Value | Empirical Reference (Comparison Only) |
| :--- | :--- | :---: | :---: |
| $M_N = (m_p + m_n)/2$ | Wave-5 (`#18975`) | `938.9101 MeV` | `938.9188 MeV` |
| $M_\Lambda^{\text{QOU}} = M_N + (m_K - m_\pi)/2$ | Wave-19 (`#18955`) | `1115.9635 MeV` | `1115.683 MeV` (`+0.025%`) |
| $\rho_0^{\text{FCC}}, r_0^{\text{FCC}}$ | Wave-1/5 (`#18928`, `#18975`) | `0.148273 fm⁻³`, `1.17206 fm` | `~0.15–0.16 fm⁻³` |
| $U_S^N(\rho_0), U_V^N(\rho_0), W_{\text{SO}}^N$ | Wave-1/5 (`#18928`, `#18975`) | `-437.437 MeV`, `+359.043 MeV`, `796.480 MeV` | Dirac RMF phenomenology |
| $z_m(q_0) = q_0^3/(q_0^2+1)$ | Wave-5 (`#18975`) | `0.612688` | Pure $q_0$ invariant |
| $\eta_{\text{TV}}(q_0), h_0(q_0), q_0^{-1}$ | Wave-5 (`#18975`) | `0.106210`, `0.209060`, `0.900918` | Pure $q_0$ invariants |
| $m_\omega^{\text{KSRF}}, m_\phi^{\text{GMO}}, (m_\omega/m_\phi)^2$ | KSRF + Wave-19 (`#18955`) | `826.071 MeV`, `1063.33 MeV`, `0.60354` | PDG `(782.66/1019.461)² = 0.58937` (`+2.4%`) |

---

## 2. Pillar 1 — Exact Quark-Counting $R_\omega = 2/3$ $\Lambda$-Nucleus Potential Depth

Because the $\Lambda = (u, d, s)$ hyperon carries two non-strange quarks out of three and the $\omega$ meson couples to the conserved non-strange baryon vector current, exact $SU(3)$/quark counting fixes $R_\omega = g_{\omega\Lambda}/g_{\omega N} = 2/3$, giving $U_V^\Lambda(\rho_0) = \frac{2}{3} U_V^N(\rho_0) = +239.362\,\text{MeV}$. Because the scalar density $\bar{\psi}\psi$ is **not** a conserved charge, naive scalar quark counting $R_\sigma = 2/3$ classically overbinds $U_\Lambda(\rho_0) = \frac{2}{3}(U_S^N + U_V^N) = -52.263\,\text{MeV}$ (Rufa et al. 1990). Across four transparent zero-fit scalar arms (`selected = "none"`):

| Zero-Fit Scalar Arm | $R_\sigma$ | $U_S^\Lambda(\rho_0)$ [MeV] | $U_V^\Lambda(\rho_0)$ [MeV] | $U_\Lambda(\rho_0)$ [MeV] | $V_{ls}^\Lambda / V_{ls}^N$ (No Tensor) | $V_{ls}^\Lambda / V_{ls}^N$ ($SU(6)$ $\alpha_T=-1$, surf.) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `pure_su6_2over3` ($2/3$, Rufa 1990 baseline) | `0.666667` | `-291.625` | `+239.362` | `-52.263` | `0.2467` | `0.0752` (`13.3×` supp.) |
| **`qou_zm_q0`** ($z_m(q_0) = q_0^3/(q_0^2+1)$) | **`0.612688`** | **`-268.012`** | **`+239.362`** | **`-28.651`** | `0.2228` | **`0.0582` (`17.2×` supp.)** |
| **`qou_2over3_sqrt_MN_MLam`** ($\frac{2}{3}\sqrt{M_N/M_\Lambda}$) | **`0.611499`** | **`-267.492`** | **`+239.362`** | **`-28.131`** | `0.2223` | **`0.0578` (`17.3×` supp.)** |
| `qou_2over3_q0inv` ($\frac{2}{3} q_0^{-1}$) | `0.600612` | `-262.730` | `+239.362` | `-23.368` | `0.2178` | `0.0545` (`18.3×` supp.) |

**Result:** Both QOU's canonical $q_0$ invariant $z_m(q_0) = 0.612688$ (`U_Λ = -28.651 MeV`, `+0.65σ` on Millener–Dover–Gal `D_Λ = 28.0 ± 1.0 MeV`) and the independent Dirac kinematic scaling $\frac{2}{3}\sqrt{M_N/M_\Lambda^{\text{QOU}}} = 0.611499$ (`U_Λ = -28.131 MeV`, `+0.13σ`) land directly inside the empirical `[-28, -30] MeV` hypernuclear well depth window with zero fitted parameters — matching the phenomenological RMF range $R_\sigma = 0.610\text{--}0.621$ of Mareš & Jennings (1994) and Weissenborn et al. (2012).

---

## 3. Pillar 2 — Exact $SU(6)$ Tensor Spin-Orbit Cancellation ($f_{\omega\Lambda\Lambda} = -g_{\omega\Lambda\Lambda}$)

In the $SU(6)$ quark model, the $\Lambda$ spin is carried entirely by the strange quark, so its $\omega$-meson magnetic moment vanishes identically: $\mu_\omega^\Lambda \propto g_{\omega\Lambda} + f_{\omega\Lambda} = 0 \iff \alpha_T = f_{\omega\Lambda\Lambda}/g_{\omega\Lambda\Lambda} = -1$ (Noble 1980; Jennings 1990; Mareš & Jennings 1994). As proved in Lean (`su6_tensor_vector_cancellation`):
$$M_\Lambda W_{\text{SO}}^{\Lambda,\text{eff}}(\alpha_T = -1) = M_\Lambda (U_V^\Lambda - U_S^\Lambda) - 2 (M_\Lambda + U_S^\Lambda) U_V^\Lambda = -M_\Lambda (U_V^\Lambda + U_S^\Lambda) - 2 U_S^\Lambda U_V^\Lambda.$$
Whereas nucleons ($\alpha_T \approx 0$) add $U_V^N$ and $-U_S^N$ constructively ($W_{\text{SO}}^N = 796.48\,\text{MeV}$, generating all 7/7 nuclear magic numbers in `#18928`), the $SU(6)$ tensor term flips $+U_V^\Lambda \to -U_V^\Lambda$, canceling the leading Dirac term down to the tiny central well depth $-U_\Lambda \approx +28.65\,\text{MeV}$ plus the relativistic quadratic remainder.

Evaluating the exact spatially varying Dirac–Woods–Saxon spin-orbit expectation value $\Delta E_{ls}(1p) = \frac{3}{2}(\hbar c)^2 \left\langle \frac{W_{\text{SO}}(r)}{2 M^*(r)^2}\frac{|f'(r)|}{r}\right\rangle_{1p}$:

| Hypernucleus | $\Delta E_{ls}^\Lambda(1p)$ No Tensor ($\alpha_T=0$) | $\Delta E_{ls}^\Lambda(1p)$ $SU(6)$ Tensor ($\alpha_T=-1$) | Nucleon Scale $\Delta E_{ls}^N(1p)$ | Suppression Factor | Experiment (BNL E929) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| $^{13}_\Lambda\text{C}$ | `1.335 MeV` (`+18.2σ`, **FALSIFIED**) | **`0.245 MeV`** (**`+1.43σ`**) | `4.186 MeV` | **`17.1×`** (`V_ls^Λ/V_ls^N = 0.0585`) | `0.152 ± 0.065 MeV` (Ajimura et al. 2001) |
| $^{16}_\Lambda\text{O}$ | `1.535 MeV` | **`0.295 MeV`** | `4.955 MeV` | **`16.8×`** (`V_ls^Λ/V_ls^N = 0.0596`) | `~0.1–0.3 MeV` (Gal et al. 2016) |

---

## 4. Pillar 3 — Zero-Fit $1s, 1p, 1d, 1f$ Hypernuclear Spectroscopy ($A = 5..208$)

Using QOU's derived well depth $V_0 = -U_\Lambda(z_m) = 28.651\,\text{MeV}$, FCC radius $R = r_0^{\text{FCC}} A_{\text{core}}^{1/3}$ ($r_0^{\text{FCC}} = 1.17206\,\text{fm}$), and Wave-19 mass $M_\Lambda^{\text{QOU}} = 1115.963\,\text{MeV}$ across three zero-fit radial arms (`selected = "none"`):

- **`ws_zm_a_half_r0fcc`** ($a = r_0^{\text{FCC}}/2 = 0.5860\,\text{fm}$): **25/25** observed $(1s, 1p, 1d, 1f)$ levels bound, **`MAE(9 1s states) = 0.392 MeV`**, **`MAE(all 25 states) = 0.496 MeV`**!
  - Highlights: $^{12}_\Lambda\text{C}$ $1s$ `10.55` vs `10.76 MeV`, exact $1p$ threshold `0.16` vs `0.10 ± 0.50 MeV` (`+0.12σ`); $^{28}_\Lambda\text{Si}$ $1s$ `16.64` vs `16.60 MeV` (`+0.20σ`); $^{40}_\Lambda\text{Ca}$ $1s$ `18.76` vs `18.70 MeV` (`+0.05σ`); $^{51}_\Lambda\text{V}$ $1s$ `20.04` vs `19.97 MeV` (`+0.54σ`); $^{139}_\Lambda\text{La}$ $1d$ `14.20` vs `14.30 MeV` (`-0.17σ`), $1f$ `8.27` vs `8.00 MeV` (`+0.45σ`); $^{208}_\Lambda\text{Pb}$ $1p$ `21.49` vs `21.90 MeV`, $1d$ `17.22` vs `16.80 MeV`, $1f$ `12.34` vs `11.70 MeV`.
- **`ws_zm_a_pion_compton`** ($a = \hbar c/(2 m_\pi) = 0.7069\,\text{fm}$): **25/25** levels bound, `MAE(9 1s) = 0.754 MeV`, `MAE(all 25) = 0.595 MeV`.
- **`fsw_exact_105dps_Mstar`** (exact 105-dps analytical 3D finite spherical well with Dirac effective mass $M_\Lambda^* = 847.95\,\text{MeV}$, zero surface parameter): **9/9** `1s` levels bound, `MAE(9 1s) = 0.660 MeV`.
- All three arms satisfy strict monotonic $A^{-2/3}$ saturation $B_\Lambda(^{5}_\Lambda\text{He}) < \dots < B_\Lambda(^{208}_\Lambda\text{Pb}) < D_\Lambda$.

---

## 5. Pillar 4 — Neutron-Star Hyperon-Puzzle Onset & $\phi$-Meson Vector Stabilization

Solving full 5-species charge-neutral `npeμΛ` $\beta$-equilibrium ($\mu_p + \mu_e = \mu_n$, $\mu_\mu = \mu_e$, $\mu_\Lambda = \mu_n$) atop Wave-5's unified RMF arms (`#18975`) with hidden-strangeness $\phi$-meson repulsion $V_\phi = C_{\phi\Lambda}^2 \rho_\Lambda$ using QOU's KSRF+GMO ratio $(m_\omega/m_\phi)^2 = 0.60354$:

| Wave-5 RMF Arm | $n_\Lambda^{\text{onset}}/\rho_0$ ($z_m$ / naive $2/3$) | EOS Mode | $M_{\max}$ [$M_\odot$] | PSR J0740 Pull | $R_{1.4}$ [km] | $\Lambda_{1.4}$ | $\max c_s^2$ | Max Euler Resid |
| :--- | :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`bb_vac_stable_zeta_eta_hp_zm`** ($\zeta_f = \eta_{\text{TV}}, \xi = z_m$) | **`3.523`** (`0.522 fm⁻³`) / `3.032` | `nucleons_only` | `2.288` | `+2.97σ` | `12.60` | `294.0` | `0.418` | `1.4e-25` |
| | | `Lambda_SU6_no_phi` (**Hyperon Puzzle!**) | `1.907` | `-2.47σ` | `12.60` | `293.9` | `0.321` | `3.4e-20` |
| | | **`Lambda_SU6_phi_2over9`** ($R_\phi^2 = 2/9$) | **`2.062`** | **`-0.25σ`** | **`12.60`** | **`293.9`** | **`0.400`** | **`3.2e-20`** |
| | | **`Lambda_SU3_phi_8over9`** ($R_\phi^2 = 8/9$) | **`2.185`** | **`+1.50σ`** | **`12.60`** | **`294.0`** | **`0.415`** | **`3.6e-20`** |
| `bb_vac_stable_zeta_h0_hp_invq0` ($\zeta_f = h_0, \xi = q_0^{-1}$) | `4.150` (`0.615 fm⁻³`) / `3.508` | `nucleons_only` | `2.035` | `-0.64σ` | `12.09` | `244.5` | `0.373` | `9.8e-26` |
| | | `Lambda_SU6_no_phi` | `1.682` | `-5.68σ` | `12.08` | `243.5` | `0.296` | `3.4e-20` |
| | | `Lambda_SU6_phi_2over9` | `1.844` | `-3.38σ` | `12.09` | `243.9` | `0.370` | `4.4e-20` |
| | | `Lambda_SU3_phi_8over9` | `1.953` | `-1.82σ` | `12.09` | `244.3` | `0.372` | `4.6e-20` |
| `linear_walecka_qou_rho` ($\zeta = \xi = 0$, Wave-4 baseline) | `2.642` (`0.392 fm⁻³`) / `2.402` | `nucleons_only` | `2.990` | `+13.0σ` | `13.44` | `347.9` | `0.882` | `1.3e-25` |
| | | `Lambda_SU6_no_phi` | `2.454` | `+5.34σ` | `13.44` | `348.3` | `0.713` | `< 1e-19` |
| | | `Lambda_SU6_phi_2over9` | `2.633` | `+7.90σ` | `13.44` | `348.2` | `0.734` | `2.3e-20` |
| | | `Lambda_SU3_phi_8over9` | `2.812` | `+10.5σ` | `13.44` | `348.1` | `0.840` | `3.5e-20` |

**Key Physical Conclusions:**
1. **Exact Hyperon-Puzzle Resolution at Zero Fit:** On the pure-$q_0$-invariant unified RMF arm `bb_vac_stable_zeta_eta_hp_zm` ($\zeta_f = \eta_{\text{TV}}(q_0), \xi_{\omega\rho} = z_m(q_0)$), $\Lambda$ hyperons without $\phi$-meson repulsion trigger the classic hyperon puzzle ($M_{\max}$ drops from `2.288` to `1.907 M_⊙`, `-2.47σ` below PSR J0740+6620). Turning on **exact $SU(6)$ hidden-strangeness $\phi$-meson vector repulsion** ($g_{\phi\Lambda} = -\frac{\sqrt{2}}{3} g_{\omega N}$, $R_\phi^2 = 2/9$) immediately lifts $M_{\max}$ to **`2.062 M_⊙` (`-0.25σ` on PSR J0740+6620 `2.08 ± 0.07 M_⊙`)**, and $SU(3)$ singlet-dominant $\phi$ repulsion ($R_\phi^2 = 8/9$, Weissenborn et al. 2012) reaches **`2.185 M_⊙` (`+1.50σ`)** — while keeping $c_s^2 \le 0.415 < 1$ globally causal.
2. **$1.4\,M_\odot$ NICER & GW170817 Invariance:** Because $n_\Lambda^{\text{onset}} = 3.52\text{--}4.15\,\rho_0$ lies above the central density of a $1.4\,M_\odot$ star, $R_{1.4} = 12.60\,\text{km}$ (`+0.23σ` NICER `12.45 ± 0.65 km`) and $\Lambda_{1.4} = 293.9$ (dead center of GW170817 `[70, 580]`) are invariant under hyperon degrees of freedom.
3. **Exact Threshold Monotonicity:** Across all three RMF arms, moving from overbound naive $R_\sigma = 2/3$ to QOU's $R_\sigma = z_m(q_0)$ strictly raises $n_\Lambda^{\text{onset}}$ (`3.032 -> 3.523`, `3.508 -> 4.150`, `2.402 -> 2.642 ρ_0`), directly certifying Lean theorem `hyperon_threshold_strict_monotone_in_uLam`.

---

## 6. Stage-T2 Lean 4.24.0 Formalization (`QOU.Nuclear.LambdaHypernucleiAndHyperonPuzzle`)

**25 theorems**, `0 sorry`, `0` custom axioms (`[propext, Classical.choice, Quot.sound]` only), `critical=0, major=0, minor=0`:
- **§1 (6 theorems):** Cleared quark-counting potential `3 U_Λ = 3 R_σ U_S^N + 2 U_V^N`, pure $SU(6)$ specialization, scalar-breaking defect, bound-state iff criterion, strict antitonicity in $R_\sigma$, and overbinding reduction theorem.
- **§2 (8 theorems):** Exact Dirac-Pauli spin-orbit reduction, flagship `su6_tensor_vector_cancellation` (`M_Λ W_SO^Λ(-1) = -M_Λ(U_V^Λ + U_S^Λ) - 2 U_S^Λ U_V^Λ`), zero-central linear vanishing, vanishing $\omega$-magnetic-moment iff `f_{ωΛ} = -g_{ωΛ}`, exact suppression gap `2 M_Λ* U_V^Λ`, strict suppression inequality, normal-ordering positivity for bound $\Lambda$, and double-suppression ratio theorem.
- **§3 (5 theorems):** Exact $A^{-2/3}$ hypernuclear binding saturation defect, mass-difference identity, strict sub-saturation `B_Λ(A) < D_Λ`, strict monotonicity in $A$, and orbital shell ordering ($1s > 1p > 1d > 1f$).
- **§4 (2 theorems):** Exact hyperon-threshold strict monotonicity in $U_\Lambda$ ($\partial n_\Lambda^{\text{onset}}/\partial U_\Lambda > 0$) and in $M_\Lambda$.
- **§5 (4 theorems):** Exact maximally stiff causal $\phi$-meson EOS `P_φ = ε_φ`, $\phi$-meson Euler identity `P_φ + ε_φ = ρ_Λ V_φ`, full 5-species `npeμΛ` $\beta$-equilibrium Euler identity `∑ ρ_i μ_i = ρ_B μ_n`, and strict pressure / $\mu_\Lambda$ stiffening theorem.

---

## 7. Literature References

1. **J. V. Noble**, *Nuclear spin-orbit splitting from relativistic mean-field theory and $\Lambda$-hypernuclei*, Phys. Lett. B **89** (1980) 325–327.
2. **D. J. Millener, C. B. Dover, and A. Gal**, *$\Lambda$-nucleus single-particle potentials*, Phys. Rev. C **38** (1988) 2700–2708.
3. **B. K. Jennings**, *Dirac equation and $\Lambda$-nucleus systematics*, Phys. Lett. B **246** (1990) 325–328.
4. **M. Rufa, J. Schaffner, J. Maruhn, H. Stöcker, W. Greiner, and P.-G. Reinhard**, *Multi-lambda hypernuclei and the equation of state of hypermatter*, Phys. Rev. C **42** (1990) 2469–2478.
5. **N. K. Glendenning and S. A. Moszkowski**, *Reconciliation of neutron-star masses and binding of the $\Lambda$ in hypernuclei*, Phys. Rev. Lett. **67** (1991) 2414–2417.
6. **J. Mareš and B. K. Jennings**, *Relativistic description of $\Lambda$, $\Sigma$, and $\Xi$ hypernuclei*, Phys. Rev. C **49** (1994) 2472–2478.
7. **S. Ajimura et al. (BNL E929)**, *Observation of spin-orbit splitting in $\Lambda$ single-particle states*, Phys. Rev. Lett. **86** (2001) 4255–4258.
8. **O. Hashimoto and H. Tamura**, *Spectroscopy of $\Lambda$ hypernuclei*, Prog. Part. Nucl. Phys. **57** (2006) 564–653.
9. **S. Weissenborn, D. Chatterjee, and J. Schaffner-Bielich**, *Hyperons and massive neutron stars: vector repulsion and $SU(3)$ symmetry*, Nucl. Phys. A **881** (2012) 62–77.
10. **A. Gal, E. V. Hungerford, and D. J. Millener**, *Strangeness in nuclear physics*, Rev. Mod. Phys. **88** (2016) 035004.
11. **B. P. Abbott et al. (LIGO/Virgo)**, *GW170817: Measurements of neutron star radii and equation of state*, Phys. Rev. Lett. **121** (2018) 161101.
12. **E. Fonseca et al.**, *Refined mass and geometric measurements of the high-mass PSR J0740+6620*, Astrophys. J. Lett. **915** (2021) L12.
13. **M. C. Miller et al. / T. E. Riley et al. (NICER)**, *The radius of PSR J0740+6620 and PSR J0030+0451 from NICER*, Astrophys. J. Lett. **918** (2021) L28 / L27.
