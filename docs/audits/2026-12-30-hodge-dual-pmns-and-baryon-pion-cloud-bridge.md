# Audit: Pure Hodge-Dual Two-Sector PMNS Closure (Zero `C_5` Phase), `SO(10)` `54`/`45` Seesaw Discriminator, `SU(6)` Chiral Pion-Cloud Baryon Closure & `#21727` Charm-Lock Invariance

- **Date:** 2026-12-30
- **Branch:** `antigravity/w7-pmns-seesaw-baryon-bridge`
- **Anchor & Policy:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `uses_N40 = false`, `WORK_DPS = 100`, `OUT_DPS = 85`, `FLINT_PREC_BITS = 384`, zero raw `float64`, zero numerical quadrature.
- **Stage-`T2` Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HodgeDualPMNSAndBaryonPionCloudBridge.lean` (`0` `sorry`, `0` custom axioms, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `lean-best-practices-lint`: `critical=0, major=0, minor=0`).
- **Certified Probe & Witness:**
  - `computations/standard_model/hodge_dual_pmns_and_baryon_pion_cloud_bridge_probe.py`
  - `computations/standard_model/hodge-dual-pmns-and-baryon-pion-cloud-bridge.witness.json`

---

## 1. Literature First

1. **Tribimaximal Neutrino Mixing, Charged-Lepton Corrections & `TM_2` Sum Rules:**
   - P. F. Harrison, D. H. Perkins, and W. G. Scott, *Tri-bimaximal mixing and the neutrino oscillation data*, Phys. Lett. B **530** (2002) 167.
   - S. F. King, *Predicting neutrino parameters from `SO(3)` family symmetry and quark-lepton unification*, JHEP **08** (2005) 105; S. Antusch and S. F. King, *Charged lepton corrections to neutrino mixing angles and CP phases revisited*, Phys. Lett. B **631** (2005) 42; C. H. Albright and W. Rodejohann, *Comparing trimaximal mixing and its variants with deviations from tri-bimaximal mixing*, Eur. Phys. J. C **62** (2009) 599.
   - C. Jarlskog, *Commutator of the quark mass matrices in the Standard Electroweak Model and a measure of maximal CP nonconservation*, Phys. Rev. Lett. **55** (1985) 1039.
2. **Weinberg Dimension-5 Operator RG & `SO(10)` Seesaw Scales:**
   - S. Antusch, J. Kersten, M. Lindner, and M. Ratz, *Running neutrino masses, mixings and CP phases: analytical results and phenomenological consequences*, Nucl. Phys. B **674** (2003) 401.
   - R. N. Mohapatra and J. W. F. Valle, *Neutrino mass and baryon-number nonconservation in superstring models*, Phys. Rev. D **34** (1986) 1642 (double / inverse seesaw mechanism).
3. **Baryon Octet/Decuplet Sum Rules & `SU(6)` Cloudy Bag Chiral Pion Cloud:**
   - A. De Rújula, H. Georgi, and S. L. Glashow, *Hadron masses in a gauge theory*, Phys. Rev. D **12** (1975) 147; Ya. B. Zeldovich and A. D. Sakharov, Yad. Fiz. **4** (1966) 395.
   - P. Federman, H. R. Rubinstein, and I. Talmi, *Potential models for baryons*, Phys. Lett. **22** (1966) 208; H. J. Lipkin, *Quark models and hadronic masses*, Phys. Rev. Lett. **41** (1978) 1629 (`GMO = 2 · DecCur`).
   - S. Théberge, A. W. Thomas, and G. A. Miller, *Pionic corrections to the MIT bag model: The `(3,3)` resonance*, Phys. Rev. D **22** (1980) 2838; A. W. Thomas, *Chiral symmetry and the bag model: A new starting point for nuclear physics*, Adv. Nucl. Phys. **13** (1984) 1 (exact `SU(6)` 56-plet pion self-energy weights `(N:57, Λ:36, Σ:20, Ξ:9; Δ:33, Σ*:20, Ξ*:9, Ω⁻:0)` and closed-form static bag integral `I(μ)`).
4. **Upstream QOU Corpus Bridges Built Upon:**
   - PR `#18933` (Wave 16 `BringCurvePMNSClosure`), PR `#19204` (`F3`/`F6`/`N70` Sweedler seesaw mediator ladder), PR `#20201` (GMO rung curvature & singlet mixing), PR `#21339` (`higgs-pair-bottom-tau` `SO(10)` `54`/`45` threshold scan), PR `#21565` (`weinberg-dim5-rg-and-chiral-ckm-alpha`), PR `#21727` (`BarEvenVertexConjugateMass.lean`, `prop:charm-lock-coefficient-from-bar-even-mass`, `c_10 = [3]_q^2`), and PR `#21750` (unimodular quantum-cup `Ê_{q⁻¹} = v E_{q⁻¹}` CKM closure & `SO(10)` `45` doublet mixing).

---

## 2. Pillar A1 — Pure Hodge-Dual Two-Sector Unimodular-Cup PMNS Closure (Zero `C_5` Phase)

### Algebraic Mechanism (Proved in Stage-`T2` Lean)

In Wave 16 (`#18933`), a single Hodge-imaginary charged-lepton generator `U_e(-i a_e, 0)† U_TBM` satisfied the exact obstruction (`pmns_single_hodge_tm2_obstruction`):
$$2 D_e^2 \left(1 - |U_{e3}|^2 - 3 |U_{e2}|^2\right) = -4 a_e^2 < 0 \implies \sin^2\theta_{12} > \tfrac{1}{3},$$
which forced Wave 16 to insert a separate Bring `C_5` pentagonal phase `φ_e = -2π/5` (`cos(2π/5) = (√5 - 1)/4 = 0.309017`).

Applying exact Hodge duality directly to PR `#21750`'s two-sector unimodular-cup CKM factorization (`U_u† U_d ↦ U_e† U_ν U_TBM`) introduces the orthogonal real up-sector neutrino step `a_ν` while keeping **only** the pure Hodge `π/2` relative phase (**zero** `C_5` phase, **zero** `N40`):

1. **Exact Orthogonal Reactor Quadrature (`pmns_two_sector_hodge_reactor_exact`):**
   $$2 (D_e D_\nu)^2 |U_{e3}|^2 = 4 \left(a_e^2 (1 - a_\nu^2)^2 + a_\nu^2 (1 - a_e^2)^2\right).$$
2. **Exact Solar `TM_2`-Floor Breaking (`pmns_two_sector_hodge_solar_exact` & `_below_third`):**
   $$(D_e D_\nu)^2 \left(1 - 3 |U_{e2}|^2\right) = 4 a_\nu (1 - a_\nu^2)(1 - 6 a_e^2 + a_e^4) > 0 \quad (0 < a_\nu < 1,\; 6 a_e^2 < 1).$$
   Because `a_ν / a_e = a_u / a_d = 1/[3]_{q_0}`, the orthogonal two-sector interference produces an effective solar cosine `1 / √(1 + [3]_{q_0}^2) = 0.312132`, within `+1.01%` of `cos(2π/5) = 0.309017` **without invoking any `C_5` pentagonal phase**.
3. **Exact Leptonic Jarlskog `a_ν`-Invariance (`pmns_two_sector_hodge_jarlskog_an_invariant`):**
   $$18 (D_e D_\nu)^4 J_{\mathrm{CP}}^{\mathrm{PMNS}} = 6 a_e (a_e - 1)(a_e + 1) D_e^2 D_\nu^4 \implies 3 J_{\mathrm{CP}}^{\mathrm{PMNS}} = -\frac{a_e (1 - a_e^2)}{(1 + a_e^2)^2}.$$
   The neutrino step `a_ν` cancels identically out of `J_CP^PMNS` to all orders, preserving maximal Hodge-dual leptonic CP violation (`δ_CP ≈ 260°`) while lowering `sin²θ₁₂` below `1/3`.

### Verified 85-dps Zero-Fit PMNS Comparison (`q0Anchor = "proton"`, `selected = "none"`)

With bare Hecke steps `a_d = h_0/[2]_{q_0}`, `a_u = h_0/([2]_{q_0}[3]_{q_0})`, `c_d = a_d^2`, `c_u = a_u/2`, and `v = √q_0` (using the `U_TBM` basis with third column `(0, 1/√2, 1/√2)^T`):

| Arm | `C_5` Phase? | `sin²θ₁₃` (IC24 pull) | `sin²θ₁₂` (NuFIT pull) | `sin²θ₂₃` (IC24 / IC19 / PDG pull) | `J_CP^PMNS` | `δ_CP` |
|---|---|---|---|---|---|---|
| **`Hodge_Cup_A_upper`** (`z_e=(-i v⁻¹ a_d, -v a_u), z_ν=(-v⁻¹ a_u, 0)`) | **No** | `0.022383` (`+0.75σ`) | `0.29925` (`-0.73σ`) | **`0.56107`** (**`+0.00σ`** / `+5.36σ` / `+0.67σ`) | `-0.03269` | `259.6°` |
| **`Hodge_Cup_C_upper`** (`z_e=(-i v⁻¹ a_d, -a_u), z_ν=(-v⁻¹ a_u, 0)`) | **No** | `0.022316` (`+0.63σ`) | `0.29929` (`-0.73σ`) | **`0.55743`** (`-0.24σ` / `+5.14σ` / `+0.50σ`) | `-0.03268` | `259.6°` |
| **`Hodge_Cup_G_lower_stage4A`** (`z_e=(-i a_d, -c_d), z_ν=(-v⁻¹ a_u, -v c_u)`) | **No** | **`0.021941`** (**`-0.02σ`**) | `0.30055` (`-0.62σ`) | **`0.47386`** (`-5.81σ` / **`+0.23σ`** / `-3.48σ`) | `-0.03271` | `260.5°` |
| `Hodge_Pure_12` (`z_e=(-i v⁻¹ a_d, 0), z_ν=(-v⁻¹ a_u, 0)`) | No | `0.021038` (`-1.57σ`) | `0.29984` (`-0.68σ`) | `0.48925` (`-4.78σ` / `+1.13σ` / `-2.75σ`) | `-0.03195` | `259.2°` |
| `Single_Sector_Hodge` control (`z_e=(-i a_d, 0), z_ν=(0,0)`) | No | `0.021157` (`-1.37σ`) | `0.34054` (**`+2.71σ` OBSTRUCTED**) | `0.48919` (`-4.79σ` / `+1.13σ` / `-2.75σ`) | `-0.03355` | `275.9°` |
| `Wave16_ArmA_C5_baseline` (`z_e=(a_d e^{-2πi/5}, -a_u), z_ν=(0,0)`) | Yes | `0.022575` (`+1.08σ`) | `0.29912` (`-0.74σ`) | `0.55738` (`-0.24σ` / `+5.14σ` / `+0.49σ`) | `-0.03270` | `258.3°` |

Both the upper-octant (`Hodge_Cup_A`: all 3 angles `≤ 0.75σ` vs NuFIT 6.0 IC24) and lower-octant (`Hodge_Cup_G`, literally the exact PR `#21750` Stage 4A unimodular-cup CKM steps: all 3 angles `≤ 0.62σ` vs NuFIT 6.0 IC19 w/ Super-K, with `sin²θ₁₃ = 0.021941` at `-0.02σ` vs IC24) achieve sub-`1σ` closure **with zero `C_5` pentagonal phase**.

---

## 3. Pillar A2 — Seesaw `SO(10)` `54` vs `45` & `#19204` `N70` Double-Seesaw Discriminator

Cross-wiring `#21339` (`higgs-pair-bottom-tau.witness.json`), `#19204` (`f3-f6-n70-seesaw-mediator.witness.json`), and `#21565` (`weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json`) against the QOU Sweedler rung-14 scale `Λ₁₄ = M_R^{(14)} = 6.9359 × 10¹⁰ GeV` (`log10 Λ₁₄ = 10.8411`, where `m_τ`-anchored ribbon Type-I gives `50.53 meV` tree / `38.25 meV` two-way RG with `R_RG = 0.7570`):

| `SO(10)` Partner & Loop Order | `log10(v_R / GeV)` Range | `v_R / Λ₁₄` | Straddles `Λ₁₄`? | Ribbon Type-I Tree `m_{ν_3}` (meV) | Ribbon Type-I 2-Way RG `m_{ν_3}` (meV) | Straddles JUNO `50.09 meV` (RG)? |
|---|---|---|---|---|---|---|
| **`partner_54` (2L)** | `[10.615, 10.935]` | `[0.595, 1.242]` | **Yes** | `[40.68, 84.98]` | **`[30.79, 64.33]`** | **Yes** |
| `partner_54` (3L) | `[10.874, 11.186]` | `[1.078, 2.211]` | No | `[22.86, 46.88]` | `[17.30, 35.48]` | No |
| `partner_45` (2L) | `[10.781, 11.332]` | `[0.871, 3.096]` | Yes | `[16.32, 58.04]` | `[12.36, 43.93]` | No |
| `partner_45` (3L) | `[11.035, 11.582]` | `[1.564, 5.504]` | No | `[9.18, 32.32]` | `[6.95, 24.46]` | No |

- **Discriminator:** Under 2L running, `SO(10)` `partner_54` straddles both `Λ₁₄` and JUNO `m_atm = 50.09(28) meV` even after full two-way Weinberg dim-5 RG suppression (`[30.79, 64.33] meV`). Under 3L running (or `partner_45`), bare `m_τ`-anchored Type-I drops below `25 meV`, selecting `#19204`'s `N70` rung-15 double-seesaw ladder (`n70_double_seesaw_rung_identity`: `Λ₁₄² = Λ₁₃ Λ₁₅`, `M_{N_R} = 3.572 × 10¹⁰ GeV` at 2L where `m_D = 1.338 GeV ≈ m_c(m_c)` matches JUNO `50.09 meV`).

---

## 4. Pillar B1 — Zero-Quadrature `SU(6)` 56-Plet Cloudy Bag Baryon Closure

### Algebraic Theorems (`HodgeDualPMNSAndBaryonPionCloudBridge.lean`)

Adding the exact `SU(6)` 56-plet chiral pion-cloud self-energy `-C_SU6(B) e_π` (`C_SU6 = (N:57, Λ:36, Σ:20, Ξ:9; Δ:33, Σ*:20, Ξ*:9, Ω⁻:0)`, decomposing into octet-intermediate `(25, 12, 12, 1; 8, 8, 4, 0)` + decuplet-intermediate `(32, 24, 8, 8; 25, 12, 5, 0)`) to Wave 19's Sakharov–Zeldovich baryon spectrum proves:

1. **Decuplet-Intermediate GMO Cancellation (`su6_pion_cloud_decuplet_gmo_exact_zero`):** `2(32 + 8) - (3·24 + 8) = 0`.
2. **Octet-Intermediate Negative GMO Drive (`su6_pion_cloud_octet_gmo_negative`):** `2(-25 - 1) - (3(-12) - 12) = -4`.
3. **Exact DGG & LFR Preservation (`su6_pion_cloud_preserves_dgg_sum_rule`, `_lfr_identity`):** Both `2(Σ* - Σ) + 3(Σ - Λ) = 2(Δ - N)` and `GMO = 2 · DecCur` hold identically for all `e_π`.
4. **Simultaneous Sign-Flip Criterion (`baryon_gmo_and_decuplet_sign_flip_criterion`):**
   $$\mathrm{GMO} = 2 \left(A_B (1 - x)^2 - 2 e_\pi\right), \qquad \mathrm{DecCur}_1 = \mathrm{DecCur}_2 = A_B (1 - x)^2 - 2 e_\pi,$$
   flipping strictly negative iff `e_π > A_B (1 - x)^2 / 2 = 2.5338 MeV`.
5. **Meson-vs-Baryon `#20201` Rung-Curvature Dichotomy (`meson_vs_baryon_rung_curvature_sign_dichotomy`):** Positive strange-rung curvature `Δ² = f₂ - 2 f₁ + f₀ > 0` yields `-6 Δ² < 0` on mesons (matching PDG) but `+2 Δ² > 0` on baryons (opposite to PDG), explaining algebraically why baryons require the chiral pion cloud.

### Verified Zero-Quadrature 85-dps Baryon Spectrum (`I(μ)` Closed Form, `selected = "none"`)

Using the exact zero-quadrature Cloudy Bag static integral `I(μ) = (9π / (4 μ³)) ((1 + μ)² e^{-2μ} - (1 - μ²))` (`μ = m_π R`), `e_π = (3 / (400 π²)) (g_A / f_π)² R^{-3} I(μ)` with QOU covariant `g_A = 1.26562` and `f_π = ℏ_{q_0} M_p = 92.966 MeV`, anchored at `M_N` and dressed `Λ - N = (m_K - m_π)/2`:

| Zero-Fit Radius Arm | `R` (fm) | `e_π` (MeV) | `Δ - N` (MeV, rel err vs `293.08`) | `GMO` (MeV, PDG `-25.80`) | 7-Baryon Mean `|err|` | 7-Baryon Max `|err|` |
|---|---|---|---|---|---|---|
| `Wave19_baseline_no_pion_cloud` | `∞` | `0.000` | `279.25` (`-4.72%`) | `+10.14` | `0.838%` | `1.450%` |
| `SU6_CBM_R_bond_fpi_hbar` (`3/(2 m_π)`) | `2.121` | `0.371` | `288.15` (`-1.68%`) | `+8.65` | `0.624%` | `1.021%` |
| **`SU6_CBM_R_MIT_4_fpi_hbar` (`4 x_0 / M_p`)** | **`1.718`** | **`0.763`** | **`297.56` (`+1.53%`)** | `+7.08` | **`0.503%`** | **`1.145%`** |
| **`SU6_CBM_R_MIT_4_fpi_GT` (`f_π^{GT}`)** | **`1.718`** | **`0.739`** | **`296.97` (`+1.33%`)** | `+7.18` | **`0.503%`** | **`1.134%`** |
| `SU6_CBM_R_pi_fpi_hbar` (`1 / m_π`) | `1.414` | `1.465` | `314.41` (`+7.28%`) | `+4.27` | `0.744%` | `1.731%` |
| `SU6_CBM_R_MIT_3_fpi_hbar` (`3 x_0 / M_p`) | `1.289` | `1.986` | `326.92` (`+11.55%`) | `+2.19` | `1.106%` | `2.746%` |
| **`SU6_CBM_R4_compact_fpi_hbar` (`4 / M_p`)** | **`0.841`** | **`7.806`** | `466.59` (`+59.2%`) | **`-21.09` (`< 0`!)** | `5.699%` | `14.082%` |

Per-baryon improvement from Wave 19 (`e_π = 0`) to the exact MIT virial radius `R_MIT_4 = 4 x_0 / M_p` (`1.67×` mean error cut, `3.1×` `Δ - N` error cut):

| Baryon | Wave 19 (`e_π = 0`) | `R_MIT_4` (`e_π = 0.763 MeV`) | PDG 2024 (MeV) |
|---|---|---|---|
| `N` (anchor) | `938.910` (`-0.001%`) | `938.910` (`-0.001%`) | `938.919` |
| `Λ` | `1115.963` (`+0.025%`) | `1115.963` (`+0.025%`) | `1115.683` |
| `Σ` | `1177.393` (`-1.321%`) | **`1189.602` (`-0.297%`)** | `1193.15` |
| `Ξ` | `1328.799` (`+0.798%`) | `1333.377` (`+1.145%`) | `1318.28` |
| `Δ` | `1218.156` (`-1.124%`) | **`1236.469` (`+0.363%`)** | `1232.0` |
| `Σ*` | `1364.495` (`-1.450%`) | **`1376.703` (`-0.568%`)** | `1384.57` |
| `Ξ*` | `1515.900` (`-1.141%`) | **`1520.479` (`-0.843%`)** | `1533.4` |
| `Ω⁻` | `1672.374` (`-0.005%`) | `1667.795` (`-0.278%`) | `1672.45` |

---

## 5. Pillar B2 — `#21727` Charm-Lock Invariance Under `SO(10)` `45` Doublet Mixing

Theorem `charm_lock_invariant_under_doublet_mixing` proves `(c_Q y_b)^2 y_c - [3]_q^2 (c_Q y_s)^2 y_t = c_Q^2 (y_b^2 y_c - [3]_q^2 y_s^2 y_t)`. On `BD-1` (`k_R = 14`, `GJ_classical_3` from `heavy-quark-unification-rg.witness.json`), applying `SO(10)` `45` self-dual quark-doublet mixing `c_Q = 1/√2` simultaneously cuts:
- `m_b(m_b)`: `5.870 GeV` (`+40.34%`) → **`4.151 GeV` (`-0.76%`, `53×` error reduction)**,
- `m_s(2 GeV)`: `137.36 MeV` (`+46.91%`) → **`97.13 MeV` (`+3.88%`, `12×` error reduction)**,
while leaving `#21727`'s proved bar-even charm lock `m_c(m_c) = 1.316 GeV` (`+3.40%`) **identically invariant** (`ratio_mb_over_ms_sq_invariance_err = 2.40 × 10^{-101}`, `norm_form_cQ_sq_scaling_err = 4.57 × 10^{-100}`).

---

## 6. Verification & Honest Open Conditional Bridges

- **Symbolic & Lean Verification:** All 15 polynomial identities verified to exact `0` in SymPy and proved in pure Stage-`T2` Lean (`lean-best-practices-lint`: `critical=0, major=0, minor=0`).
- **384-Bit FLINT Ball-Arithmetic Cross-Check:** Max `|mpmath - flint.arb|` across all Pillar A PMNS angles/Jarlskog invariants and Pillar B Cloudy Bag observables is **`3.65 × 10^{-92}`** (`< 10^{-84}` threshold).
- **Zero-Float64 AST Audit:** `0` float literals, `0` `float()` calls, `0` `.dps =` mutations, `0` `math` imports, `0` numerical quadrature calls.
- **Honest Open Conditional Bridges:**
  1. **PMNS `θ₂₃` Octant Selection:** Both upper-octant (`Hodge_Cup_A/C`, matching NuFIT 6.0 IC24) and lower-octant (`Hodge_Cup_G`, matching NuFIT 6.0 IC19 w/ Super-K) are reported with `selected = "none"`; selecting the `(2,3)` lepton step sign/magnitude from first principles remains open alongside experimental octant resolution.
  2. **Static vs Recoil Cloudy Bag Radius Split:** In the zero-quadrature static Cloudy Bag limit (`ω_k` denominator without intermediate-state recoil `M_{B'} - M_B`), `R_MIT_4 = 1.72 fm` minimizes the 7-baryon mass error to `0.503%` (with `Δ - N` at `+1.53%`), whereas the compact QOU scale `R_4 = 0.84 fm` flips `GMO` to `-21.09 MeV` (close to PDG `-25.80 MeV`) at the cost of overshooting `Δ - N`. Resolving both simultaneously requires non-degenerate intermediate baryon mass-splitting (`B → B' π` recoil `ω_k + M_{B'} - M_B`) at intermediate bag radius (`R ≈ 1.0–1.3 fm`), left cleanly open for a future non-static chiral propagator derivation.
  3. **`F6` Seesaw Mechanism Selection:** Distinguishing 2L `SO(10)` `partner_54` direct Type-I from 3L `partner_45` + `N70` double seesaw remains open under `selected = "none"`.
