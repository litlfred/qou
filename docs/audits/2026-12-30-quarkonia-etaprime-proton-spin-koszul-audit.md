# Audit: Heavy Quarkonia, Witten–Veneziano `η–η'` Axial-Anomaly Mixing, and Proton Spin Fraction `ΔΣ` via QOU Koszul Algebra

- **Date:** 2026-12-30
- **Branch:** `antigravity/w6-quarkonia-etaprime-proton-spin-2026-12-30`
- **Lean `v4.35.0` Module (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` sorry, `0` custom axioms, `0` global instances, `lean-best-practices-lint` `0/0/0`):** [`QuarkoniaEtaPrimeProtonSpinKoszulBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/QuarkoniaEtaPrimeProtonSpinKoszulBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Probe & Witness:**
  - [`quarkonia_etaprime_proton_spin_koszul_probe.py`](../../computations/standard_model/quarkonia_etaprime_proton_spin_koszul_probe.py)
  - [`quarkonia-etaprime-proton-spin-koszul.witness.json`](../../computations/standard_model/quarkonia-etaprime-proton-spin-koszul.witness.json) (`6/6` assertions passed, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` measurement-based pass/fail gates, `0` `nonexact-compute-audit.py` findings).

---

## Literature

Prior to deriving and formalizing these three coupled bridges, we consulted both the external hadronic-physics literature and QOU's internal corpus (`docs/audits/`, `computations/standard_model/`, `folio/quantum-observable-universe/lean/QOU/`):

1. **Heavy Quarkonia & NRQCD Chromomagnetic Running:**
   - E. Eichten, K. Gottfried, T. Kinoshita, K. D. Lane, and T. M. Yan, *Charmonium: The model*, Phys. Rev. D **17** (1978) 3090–3117; *Comparison with experiment*, Phys. Rev. D **21** (1980) 203–233 (Cornell potential $V(r) = -\frac{C_F\alpha_s}{r} + \sigma r$).
   - E. Eichten and F. Feinberg, *Spin-dependent forces in QCD*, Phys. Rev. D **23** (1981) 2724–2744; C. Quigg and J. L. Rosner, Phys. Rept. **56** (1979) 167–235 (quarkonium radial level-spacing universality).
   - R. Barbieri, R. Gatto, R. Kögerler, and Z. Kunszt, *Meson hyperfine splittings and leptonic decays*, Phys. Lett. B **57** (1975) 455–459; R. Van Royen and V. F. Weisskopf, Nuovo Cim. A **50** (1967) 617–645; M. Beneke, A. Signer, and V. A. Smirnov, Phys. Rev. Lett. **80** (1998) 2535 (wavefunction-free BGKK ratio and 2-loop leptonic-width convergence).
   - B. A. Kniehl, A. A. Penin, A. Pineda, V. A. Smirnov, and M. Steinhauser, *M(η_b) and α_s from nonrelativistic renormalization group*, Phys. Rev. Lett. **92** (2004) 242001; N. Brambilla et al. (Quarkonium Working Group), CERN-2005-005, hep-ph/0412158 (NRQCD double chromomagnetic running $c_F^2(\mu_s; m_Q)$).
2. **Witten–Veneziano `η–η'` $U(1)_A$ Axial Anomaly & FKS Quark-Flavor Mixing:**
   - E. Witten, *Current algebra theorems for the $U(1)$ "Goldstone boson"*, Nucl. Phys. B **156** (1979) 269–283; G. Veneziano, *U(1) without instantons*, Nucl. Phys. B **159** (1979) 213–224.
   - T. Feldmann, P. Kroll, and B. Stech, *Mixing and decay constants of pseudoscalar mesons*, Phys. Rev. D **58** (1998) 114006; H. Leutwyler, *On the $1/N$-expansion in chiral perturbation theory*, Nucl. Phys. B Proc. Suppl. **64** (1998) 223–231.
   - M. Cè, C. Consonni, G. P. Engel, and L. Giusti, *Non-Gaussianities in the topological charge distribution of the $SU(3)$ Yang–Mills theory*, Phys. Rev. D **92** (2015) 074502 ($\chi_{\mathrm{YM}}^{1/4} = 180 \pm 3\;\mathrm{MeV}$).
3. **Proton Spin Fraction $\Delta\Sigma$, Ji Sum Rule & $U(1)_A$ Singlet Screening:**
   - J. Ashman et al. (EMC), Phys. Lett. B **206** (1988) 364; J. Ellis and R. L. Jaffe, Phys. Rev. D **9** (1974) 1444; G. Altarelli and G. G. Ross, Phys. Lett. B **212** (1988) 391.
   - G. M. Shore and G. Veneziano, *The $U(1)$ Goldberger–Treiman relation and the proton "spin": A renormalisation group analysis*, Nucl. Phys. B **381** (1992) 23–65; S. Narison, G. M. Shore, and G. Veneziano, Nucl. Phys. B **433** (1995) 209; X. Ji, *Gauge-invariant decomposition of nucleon spin*, Phys. Rev. Lett. **78** (1997) 610.
   - C. Adolph et al. (COMPASS), Phys. Lett. B **769** (2017) 34 ($a_0 = 0.32 \pm 0.07$); A. Airapetian et al. (HERMES), Phys. Rev. D **75** (2007) 012007 ($a_0 = 0.330 \pm 0.039$); C. Alexandrou et al. (ETM), Phys. Rev. D **101** (2020) 094513 ($\Delta\Sigma = 0.382(30)$, $\Delta s = -0.044(8)$); S. Navas et al. (PDG 2024), Phys. Rev. D **110** (2024) 030001.
4. **QOU Internal Antecedents Checked & Extended:**
   - `PR #21804` (`QOU.MassTheory.SelfDualMesonKoszulSquaredMassBridge`): self-dual $W \otimes W^*$ Koszul dipole scale $\Delta M_0^2 = \frac{[2]_q}{[3]_q} m_p^2 = 0.581627\;\mathrm{GeV}^2$, $m_\rho^{\mathrm{Koszul}} = 775.311\;\mathrm{MeV}$, ideal-nonet GMO $m_\phi^2 = m_\rho^2 + 2(m_K^2 - m_\pi^2)$.
   - `PR #21818` (`QOU.MassTheory.ChiralWeinbergAndChromomagneticBridge`): HQET 1-loop chromomagnetic exponent $\eta_{\mathrm{mag}} = C_A / \beta_0 = 3 N_c / (11 N_c - 2 N_f)$ (`1/3`, `9/25`, `9/23`) for $K^*\text{–}K$, $D^*\text{–}D$, $B^*\text{–}B$.
   - `PR #21796` (`QOU.StandardModel.AxialQuenchingKoszulExactSequenceBridge`): pure $U_q(\mathfrak{sl}_2)$ bag-free axial quenching law $[3]_q Q_A^{(q)} + [2]_q^2 P_L = [3]_q$ and five pure-postulate coupled $(V, W)$ $K_0$ weights `K1..K5`.
   - Wave 21 (`quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json`), Wave 22 (`witten-veneziano-u1a-and-topological-susceptibility-bridge.witness.json`), and Wave 7 (`hyperon-kl3-cabibbo-bridge.witness.json`, zero-fit $F/D \in [5/9, 2/3]$ bracket).

---

## 1. Pillar 1 — Heavy Quarkonia (`J/ψ–η_c`, `Υ–η_b`, `ψ(2S)–J/ψ`, `Υ(2S)–Υ(1S)`) via Koszul String Tension & NRQCD Double Chromomagnetic Running

### 1.1 Pure Tier-1 Algebra (`koszul_regge_string_tension_and_virial_cubic`, `nrqcd_double_chromomagnetic_and_bgkk_cancellation`, `heavy_light_vs_quarkonium_squared_mass_dichotomy`)
- **Koszul Regge String Tension:** Pairing `#21804`'s dipole law $[3]_q \Delta M_0^2 = [2]_q m_p^2$ with the Regge relation $\Delta M^2(J \to J+1) = 2\pi\sigma = 2\Delta M_0^2$ yields
  $$\sigma_{\mathrm{Koszul}} = \frac{\Delta M_0^2}{\pi} = \frac{[2]_{q_0}}{[3]_{q_0}}\,\frac{m_p^2}{\pi} = \mathbf{0.185138\;\mathrm{GeV}^2}\;(\sqrt{\sigma_K} = 430.28\;\mathrm{MeV}), \qquad \sigma_{\mathrm{Koszul},\rho} = \frac{m_\rho^{\mathrm{Koszul}\,2}}{\pi} = \mathbf{0.191338\;\mathrm{GeV}^2}\;(\sqrt{\sigma_{K,\rho}} = 437.42\;\mathrm{MeV}),$$
  both sitting strictly inside QOU's earlier string-tension bracket $[\sigma_{S5b} = 0.17370,\; \sigma_{S3} = 0.19324]\;\mathrm{GeV}^2$.
- **Exact Heavy-Light vs Heavy-Heavy Dichotomy:** In heavy-light mesons (`#21818`), $|\psi(0)|^2 \sim \Lambda_{\mathrm{QCD}}^3$ is $m_Q$-independent, so $\Delta M^2(Q\bar q) = C_{\mathrm{mag}}(\mu_Q)\Delta M_0^2$ decreases monotonically (`0.582 → 0.546 → 0.481 GeV²`). In heavy quarkonia ($Q\bar Q$), the 1S Cornell variational cubic $4\beta^3 = 2\kappa m_Q\beta^2 + 3 m_Q\sigma$ forces strict Coulomb-Bohr wavefunction compression $E_{\mathrm{Coul}} = 4\beta^3 / (3 m_Q\sigma) = 1 + \frac{2\kappa\beta^2}{3\sigma} > 1$ (`1.7–3.7×`), overcoming the **double** chromomagnetic RG running $c_F^2(\beta_1; m_Q) = [\alpha_s(m_Q)/\alpha_s(\beta_1)]^{2\eta_{\mathrm{mag}}} < 1$ (`2 η_mag = 2/3, 18/25, 18/23`) and driving $\Delta M^2(Q\bar Q)$ upward (`0.687 GeV²` for $c\bar c$, `1.163–1.175 GeV²` for $b\bar b$).
- **Exact BGKK Wavefunction Cancellation:** Eliminating $|R_{1S}(0)|^2$ identically between $\Delta M_{\mathrm{HF}}$ and $\Gamma(V \to e^+e^-)$ proves $9 e_Q^2 \alpha^2 m_Q^2 (1 - r_1)\Delta M_{\mathrm{HF}} = 2\alpha_s M_V^2 (1 + r_{\mathrm{HF}})\Gamma_{ee}$.

### 1.2 Zero-Fit `N = 26` Orthonormal Laguerre + `flint.arb_mat` Quantitative Results

| Quarkonium Arm (`0` fit) | $\beta_{1S}$ (GeV) | $E_{\mathrm{Coul}}$ | $c_F^2(\beta_1; m_Q)$ | $\Delta M_{2S-1S}$ (MeV) | Rel. vs PDG | $\Delta M_{\mathrm{HF}}^{\mathrm{LO}}$ (MeV) | $\Delta M_{\mathrm{HF}}^{\mathrm{NRQCD}\,c_F^2}$ (MeV) | Rel. vs Benchmark (`113.3` / `62.3`) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **`cc_sigK_as2L`** ($\sigma_K$, 2L $\alpha_s(m_c)$) | `0.7388` | `1.923` | `0.7380` | `607.30` | `+3.07%` | `138.01` (`+21.8%`) | **`101.85`** | **`-10.11%`** (LO–LL straddles `113.3`!) |
| **`cc_sigK_as1L`** ($\sigma_K$, 1L $\alpha_s(m_c)$) | `0.6948` | `1.599` | `0.7662` | **`587.93`** | **`-0.21%`!!** | **`100.19`** (`-11.6%`) | `76.77` | `-32.25%` |
| **`cc_sigRho_as1L`** ($\sigma_{K,\rho}$, 1L $\alpha_s(m_c)$) | `0.7010` | `1.589` | `0.7692` | **`599.75`** | **`+1.79%`** | **`102.42`** (`-9.6%`) | `78.78` | `-30.46%` |
| **`bb_sigK_mB`** ($\sigma_K$, $\mu = m_b$ control) | `1.1045` | `2.075` | `0.7278` | `445.36` | `-20.89%` | `37.25` (`-40.2%`) | `27.11` | `-56.48%` (hard-scale control) |
| **`bb_sigK_Bohr`** ($\sigma_K$, Bohr $\alpha_s(\beta_1)$) | `1.4106` | `4.324` | `0.7278` | **`543.94`** | **`-3.38%`** | `79.24` (`+27.2%`) | **`57.67`** | **`-7.43%`** (`-6.53%` vs PDG24 `61.7±2.0`) |
| **`bb_sigRho_Bohr`** ($\sigma_{K,\rho}$, Bohr $\alpha_s(\beta_1)$) | `1.4167` | `4.239` | `0.7278` | **`552.39`** | **`-1.88%`** | `80.13` (`+28.6%`) | **`58.32`** | **`-6.39%`** (`-5.48%` vs PDG24 `61.7±2.0`) |

*Honest caveats:*
1. Pure heavy-light confinement $C_{\mathrm{mag}}(m_b)\Delta M_0^2 / (2 M_\Upsilon) = 25.3\;\mathrm{MeV}$ (`-59%`) decisively confirms that short-distance Coulomb-Bohr compression $E_{\mathrm{Coul}} \approx 4.2$ is essential for `Υ(1S) - η_b(1S)`.
2. At 1-loop, the wavefunction-free BGKK ratio gives `72.6 MeV` (`+16.6%`) for `Υ - η_b` and `142.0–205.7 MeV` (`+25%` to `+82%`) for `J/ψ - η_c` because the large $-16\alpha_s/(3\pi)$ leptonic-width factor (`0.54–0.63` at charm) requires 2-loop resummation (Beneke–Signer–Smirnov 1998).

---

## 2. Pillar 2 — Witten–Veneziano `η–η'` $U(1)_A$ Axial-Anomaly Mixing & FKS $SU(3)$ Compression

### 2.1 Pure Tier-1 Algebra (`fks_eta_etaprime_trace_and_shifted_determinant`, `fks_su3_breaking_strict_splitting_compression`, `koszul_vector_ratio_strict_su3_suppression`)
In the Feldmann–Kroll–Stech (FKS) quark-flavor basis with decay-constant ratio $y = f_q / f_s$ and $M_0^2 = (2 + y^2) a^2$:
1. **Exact $y$-independent Witten–Veneziano trace:** $m_\eta^2 + m_{\eta'}^2 = 2 m_K^2 + M_0^2$.
2. **Exact $y^2 a^4$ cancellation in shifted determinant:** $(2 + y^2)(m_\eta^2 - m_\pi^2)(m_{\eta'}^2 - m_\pi^2) = 4(m_K^2 - m_\pi^2) M_0^2$.
3. **Exact FKS vs $U(3)$ compression theorem:**
   $$3(2 + y^2)\bigl[\Delta_{U(3)} - \Delta_{\mathrm{FKS}}(y)\bigr] \;=\; 16(1 - y^2)(m_K^2 - m_\pi^2) M_0^2 \;>\; 0 \quad (\forall\, 0 < y < 1),$$
   proving algebraically why exact $U(3)$ ($y = 1$) underpredicts $m_\eta$ by `~9%` (`496 MeV`) while $SU(3)$ breaking $y < 1$ — realized zero-fit by `#21804`'s Koszul vector ratio $y_K = m_\rho^{\mathrm{Koszul}} / m_\phi^{\mathrm{Koszul}} = \mathbf{0.75538}$ (within `1.0%` of 1-loop ChPT $y_{\mathrm{ChPT}} = 0.76297$) — **strictly compresses** $(m_{\eta'}^2 - m_\eta^2)^2$ at fixed trace, simultaneously raising $m_\eta$ and lowering $m_{\eta'}$!

### 2.2 Zero-Fit Koszul $M_0^2$ Arms (`selected = "none"`, PDG `m_η = 547.86 MeV`, `m_{η'} = 957.78 MeV`, Ce et al. `χ_YM^{1/4} = 180 ± 3 MeV`)

| Koszul $M_0^2$ Arm (`0` fit) | $M_0^2$ ($\mathrm{GeV}^2$) | $\chi_{\mathrm{YM}}^{1/4}$ (MeV) | $U(3)$ ($y=1$): $(m_\eta, m_{\eta'})$ (MeV) | FKS ($y_K = m_\rho/m_\phi$): $m_\eta$ (MeV) | FKS ($y_K$): $m_{\eta'}$ (MeV) | $\phi_{\mathrm{FKS}}$ |
|---|---:|---:|---|---:|---:|---:|
| **WV1** ($\Delta M_0^2 = \frac{[2]_q}{[3]_q} m_p^2$) | `0.5816` | `170.13` (`-3.29σ`) | `(483.1, 916.3)` | `535.09` (`-2.33%`) | `886.92` (`-7.40%`) | `37.53°` |
| **WV2** ($m_\rho^{\mathrm{Koszul}\,2}$) | `0.6011` | `171.54` (`-2.82σ`) | `(485.9, 925.4)` | `538.08` (`-1.79%`) | `896.05` (`-6.45%`) | `38.35°` |
| **WV3** ($8\pi^2 f_\pi^{\mathrm{QOU}\,2} = \Lambda_\chi^2/2$) | `0.6824` | **`177.06` (`-0.98σ`)** | `(496.1, 963.1 [+0.56%])` | **`548.58` (`+0.13%`!!)** | **`934.22` (`-2.46%`)** | **`41.34°`** |
| **WV4** ($C_F\,\Delta M_0^2 = \frac{4}{3}\Delta M_0^2$) | `0.7755` | **`182.82` (`+0.94σ`)** | `(505.2, 1005.8)` | **`557.64` (`+1.79%`)** | **`977.68` (`+2.08%`)** | `44.06°` |
| **WV5** ($m_p^2$ upper control) | `0.8804` | `188.71` (`+2.90σ`) | `(513.1, 1052.8)` | `565.26` (`+3.18%`) | `1025.75` (`+7.10%`) | `46.45°` |

The zero-fit `[WV3, WV4]` Koszul bracket cleanly straddles both $m_{\eta'} = 957.78\;\mathrm{MeV}$ (`[934.2, 977.7] MeV`) and pure-glue lattice $\chi_{\mathrm{YM}}^{1/4} = 180 \pm 3\;\mathrm{MeV}$ (`[177.1, 182.8] MeV`), while `WV3` hits $m_\eta = 547.862\;\mathrm{MeV}$ to **`+0.13%`**.

---

## 3. Pillar 3 — Proton Spin Fraction $\Delta\Sigma$ via `#21796`'s Bag-Free $U_q(\mathfrak{sl}_2)$ $Q_A, P_L$ & Pillar 2's $U(1)_A$ Anomaly

### 3.1 Pure Tier-1 Algebra (`uq_sl2_valence_spin_orbital_transfer`, `su3_proton_spin_inversion_and_fd_ordering`, `u1a_anomaly_forces_negative_strange_spin_and_ji_remainder`)
1. From `#21796`'s pure $U_q(\mathfrak{sl}_2)$ axial quenching law $[3]_q Q_A^{(q)} + [2]_q^2 P_L = [3]_q$, the $L=1$ lower kernel $X_{\mathrm{lower}}$ carries exact valence orbital angular momentum $2 L_q^{\mathrm{val}} = \frac{[2]_q^2}{[3]_q} P_L = 1 - Q_A^{(q)} > 0$, satisfying the exact valence Ji sum rule $\frac{1}{2} Q_A^{(q)} + L_q^{\mathrm{val}} = \frac{1}{2}$ with **zero 3D spherical cavity BC**.
2. Coupling Pillar 2's Witten–Veneziano anomaly mass $M_0^2 > 0$ into Shore–Veneziano singlet propagator screening $\Delta\Sigma^2 (m_{0q}^2 + M_0^2) = a_8^2 m_{0q}^2$ ($S_{\mathrm{SV}} = \sqrt{m_{0q}^2/(m_{0q}^2 + M_0^2)} = 0.4469$ on `WV3`, $0.4243$ on `WV4`) strictly forces $\Delta\Sigma < a_8$, **negative strange-quark polarization** $\Delta s = (\Delta\Sigma - a_8)/3 < 0$, and positive non-spin angular momentum excess $2(L_q + J_g) = 1 - \Delta\Sigma > 1 - a_8$.

### 3.2 Zero-Fit Synthesis Across All Five `#21796` `K1..K5` Arms (`selected = "none"`, COMPASS `0.32 ± 0.07`, HERMES `0.330 ± 0.039`, ETM20 `0.382 ± 0.030`)

| `#21796` $K_0$ Arm (`0` 3D Cavity BC) | $P_L$ | $Q_A^{(q)}$ ($\Delta\Sigma_{\mathrm{val}}$) | $2 L_q^{\mathrm{val}}$ | $a_8(5/9)$ | $a_8(2/3)$ | $\Delta\Sigma_{\mathrm{SV}}^{SU(6)}$ (`WV3`) | Pull COMPASS / HERMES | $\Delta\Sigma_{\eta/\eta'}^{\mathrm{sol}}$ (`WV3`) | $\Delta u, \Delta d, \Delta s$ (soliton `WV3`) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| **K2** ($1/([2][3])$) | `0.16338` | `0.78294` | `0.21706` | `0.5537` | `0.7751` | `0.3464` | `+0.38σ` / `+0.42σ` | `0.3251` | `+0.847, -0.445, -0.076` |
| **K1** ($1/(2[3])$) | `0.16427` | `0.78176` | `0.21824` | `0.5528` | `0.7740` | `0.3459` | `+0.37σ` / `+0.41σ` | `0.3246` | `+0.845, -0.445, -0.076` |
| **K3** ($[2]/([2]+[3]^2)$) | `0.17835` | **`0.76305`** | **`0.23695`** | `0.5396` | `0.7555` | **`0.3376`** | **`+0.25σ` / `+0.19σ`** | **`0.3169`** | **`+0.825, -0.434, -0.074`** |
| **K4** ($q_0^{-1}/(1+[2]^2)$) | `0.17862` | **`0.76269`** | **`0.23731`** | `0.5394` | `0.7551` | **`0.3374`** | **`+0.25σ` / `+0.19σ`** | **`0.3167`** | **`+0.825, -0.434, -0.074`** |
| **K5** ($[3]/[2]^4$) | `0.18614` | `0.75270` | `0.24730` | `0.5323` | `0.7452` | `0.3330` | `+0.19σ` / `+0.08σ` | `0.3126` | `+0.814, -0.428, -0.073` |

Every single `#21796` pure-postulate arm resolves the naive $SU(6)$ $\Delta\Sigma = 1$ proton spin crisis in two algebraically certified steps — `~24%` relativistic $U_q(\mathfrak{sl}_2)$ spin-to-orbital transfer (`1.000 → 0.763`) followed by Pillar 2's $U(1)_A$ axial-anomaly screening (`0.763 → 0.317–0.338`) — landing within **`±0.42σ`** of both COMPASS 2017 and HERMES 2007 with zero fitted parameters.

---

## 4. Verification & Tier-1 / Tier-2 Separation

- **Tier-1 (Unconditional Pure Algebra, Lean `v4.35.0`):** All 10 theorems in [`QuarkoniaEtaPrimeProtonSpinKoszulBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/QuarkoniaEtaPrimeProtonSpinKoszulBridge.lean) compiled cleanly (`-DautoImplicit=false -DwarningAsError=true` EXIT 0, `0` errors, `0` warnings, `0` sorry, `0` custom axioms, `0` global instances, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` forbidden token hits).
- **Tier-2 (Honest Conditional Boundary, ZERO Global Instances):** `QuarkoniaEtaPrimeProtonSpinPremise` declares zero global instances (`fake_retirements = 0`, `selected = "none"`), cleanly keeping dynamical arm selection (`σ_K` vs `σ_{K,ρ}`, `WV1–WV5`, `K1–K5`, and continuum Shore–Veneziano renormalization) honestly open.
- **Dual-Engine 120/115-dps Certification:** `6/6` assertions passed, `0` SymPy defects across 9 algebraic identities, max FLINT `arb` vs `mpmath` relative discrepancy `1.49 × 10⁻¹¹⁴` across 161 derived quantities, max Arb relative ball radius `2.05 × 10⁻¹¹⁹`, max `N = 26` Laguerre virial residual `6.29 × 10⁻¹⁸`, max `flint.arb_mat` vs `mp.eigh` eigenvalue diff `1.12 × 10⁻¹¹⁴`, max Rayleigh residual `1.60 × 10⁻¹¹⁴`, `0` `nonexact-compute-audit.py` findings, `ruff check` clean, `literature-first-check.py` clean.
