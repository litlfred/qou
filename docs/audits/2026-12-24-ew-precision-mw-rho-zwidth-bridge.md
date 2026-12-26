# Audit: Zero-Fit Electroweak Precision Observables (EWPO) — Sirlin $M_W / \Delta r$, Custodial $(S, T, U)$, and $Z$-Boson Partial & Total Widths ($\Gamma_Z, R_\ell, N_\nu = 3$)

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave4-mw-rho-zwidth-precision`
- **Lean Module (Stage-T2 `[CommRing R]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakPrecisionMWAndZWidthBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakPrecisionMWAndZWidthBridge.lean) (registered in `QOU.lean`; `18/18` theorems, `0 sorry`, standard axioms only)
- **Certified Producer & Witness (`100`-dps `flint.arb`, `85`-dps output, `18/18` passed):**
  - [`computations/standard_model/electroweak_precision_mw_and_zwidth_bridge_probe.py`](../../computations/standard_model/electroweak_precision_mw_and_zwidth_bridge_probe.py)
  - [`computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json`](../../computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json)
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`. All assertions verify pure algebraic identities, monotonicity/positivity theorems, and cleared fixed-point residuals; PDG 2024 / LEP experimental targets are strictly isolated to `comparison_boundary_pdg2024`.

---

## 1. Zero-Fit QOU Input Stack

All precision electroweak observables are evaluated strictly at QOU's proton-pinned ($q_0$) zero-fit inputs with zero adjusted parameters:

| Input | QOU Zero-Fit Source | QOU Value | PDG 2024 / CODATA 2022 Comparison |
|---|---|---|---|
| $1/\alpha_{\mathrm{EM}}$ | Form C Bloch $B_3$ two-loop (PR #18950) | `137.0359991737` | `137.035999177(21)` (`-0.0241 ppb`, `-0.157σ`) |
| $v_{\mathrm{weak}}$ | Promoted custodial $\sigma = -1$ closure (PR #18917, #18946) | `246.219643599 GeV` | `246.219650794(63) GeV` (`-29.22 ppb`, `-0.114σ`) |
| $G_F$ | $1/(\sqrt{2}\,v_{\mathrm{weak}}^2)$ (PR #18946) | `1.1663787682 × 10⁻⁵ GeV⁻²` | `1.1663787(6) × 10⁻⁵ GeV⁻²` (`+58.44 ppb`, `+0.114σ`) |
| $m_H$ | Custodial 1-loop Bring–Goldstone (PR #18929) | `125.1930 GeV` | `125.20(11) GeV` (`-0.064σ`) |
| $m_t^{\mathrm{pole}}$ | 2-loop Pendleton–Ross GBGS (PR #18944) | `172.5135 GeV` | `172.57(29) GeV` (`-0.19σ`) |
| $\alpha_s(M_Z)$ | Upward Lambert-$W$ QCD RG (`strong-coupling-upward-rg-audit`) | `0.11795` | `0.1180(9)` (`-0.05σ`) |
| $\hat{s}_Z^2(\overline{\mathrm{MS}})$ | Degrassi–Gambino–Giardino 2015 (`sin2-thetaw-kappa-hat-dgg`) | `0.231247` | `0.23122(4)` (`+0.68σ`) |
| $M_Z$ | Standard EWPO $Z$-pole anchor (PDG 2024) | `91.1876 GeV` | `91.1876(21) GeV` |

---

## 2. Pillar 1 — Sirlin $\Delta r$ Relation & $W$-Boson Mass $M_W$

### 2.1 Pure Algebraic Structure (`ElectroweakPrecisionMWAndZWidthBridge.lean`, §1)
- **Exact $\sqrt{2}$ Cancellation (`sirlin_A0_sq_eq_pi_alpha_vsq`):** Since $G_F = 1/(\sqrt{2}\,v_{\mathrm{weak}}^2)$, the Sirlin constant simplifies identically over `[CommRing R]` to
  $$A_0^2 \equiv \frac{\pi \alpha}{\sqrt{2}\,G_F} = \pi \alpha v_{\mathrm{weak}}^2, \qquad A_0 = 37.28037733\;\mathrm{GeV}.$$
- **Cleared Sirlin Quadratic & Monotonicity (`sirlin_cleared_quadratic_and_discriminant`, `sirlin_upper_branch_difference_identity`, `sirlin_monotone_in_dr`, `sirlin_upper_branch_unique`):**
  The cleared Sirlin equation $M_W^2 (M_Z^2 - M_W^2)(1 - \Delta r) = A_0^2 M_Z^2$ satisfies the exact two-solution identity
  $$(1 - \Delta r_1)(1 - \Delta r_2)(M_{W,1}^2 - M_{W,2}^2)(M_{W,1}^2 + M_{W,2}^2 - M_Z^2) = A_0^2 M_Z^2 (\Delta r_2 - \Delta r_1),$$
  which proves strictly over any ordered commutative ring that on the physical upper branch $c_W^2 = M_W^2/M_Z^2 > 1/2$:
  1. The solution $M_W^2$ is **unique**,
  2. $\partial M_W / \partial \Delta r < 0$ strictly ($\Delta r_1 < \Delta r_2 \implies M_{W,2} < M_{W,1}$),
  3. Positive $\Delta r \in (0, 1)$ strictly lowers $M_W$ below its Born ($\Delta r = 0$) value (`sirlin_positive_dr_lowers_MW_vs_born`),
  4. Veltman top-quark $\Delta\rho > 0$ enters $\Delta r = \Delta\alpha - (c_W^2/s_W^2)\Delta\rho + \Delta r_{\mathrm{rem}}$ with a negative sign and therefore **strictly raises $M_W$** (`sirlin_veltman_top_raises_MW`).

### 2.2 Certified 100-dps Predictions vs PDG 2024 (`M_W = 80.3692 ± 0.0133 GeV`)

| Arm (`selected = "none"`) | $\Delta r$ | Predicted $M_W$ (GeV) | Pull vs PDG 2024 | Improvement vs Born |
|---|---|---|---|---|
| Born ($\Delta r = 0$) | `0` | `80.93881` | `+42.83σ` | baseline |
| Arm 1: 1-loop Sirlin + Marciano–Sirlin (1980) vertex/box + 2L/3L QCD $\Delta\rho$ + 1L Higgs log | `0.037394` | `80.34552` | `-1.78σ` | `24.1×` collapse |
| Arm 2: Full 2-loop Awramik–Czakon–Freitas–Weiglein (2004, PRD 69, 053006) at QOU inputs | `0.036817` | **`80.35526`** | **`-1.05σ`** | **`40.9×` collapse** |
| **Cross-sector QOU check:** Torus-link Plancherel trace $M_Z / ((P_3/P_2)([2]_{q_0}/2)^2)$ | — | **`80.35516`** | **`-1.06σ`** | agrees with ACFW 2L to **`0.10 MeV` (`1.2 ppm`)**! |

Remarkably, QOU's completely independent quantum-knot Plancherel trace mass ratio ($m_W = 80.35516\;\mathrm{GeV}$) and the full 2-loop radiative Sirlin $M_W$ evaluated at QOU's zero-fit $(1/\alpha_C, v_{\mathrm{weak}}, m_t, m_H, \alpha_s)$ ($80.35526\;\mathrm{GeV}$) agree to **`0.10 MeV`** (`1.2 ppm`, `0.007 σ_W`).

---

## 3. Pillar 2 — $Z$-Boson Partial & Total Widths ($\Gamma_Z, \Gamma_{\ell\ell}, \Gamma_{\mathrm{inv}}, R_\ell, N_\nu = 3$)

### 3.1 Pure Algebraic Identities (`ElectroweakPrecisionMWAndZWidthBridge.lean`, §3)
- Exact denominator-cleared Born channel polynomials (`z_channel_born_weights_identities`):
  - $2 W_\nu = 1$, $2 W_\ell(s) = 1 - 4 s + 8 s^2$,
  - $6 W_u(s) = 9 - 24 s + 32 s^2$, $6 W_d(s) = 9 - 12 s + 8 s^2$,
  - $6 W_{\mathrm{had}}(s) = 45 - 84 s + 88 s^2$ (5 active flavors $u, d, s, c, b$),
  - $6 W_{\mathrm{tot}}(3, s) = 63 - 120 s + 160 s^2$.
- **Unconditional Sum-of-Squares Positivity (`z_channel_weights_strictly_positive`):**
  Every channel polynomial is strictly positive for *all* $s$ in any ordered commutative ring:
  - $2 (2 W_\ell) = (4s - 1)^2 + 1 > 0$,
  - $22 (6 W_{\mathrm{had}}) = (44s - 21)^2 + 549 > 0$,
  - $10 (6 W_{\mathrm{tot}}(3, s)) = (40s - 15)^2 + 405 > 0$.
- **Exact $N_\nu = 3$ Generation Lock (`z_nnu_generation_lock_unique`), QCD $R_\ell$ Monotonicity (`z_Rl_qcd_monotonicity`), & Bernabéu–Pich–Santamaría `Z → b\bar{b}` Suppression (`z_bb_top_vertex_reduces_rho_b`):**
  Proves $\Gamma_Z(N_\nu) = \Gamma_Z(3) \iff N_\nu = 3$, proves $R_{\mathrm{QCD}} > 1 \implies R_\ell > R_\ell^{\mathrm{Born}}$, and proves heavy-top $Z \to b\bar{b}$ vertex suppression $\rho_b < \rho$.

### 3.2 Certified 100-dps Predictions vs LEP / PDG 2024

| Observable | Born ($\rho=1, \alpha_s=0$) | Arm A (pure 1L top+Higgs + 3L QCD) | Arm B (full 2L EW $\rho_\ell = 1.00501$ + 3L QCD) | PDG 2024 / LEP |
|---|---|---|---|---|
| $\Gamma_Z$ (GeV) | `2.42224` (`-31.9σ`) | `2.50242` (`+3.01σ`) | **`2.49410`** (**`-0.61σ`**, **`52.3×` collapse**) | `2.4955(23)` |
| $\Gamma_{\ell\ell}$ (MeV) | `83.40` | `84.261` (`+3.22σ`) | **`83.981`** (**`-0.03σ`**) | `83.984(86)` |
| $\Gamma_{\mathrm{inv}}$ (MeV) | `497.65` | `501.810` (`+1.87σ`) | **`500.141`** (**`+0.76σ`**) | `499.0(15)` |
| $\Gamma_{\mathrm{had}}$ (MeV) | `1674.2` | `1747.83` (`+1.72σ`) | **`1742.01`** (`-1.19σ`) | `1744.4(20)` |
| $R_\ell = \Gamma_{\mathrm{had}} / \Gamma_{\ell\ell}$ | `20.0744` (`-27.7σ`) | **`20.7429`** (**`-0.96σ`**, **`28.8×` collapse**) | **`20.7429`** (**`-0.96σ`**) | `20.767(25)` |
| $N_\nu$ | `3` (exact) | `3` (exact) | `3` (exact) | `2.9963(74)` |

---

## 4. Pillar 3 — Custodial Oblique $(S, T, U)$ Protection & Higgs Width $\Gamma_H$ Sanity Check

- **Custodial Protection (`custodial_tree_rho_one_iff_T_zero`, `peskin_takeuchi_oblique_dr_shift`):**
  The custodial $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \to \mathrm{SU}(2)_V$ bidoublet $\Phi = V_L \otimes V_R$ (PR #18917, #18929) locks tree-level $\rho_{\mathrm{tree}} = 1 \iff T_{\mathrm{tree}} = 0$. The residual $-1.05\sigma$ difference between $M_W^{\mathrm{ACFW}} = 80.3553\;\mathrm{GeV}$ and PDG 2024 $80.3692(133)\;\mathrm{GeV}$ corresponds to an implied oblique $T \approx +0.025$ (fully consistent with $T = 0$ at $1\sigma$).
- **Custodial Higgs Total Width Sanity Check (`higgs_width_channel_sum_positive`):**
  Evaluating the six dominant SM Higgs decay channels ($b\bar{b}, WW^*, gg, \tau^+\tau^-, c\bar{c}, ZZ^*$) with exact Keung–Marciano (1984) 3-body off-shell phase space $R_T(x)$ and NLO/NNLO QCD factors at custodial $m_H = 125.1930\;\mathrm{GeV}$ and promoted $v_{\mathrm{weak}} = 246.21964\;\mathrm{GeV}$ yields **`Γ_H = 3.965 MeV`** (`BR(b\bar{b}) = 59.6%`, `BR(WW^*) = 20.1%`, `BR(gg) = 8.6%`, `BR(\tau^+\tau^-) = 6.5%`, `BR(c\bar{c}) = 3.0%`, `BR(ZZ^*) = 2.2%`), within `2.6%` of the LHC HXSWG / PDG 2024 SM benchmark `4.07 MeV` and well inside the ATLAS/CMS direct measurement `3.2^{+2.4}_{-1.7} MeV`.

---

## 5. Literature References

1. **Veltman (1977):** M. Veltman, *Limit on mass differences in the Weinberg model*, Nucl. Phys. B **123** (1977) 89–99.
2. **Sirlin (1980):** A. Sirlin, *Radiative corrections in the $\mathrm{SU}(2)_L \times \mathrm{U}(1)$ theory: A simple renormalization framework*, Phys. Rev. D **22** (1980) 971–981.
3. **Marciano & Sirlin (1980):** W. J. Marciano and A. Sirlin, *Radiative corrections to neutrino-induced neutral-current phenomena in the $\mathrm{SU}(2)_L \times \mathrm{U}(1)$ theory*, Phys. Rev. D **22** (1980) 2695–2717.
4. **Keung & Marciano (1984):** W.-Y. Keung and W. J. Marciano, *Higgs-scalar decays: $H \to W^\pm + X$*, Phys. Rev. D **30** (1984) 248–250.
5. **Djouadi & Verzegnassi (1987):** A. Djouadi and C. Verzegnassi, *Virtual very heavy top effects in LEP/SLC precision measurements*, Phys. Lett. B **195** (1987) 265–271.
6. **Bernabéu, Pich & Santamaría (1988):** J. Bernabéu, A. Pich, and A. Santamaría, *$\Gamma(Z \to b\bar{b})$: A signature of hard mass terms for a heavy top quark*, Phys. Lett. B **200** (1988) 569–574.
7. **Hollik (1990):** W. F. L. Hollik, *Radiative corrections in the Standard Model and their role for precision tests of the electroweak theory*, Fortsch. Phys. **38** (1990) 165–260.
8. **Peskin & Takeuchi (1990, 1992):** M. E. Peskin and T. Takeuchi, *A new constraint on a strongly interacting Higgs sector*, Phys. Rev. Lett. **65** (1990) 964; *Estimation of oblique electroweak corrections*, Phys. Rev. D **46** (1992) 381–409.
9. **Avdeev, Fleischer, Mikhailov & Tarasov (1994):** L. Avdeev et al., *$\mathcal{O}(\alpha \alpha_s^2)$ correction to the electroweak $\rho$ parameter*, Phys. Lett. B **336** (1994) 560–566.
10. **Steinhauser (1998):** M. Steinhauser, *Leptonic contribution to the effective electromagnetic coupling constant up to three loops*, Phys. Lett. B **429** (1998) 158–161.
11. **Awramik, Czakon, Freitas & Weiglein (2004):** M. Awramik, M. Czakon, A. Freitas, and G. Weiglein, *Precise prediction for the $W$-boson mass in the Standard Model*, Phys. Rev. D **69** (2004) 053006 (`hep-ph/0311148`).
12. **Freitas (2014):** A. Freitas, *Higher-order electroweak corrections to the partial widths and branching ratios of the $Z$ boson*, JHEP **04** (2014) 070 (`arXiv:1401.2447`).
13. **Degrassi, Gambino & Giardino (2015):** G. Degrassi, P. Gambino, and P. P. Giardino, *The $m_W - m_Z$ interdependence in the Standard Model: a new scrutiny*, JHEP **05** (2015) 154 (`arXiv:1411.7040`).
14. **CODATA 2022 & PDG 2024:** E. Tiesinga et al. (CODATA 2022); S. Navas et al. (Particle Data Group), Phys. Rev. D **110** (2024) 030001.
