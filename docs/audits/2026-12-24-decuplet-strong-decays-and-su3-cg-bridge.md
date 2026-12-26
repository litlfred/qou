# Wave-16 Audit: Baryon Decuplet Strong Decays, $SU(3)$ Clebsch–Gordan Sum Rules, Large-$N_c$ Goldberger–Treiman Coupling, and Exact $\Omega^-$ Strong-Decay Stability

- **Date:** 2026-12-24
- **Branch:** `antigravity/gap8-wave16-decuplet-strong-decays-and-su3-cg`
- **Lean Module:** [`QOU.StandardModel.DecupletStrongDecaysAndSU3CGBridge`](file:///home/antigravity/wt/w8/folio/quantum-observable-universe/lean/QOU/StandardModel/DecupletStrongDecaysAndSU3CGBridge.lean) (registered in `QOU.lean`)
- **Probe & Witness:**
  - [`decuplet_strong_decays_and_su3_cg_bridge_probe.py`](file:///home/antigravity/wt/w8/computations/standard_model/decuplet_strong_decays_and_su3_cg_bridge_probe.py)
  - [`decuplet-strong-decays-and-su3-cg-bridge.witness.json`](file:///home/antigravity/wt/w8/computations/standard_model/decuplet-strong-decays-and-su3-cg-bridge.witness.json)
- **Anti-Fit & Precision Contract:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `engine = "flint.arb"`, `FLINT_DPS = 105`, `OUT_DPS = 85`, zero IEEE-754 `float64`, zero numerical quadrature, max certified Arb ball radius `< 2.0 × 10⁻⁹²` (relative radius `< 10⁻¹⁰³`).

---

## 1. Upstream Zero-Fit QOU Inputs Consumed

Every coupling and internal mass arm in this audit is pulled directly from merged proton-pinned QOU witnesses with **zero fitted parameters**:

| Input | QOU Source | Value (85-dps truncated) |
| :--- | :--- | :--- |
| $q_0$ (proton pin) | `q_at(105)` | `1.109964015316...` |
| $\hbar_{q_0} = 1 - 1/q_0$ | Proton-pin quantum step | `0.099069892140...` |
| $g_A^{\mathrm{Bor}}$ | Wave 1 (`#18924`) Cloudy Bag cavity | `1.265620806...` |
| $f_\pi^{\hbar} = \hbar_{q_0} M_p$ | Wave 5 (`#18963`) | `92.965609 MeV` |
| $f_\pi^{\mathrm{GT}} = g_A^{\mathrm{Bor}} M_p / (4\pi)$ | Wave 1 / Wave 5 | `94.497981 MeV` |
| $\mathcal{C}_{\mathrm{SU(6)}} = \frac{6}{5} g_A^{\mathrm{Bor}}$ | Exact $SU(6)$ quark model | `1.518745` |
| $\mathcal{C}_{\mathrm{lNc}} = \frac{3}{2} g_A^{\mathrm{Bor}}$ | Exact large-$N_c$ (`h_A = 3 g_A / √2`) | `1.898431` |
| $1/R_{\mathrm{Bor}}$ | Wave 19 (`#18955`) | `255.877931 MeV` |
| $m_\pi^{\mathrm{Cal}_3},\; m_K^{\mathrm{QOU}}$ | Wave 19 (`#18955`) | `139.57039`, `493.67703 MeV` |
| Octet & Decuplet Baryon Masses | Wave 19 (`#18955`) Arms 1 & 2 | Full 8-baryon zero-fit spectra |

---

## 2. Exact Stage-T2 Algebraic Certification (Lean 4.24.0 + SymPy)

All six theorems in `DecupletStrongDecaysAndSU3CGBridge.lean` compile over pure `[CommRing R]` / `[IsStrictOrderedRing R]` with zero `ℝ`/`ℂ`/`ℚ`/`[Field]`/`Matrix`/`Classical`, zero custom axioms (`[propext, Classical.choice, Quot.sound]` only), and `0/0/0` lint findings:

1. **`kallen_factorization_and_threshold_sign_dichotomy`**: Proves $\lambda(M^2, m_1^2, m_2^2) = (M - m_1 - m_2)(M - m_1 + m_2)(M + m_1 - m_2)(M + m_1 + m_2)$, exact recoil identities $4 M^2 (E_1^2 - m_1^2) = \lambda$ and $2 M (E_1 + m_1) = (M + m_1 - m_2)(M + m_1 + m_2)$, strict open-channel positivity ($M > m_1 + m_2 \implies \lambda > 0$), and the **exact $\Omega^-$ sub-threshold strong-stability lock** ($M < m_1 + m_2$ with triangle inequalities $\implies \lambda < 0$ strictly, forbidding real two-body center-of-mass momentum).
2. **`su3_decuplet_cg_weights_schur_casimir_and_sum_rules`**: Certifies the exact $SU(3)$ Clebsch–Gordan squared weights derived directly in SymPy by contracting $\epsilon^{ijk} T_{ilm} \Phi^l_j B^m_k$ across every octet–meson final state:
   - **Universal Schur–Casimir Invariance:** $\sum_{B,M} C^2(D \to BM) = 2$ identically for **all four** decuplet multiplets ($\Delta, \Sigma^*, \Xi^*, \Omega^-$).
   - **Exact Pion-Channel Weights:** $C^2(\Delta \to N\pi) = 1$, $C^2(\Sigma^* \to \Lambda\pi) = \frac{1}{2}$, $C^2(\Sigma^* \to \Sigma\pi) = \frac{1}{3}$, $C^2(\Xi^* \to \Xi\pi) = \frac{1}{2}$, including the exact $\Sigma^{*0} \not\to \Sigma^0\pi^0$ isospin selection rule ($C^2 = 0$).
   - **$\Omega^-$ Maximal Coupling Paradox:** $C^2(\Omega^- \to \Xi\bar{K}) = 2$ (`1` to $\Xi^0 K^-$, `1` to $\Xi^- \bar{K}^0$) concentrates **100% of $\Omega^-$'s $SU(3)$ decay strength** (`2×` larger than $\Delta \to N\pi$!) into a single channel locked sub-threshold by `> 136 MeV`.
3. **`su6_large_nc_and_rarita_schwinger_convention_bridge`**: Proves exact cleared-denominator equivalence of the three textbook relativistic Rarita–Schwinger width conventions — Jenkins–Manohar $\mathcal{C}$, Hemmert–Holstein–Kambor $h_A = \sqrt{2}\,\mathcal{C}$, and Chew–Low $f_{\Delta N\pi}$:
   $$\Gamma(D \to B\pi) = C_{DB\pi}^2 \frac{\mathcal{C}^2}{12\pi f_\pi^2} \frac{E_B + M_B}{2 M_D} p_{\mathrm{cm}}^3 = C_{DB\pi}^2 \frac{h_A^2}{48\pi f_\pi^2} \frac{E_B + M_B}{M_D} p_{\mathrm{cm}}^3 = C_{DB\pi}^2 \frac{f_{\Delta N\pi}^2}{12\pi m_\pi^2} \frac{E_B + M_B}{M_D} p_{\mathrm{cm}}^3$$
   together with the universal $16\,\Gamma_{\mathrm{lNc}} = 25\,\Gamma_{\mathrm{SU(6)}}$ enhancement (`0` numerical residual across all 4 channels and 3 kinematic regimes).
4. **`sigma_star_coupling_free_branching_ratio_and_suppression`**: Proves exact cancellation of the universal axial coupling prefactor in $R_{\Sigma^*} = \Gamma(\Sigma^* \to \Sigma\pi) / \Gamma(\Sigma^* \to \Lambda\pi)$, strict Källén and momentum ordering $p_{\Sigma\pi} < p_{\Lambda\pi}$ whenever $M_\Sigma > M_\Lambda$, strict static suppression $3\,\Gamma_{\mathrm{st}}(\Sigma\pi) < 2\,\Gamma_{\mathrm{st}}(\Lambda\pi)$, and strict relativistic Rarita–Schwinger suppression $\Gamma(\Sigma^* \to \Sigma\pi) < \Gamma(\Sigma^* \to \Lambda\pi)$ whenever $2 M_{\Sigma^*} \le 3 M_\Lambda$ (physically $M_\Lambda / M_{\Sigma^*} = 0.806 > 2/3$).
5. **`djm_large_nc_equal_spacing_sum_rule_and_su3_breaking`**: Proves the Dashen–Jenkins–Manohar (1995) $1/N_c$ first-order $SU(3)$-breaking equal-spacing law $\mathcal{C}(\Delta) - 2\,\mathcal{C}(\Sigma^*) + \mathcal{C}(\Xi^*) = 0$, $\mathcal{C}(\Sigma^* \to \Lambda\pi) = \mathcal{C}(\Sigma^* \to \Sigma\pi)$, and strict positive quadratic curvature $\mathcal{C}(\Delta)^2 - 2\,\mathcal{C}(\Sigma^*)^2 + \mathcal{C}(\Xi^*)^2 = 2 c_1^2 > 0$.
6. **`omega_minus_lifetime_hierarchy_bridge`**: Proves the exact cleared inverse-width lifetime ordering $\tau_\Delta < \tau_{\Sigma^*} < \tau_{\Xi^*} < \tau_{\Omega^-}$ from $0 < \Gamma_{\Omega,\mathrm{weak}} < \Gamma_{\Xi^*} < \Gamma_{\Sigma^*} < \Gamma_\Delta$.

---

## 3. Zero-Fit Quantitative Results (105/85-dps `flint.arb`)

### 3.1 Coupling-Free $\Sigma^*$ Branching Ratio $R_{\Sigma^*} = \Gamma(\Sigma^* \to \Sigma\pi) / \Gamma(\Sigma^* \to \Lambda\pi)$

All axial couplings and $f_\pi$ cancel identically (certified residual `0`):

| Formulation (PDG Kinematics) | Zero-Fit Prediction | PDG 2024 (`0.135 ± 0.011`) | Pull |
| :--- | :---: | :---: | :---: |
| Static HBChPT $\frac{2}{3}(p_{\Sigma\pi}/p_{\Lambda\pi})^3$ | **`0.138720`** | `0.135 ± 0.011` | **`+0.34σ`** |
| Universal GT $1/M_B^2$-scaled Rarita–Schwinger | **`0.128948`** | `0.135 ± 0.011` | **`-0.55σ`** |
| Relativistic Rarita–Schwinger $\frac{2}{3}\frac{E_\Sigma+M_\Sigma}{E_\Lambda+M_\Lambda}(p_{\Sigma\pi}/p_{\Lambda\pi})^3$ | **`0.147476`** | `0.135 ± 0.011` | **`+1.13σ`** |

### 3.2 All Four Decuplet Strong Widths Across Zero-Fit Arms (`selected = "none"`)

| Channel | PDG 2024 (MeV) | PDG Kin. `SU(6)` (`f_π^ħ`) | PDG Kin. `Large-N_c` (`f_π^ħ`) | PDG Kin. Universal GT $M_N/M_B$ (`lNc`) | Pure QOU W19 Arm 1 (`lNc`) | Pure QOU W19 Arm 2 (`lNc + u^2`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| $\Delta \to N\pi$ | `117.0 ± 3.0` | `64.30` (`-45.0%`) | `100.46` (`-14.1%`) | `100.46` (`-14.1%`) | `84.26` (`-28.0%`) | **`114.41`** (**`-2.2%`**) |
| $\Sigma^* \to \Lambda\pi$ | `31.7 ± 1.0` | `25.90` (`-18.3%`) | `40.47` (`+27.7%`) | **`28.66`** (`-9.6%`) | **`29.60`** (**`-6.6%`**) | `44.79` (`+41.3%`) |
| $\Sigma^* \to \Sigma\pi$ | `4.3 ± 0.4` | **`3.82`** (`-11.2%`) | `5.97` (`+38.8%`) | **`3.70`** (`-14.0%`, `-1.5σ`) | `4.96` (`+15.4%`) | `11.07` (`+157%`) |
| $\Xi^* \to \Xi\pi$ | `9.1 ± 0.5` | `10.99` (`+20.7%`) | `17.17` (`+88.7%`) | **`8.71`** (**`-4.3%` / `-0.78σ`**) | `7.74` (`-15.0%`) | `17.28` (`+89.9%`) |
| **4-Channel Mean Err** | — | `23.8%` | `42.3%` | **`10.5%`** | **`16.3%`** | `72.7%` |

### 3.3 Empirical Coupling Extraction, Butler–Savage–Springer $SU(3)$ Breaking & DJM $1/N_c$ Sum Rule

Extracting the empirical Jenkins–Manohar coupling $\mathcal{C}_{\mathrm{emp}}$ from PDG 2024 (`f_π = 92.07 MeV`) demonstrates two famous structural phenomena:
1. **QOU Bracket Enclosure & Monotonic Strangeness Suppression:**
   - $\mathcal{C}_{\mathrm{rel}}(\Delta \to N\pi) = 2.029$, $\mathcal{C}_{\mathrm{rel}}(\Sigma^* \to \Lambda\pi) = 1.664$, $\mathcal{C}_{\mathrm{rel}}(\Sigma^* \to \Sigma\pi) = 1.596$, $\mathcal{C}_{\mathrm{rel}}(\Xi^* \to \Xi\pi) = 1.369$.
   - QOU's zero-fit $[SU(6), \text{Large-}N_c]$ bracket $[1.5187, 1.8984]$ **strictly encloses both $\Sigma^*$ couplings**, while the systematic drop with strangeness $|S| = 0, 1, 2$ matches the Butler–Savage–Springer (1993) 1-loop HBChPT $SU(3)$-breaking suppression.
2. **Dashen–Jenkins–Manohar (1995) $1/N_c$ Equal-Spacing Sum Rule & $M_B/M_N$ Collapse:**
   - $[\mathcal{C}(\Delta) + \mathcal{C}(\Xi^*) - 2\mathcal{C}(\Sigma^*\to\Lambda\pi)] / [2\mathcal{C}(\Sigma^*\to\Lambda\pi)] = \mathbf{+2.09\%}$ (relativistic) and $\mathbf{+1.83\%}$ (static HBChPT)!
   - $\Sigma^*$ isospin-channel coupling difference: `4.10%` (rel) / `1.11%` (static).
   - Rescaling by the Goldberger–Treiman baryon-mass factor $M_B/M_N$ collapses all four channels onto a **nearly universal constant** $\mathcal{C}_{\mathrm{rel}} (M_B / M_N) \in [1.922, 2.029]$ (mean `1.989`, total spread `5.38%`), sitting right above QOU's zero-fit large-$N_c$ value `1.8984` (`-4.6%`).

### 3.4 Exact $\Omega^-$ Strong-Decay Stability & $10^{13}\times$ Lifetime Hierarchy

| Kinematic Regime | $M_{\Omega^-}$ (MeV) | $M_\Xi + m_K$ (MeV) | Sub-Threshold Deficit (MeV) | $\lambda(M_{\Omega^-}^2, M_\Xi^2, m_K^2)$ ($\mathrm{MeV}^4$) | Strong Decay |
| :--- | :---: | :---: | :---: | :---: | :---: |
| PDG 2024 (isospin-avg) | `1672.45` | `1813.92` | **`+141.47`** (`+136.06` $\Xi^0 K^-$, `+147.20` $\Xi^-\bar{K}^0$) | `-3.65 × 10¹¹ < 0` | **FORBIDDEN** |
| Wave-19 QOU Arm 1 ($\mu = m_c$) | `1672.37` | `1822.48` | **`+150.10`** | `-3.89 × 10¹¹ < 0` | **FORBIDDEN** |
| Wave-19 QOU Arm 2 ($\mu = 4/R_{\mathrm{Bor}}$) | `1707.10` | `1827.76` | **`+120.65`** | `-3.26 × 10¹¹ < 0` | **FORBIDDEN** |

- **Lifetime Jump:** $\tau_\Delta = 5.63 \times 10^{-24}\;\mathrm{s} < \tau_{\Sigma^*} = 1.83 \times 10^{-23}\;\mathrm{s} < \tau_{\Xi^*} = 7.23 \times 10^{-23}\;\mathrm{s} \ll \tau_{\Omega^-} = 8.21 \times 10^{-11}\;\mathrm{s}$ — a **`1.459 × 10¹³×`** jump over $\Delta(1232)$ (`4.49 × 10¹²×` over $\Sigma^*$, `1.135 × 10¹²×` over $\Xi^*$), driven purely by the sub-threshold Källén sign flip despite $\Omega^-$ carrying the largest $SU(3)$ strong coupling ($C^2 = 2$) in the entire decuplet.

---

## 4. Literature Context

1. **Glashow & Rosenfeld (1963)**, *Phys. Rev. Lett.* **10**, 192 — $SU(3)$ baryon decuplet decay widths, Clebsch–Gordan factors, and $p$-wave phase-space relations.
2. **Samios, Goldberg & Meadows (1974)**, *Rev. Mod. Phys.* **46**, 49 — Comprehensive $SU(3)$ decuplet decay analysis and baryon-mass phase-space scaling.
3. **Koniuk & Isgur (1980)**, *Phys. Rev. D* **21**, 1868 — Quark-model baryon strong decay amplitudes and recoil factors.
4. **Jenkins & Manohar (1991)**, *Phys. Lett. B* **259**, 353 — Heavy Baryon Chiral Perturbation Theory (HBChPT) decuplet-octet-pion Lagrangian and coupling $\mathcal{C}$.
5. **Butler, Savage & Springer (1993)**, *Nucl. Phys. B* **399**, 69 — Strong and electromagnetic decays of the baryon decuplet at 1-loop in HBChPT, explaining the $SU(3)$ suppression of $\mathcal{C}$ from $\Delta$ to $\Sigma^*$ and $\Xi^*$.
6. **Dashen, Jenkins & Manohar (1995)**, *Phys. Rev. D* **51**, 3697 — Spin-flavor structure of large-$N_c$ baryons, $\mathcal{C}_{\mathrm{lNc}} = \frac{3}{2} g_A$, and exact $O(\epsilon)$ equal-spacing $SU(3)$-breaking sum rules.
7. **Hemmert, Holstein & Kambor (1998)**, *J. Phys. G* **24**, 1831; **Ledwig et al. (2014)**, *Phys. Rev. D* **90**, 114020 — Covariant baryon ChPT and $h_A$ vs $\mathcal{C}$ conventions.
8. **Particle Data Group (Navas et al., 2024)**, *Phys. Rev. D* **110**, 030001 — Experimental masses, widths, $\Sigma(1385)$ branching ratios, and $\Omega^-$ weak lifetime.
