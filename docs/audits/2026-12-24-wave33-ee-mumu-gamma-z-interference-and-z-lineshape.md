# Wave 33 Audit: Precision $e^+e^- \to \mu^+\mu^-$ $\gamma$–$Z$ Interference Curve (PETRA $\to$ TRISTAN $\to$ LEP-1 $\to$ LEP-2) & LEP-1 Hadronic Peak $\sigma_{\mathrm{had}}^0$

- **Date:** 2026-12-24
- **Branch:** `antigravity/lean-wave33-ee-mumu-gamma-z-interference-and-z-lineshape`
- **Status:** Certified zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `5` public theorems, `0 sorry`, `0` custom axioms, `0` boundary hits, `0/0/0` lint):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/EEMuMuGammaZInterferenceAndZLineshapeBridge.lean` (imported in `QOU.lean`)
- **120/85-dps Certified Producer & Witness (`python-flint` `arb` + `mpmath` + `SymPy`, strict 2-step SHA):**
  `computations/standard_model/ee_mumu_gamma_z_interference_and_z_lineshape_probe.py`
  `computations/standard_model/ee-mumu-gamma-z-interference-and-z-lineshape-bridge.witness.json`

---

## 1. Scope & Upstream Zero-Fit QOU Inputs

Wave 33 evaluates the complete four-collider $e^+e^- \to \mu^+\mu^-$ $\gamma$–$Z$ forward-backward asymmetry curve (`34.8 GeV` PETRA $\to$ `43.6 GeV` PETRA $\to$ `58.0 GeV` TRISTAN $\to$ `91.1876 GeV` LEP-1 $\to$ `188.6/206.6 GeV` LEP-2) together with the LEP-1 hadronic peak cross section $\sigma_{\mathrm{had}}^0$ and invisible-width generation count $N_\nu$ directly from QOU's proton-pinned electroweak + QCD stack (**zero fitted parameters**, `fitted_parameters = 0`, `selected = "none"`, zero `N40`, zero numerical quadrature):
- $v_{\mathrm{weak}} = 246.21964\;\mathrm{GeV}$, $G_F = 1 / (\sqrt{2} v^2) = 1.1663788 \times 10^{-5}\;\mathrm{GeV}^{-2}$ (promoted custodial $\sigma = -1$ `#18946`),
- $1/\alpha(0) = 137.0359991737$ (Form C Bloch $B_3$ `#18950`),
- $m_t^{\mathrm{pole}} = 172.5135\;\mathrm{GeV}$ (Wave 18 `#18944`),
- $\alpha_s(M_Z) = 0.11795$ (4-loop QCD `#18996`),
- $\sin^2\theta_{\mathrm{eff}}^\ell = 0.231537$ (Wave 29 Arm 2 DGG + Gambino–Sirlin `#19025`).

All PETRA, TRISTAN, LEP-1 (2006 & Janot–Jadach 2020), LEP-2, and PDG 2024 benchmarks are strictly isolated in `comparison_boundary_experimental`.

---

## 2. Formalized Stage-T2 Lean Theorems (`5` Public Theorems, `0 sorry`)

`QOU/StandardModel/EEMuMuGammaZInterferenceAndZLineshapeBridge.lean` compiles over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Matrix`, `0 Classical`, `0` boundary hits, `0/0/0` lint):

1. `ee_mumu_chiral_sos_and_universal_afb_bound` — Exact complex chiral Breit–Wigner sum-of-squares decomposition $4 F_1 = M_{LL} + M_{RR} + 2 M_{LR}$ and $4 F_3 = M_{LL} + M_{RR} - 2 M_{LR}$ with $M_{LL}, M_{RR}, M_{LR} \ge 0$, proving $F_1 \pm F_3 \ge 0$ and the exact universal bound **`-3 ≤ 4 A_FB ≤ 3`** ($|A_{\mathrm{FB}}(s)| \le 3/4$) at every energy $s$ and for all couplings $(v, a)$.
2. `ee_mumu_axial_interference_sign_flip` — Proves that for the axial $\gamma$–$Z$ interference ($v = 0, a \neq 0$), $A_{\mathrm{FB}}(s) < 0$ strictly below $M_Z$ (PETRA/TRISTAN), $A_{\mathrm{FB}}(M_Z) = 0$, and $A_{\mathrm{FB}}(s) > 0$ strictly above $M_Z$ (LEP-2), plus strict on-pole positivity $4 v^2 a^2 \gamma^2 > 0$ for $v \neq 0$.
3. `lep1_sigma_had0_rl_identity_and_nnu_monotonicity` — Exact cleared $R_\ell$-factorization $(R_\ell + 3 + N_\nu r_\nu)^2 \sigma_{\mathrm{had}}^0 = C R_\ell$ and exact monotonicity identity $\Gamma_{Z,1}^2 \Gamma_{Z,2}^2 (\sigma_1 - \sigma_2) = C \Gamma_\ell \Gamma_{\mathrm{had}} (N_2 - N_1)\Gamma_\nu(\Gamma_{Z,2} + \Gamma_{Z,1}) > 0$, proving $\sigma_{\mathrm{had}}^0(2) > \sigma_{\mathrm{had}}^0(3) > \sigma_{\mathrm{had}}^0(4)$.
4. `nonvacuity_int_witnesses` — Concrete `ℤ` satisfiability witnesses (`0` axioms).
5. `wave33_ee_mumu_and_z_lineshape_capstone_package` — Unified Wave-33 capstone certificate.

---

## 3. Certified 120/85-dps Predictions Across 4 Colliders & LEP-1 Lineshape

All `8/8` assertions pass, `6/6` `SymPy` Stage-T2 defects are identically `0`, chiral SOS & $R_\ell$-factorization residuals are `< 10⁻¹¹⁰`, and independent 120-dps `flint.arb` vs 105-dps `mpmath` cross-check agrees to **`< 10⁻¹⁰⁰`**.

### A. LEP-1 Z-Lineshape, $\sigma_{\mathrm{had}}^0$ & Invisible-Width Generation Count $N_\nu$

| Observable | Zero-Fit QOU ($N_\nu = 3$) | Benchmark | Pull ($\sigma$) | Counterfactual $N_\nu = 2$ / $N_\nu = 4$ |
|---|---:|---:|---:|---|
| **$\Gamma_Z$** | **`2.49532 GeV`** | `2.4955 ± 0.0023 GeV` (PDG) | **`-0.08σ`** | `2.3282` (`-73σ`) / `2.6625` (`+73σ`) |
| **$\Gamma_\ell$** | **`83.968 MeV`** | `83.984 ± 0.086 MeV` (PDG) | **`-0.19σ`** | — |
| **$R_\ell$** | **`20.7459`** | `20.767 ± 0.025` (PDG) | **`-0.84σ`** | — |
| **$\sigma_{\mathrm{had}}^0$** | **`41.4702 nb`** | `41.488 ± 0.033 nb` (Janot–Jadach 2020) | **`-0.54σ`** (`-1.89σ` LEP-06) | **`47.64 nb` (`+186.4σ`) / `36.43 nb` (`-153.4σ`)!** |
| **$R_{\mathrm{peak}}^{\mu\mu} = \sigma_{\mathrm{peak}}/\sigma_{\mathrm{QED}}$** | **`191.4×`** *(vs $\alpha(0)$)* / **`166.8×`** *(vs $\alpha(M_Z)$)* | — | Breit–Wigner resonance | — |

### B. Four-Collider $e^+e^- \to \mu^+\mu^-$ $\gamma$–$Z$ Interference Curve ($A_{\mathrm{FB}}^{\mu\mu}(\sqrt{s})$)

| $\sqrt{s}$ (GeV) | Collider | Zero-Fit QOU $A_{\mathrm{FB}}^{\mu\mu}$ | Experimental Benchmark | Pull ($\sigma$) | Regime |
|---:|---|---:|---:|---:|---|
| `34.8` | PETRA (JADE/MARK-J/TASSO/CELLO) | **`-0.08981`** | `-0.099 ± 0.009` | **`+1.02σ`** | Negative axial $\gamma$–$Z$ ($s < M_Z^2$) |
| `43.6` | PETRA high-energy | **`-0.15458`** | `-0.164 ± 0.015` | **`+0.63σ`** | Growing negative interference |
| `58.0` | TRISTAN (TOPAZ/VENUS/AMY) | **`-0.33745`** | `-0.320 ± 0.020` | **`-0.87σ`** | Deep negative interference trough |
| `91.1876` | LEP-1 $Z$-pole | **`+0.01609`** | `+0.0171 ± 0.0010` | **`-1.01σ`** | Exact axial sign flip; $Z^2$ $(3/4)A_\ell^2$ |
| `188.6` | LEP-2 (ALEPH/DELPHI/L3/OPAL) | **`+0.56238`** | `+0.571 ± 0.021` | **`-0.41σ`** | Large positive interference ($s > M_Z^2$) |
| `206.6` | LEP-2 top-energy | **`+0.54353`** | `+0.535 ± 0.021` | **`+0.41σ`** | High-energy positive plateau ($< 3/4$) |

---

## 4. Literature

1. ALEPH, DELPHI, L3, OPAL, SLD Collaborations and LEP/SLD EWWG, *Precision electroweak measurements on the $Z$ resonance*, Phys. Rept. **427**, 257 (2006) [hep-ex/0509008].
2. P. Janot and S. Jadach, *Improved Bhabha cross section at LEP and the number of light neutrino species*, Phys. Lett. B **803**, 135319 (2020) [arXiv:1912.02067].
3. ALEPH, DELPHI, L3, OPAL Collaborations and LEP EWWG, *Electroweak measurements in electron-positron collisions at W-boson-pair energies at LEP*, Phys. Rept. **532**, 119 (2013) [arXiv:1302.3415].
4. B. A. Kniehl and J. H. Kühn, *QCD corrections to the $Z$ decay rate*, Nucl. Phys. B **329**, 547 (1990); A. Freitas, *Higher-order electroweak corrections to the partial widths and branching ratios of the $Z$ boson*, JHEP **04** (2014) 070 [arXiv:1401.2447].
5. PETRA collaborations: W. Bartel et al. (JADE), PLB **108**, 140 (1982); B. Adeva et al. (MARK-J), PRL **48**, 1701 (1982); R. Brandelik et al. (TASSO), PLB **110**, 173 (1982); TRISTAN collaborations (TOPAZ, VENUS, AMY), K. Abe review (1990).
6. S. Navas et al. (Particle Data Group), Phys. Rev. D **110**, 030001 (2024).
7. Upstream QOU PRs: `#18944` ($m_t$), `#18946` ($\sigma = -1$ $G_F$), `#18950` (Form C $\alpha$), `#18996` (4L $\alpha_s$), `#19025` (Wave 29 $\sin^2\theta_{\mathrm{eff}}^\ell$).
