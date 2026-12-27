/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Zero-Fit Electroweak Precision Observables (EWPO): Sirlin `M_W` / `Δr`, Custodial `(S, T)`,
# and `Z`-Boson Partial & Total Widths (`Γ_Z`, `R_ℓ`, `N_ν = 3`)

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder K] [IsStrictOrderedRing K]`) algebraic bridge
formalizing the exact denominator-cleared electroweak precision relations atop QOU's zero-fit
inputs:
- promoted custodial `σ = -1` electroweak VEV `v_weak = 246.2196436 GeV` (`PR #18946`, `#18917`),
- custodial 1-loop Bring–Goldstone Higgs mass `m_H = 125.1930 GeV` (`PR #18929`),
- 2-loop Pendleton–Ross top pole mass `m_t = 172.5135 GeV` (`PR #18944`),
- Form C Bloch `B_3` two-loop fine-structure constant `1/α = 137.035999174` (`PR #18950`).

## Main Theorems (Zero `sorry`, Zero `[Field]`, Zero `ℝ`/`ℂ`/`ℚ`, Zero `Matrix`, Zero `Classical`)

### Section 1: Sirlin `Δr` Relation & `W`-Boson Mass Monotonicity (`[CommRing R]` & Ordered Rings)
1. `sirlin_A0_sq_eq_pi_alpha_vsq`: Under `G_F * (sqrt2 * v²) = 1`, `√2` cancels identically:
   `A_0² = π α / (√2 G_F) = π α v²`.
2. `sirlin_cleared_quadratic_and_discriminant`: Cleared Sirlin equation
   `M_W² (M_Z² - M_W²) (1 - Δr) = A_0² M_Z²` rewrites as the completed square
   `(2 M_W² - M_Z²)² (1 - Δr) = M_Z² (M_Z² (1 - Δr) - 4 A_0²)`.
3. `sirlin_upper_branch_difference_identity`: For any two solutions at `(Δr₁, Δr₂)`,
   `(1 - Δr₁)(1 - Δr₂)(M_W1² - M_W2²)(M_W1² + M_W2² - M_Z²) = A_0² M_Z² (Δr₂ - Δr₁)`.
4. `sirlin_monotone_in_dr`: Strict monotonicity `∂M_W / ∂Δr < 0` on the physical upper branch
   `M_Z² < 2 M_W²` (`c_W² > 1/2`): `Δr₁ < Δr₂ → M_W2² < M_W1²`.
5. `sirlin_upper_branch_unique`: Uniqueness of the physical upper-branch `M_W²` solution.
6. `sirlin_positive_dr_lowers_MW_vs_born`: `0 < Δr < 1` strictly lowers `M_W²` below Born (`Δr = 0`).
7. `sirlin_veltman_top_raises_MW`: In `Δr = Δα - (c_W²/s_W²) Δρ + Δr_rem`, increasing `Δρ > 0`
   (heavier top quark) strictly lowers `Δr` and raises `M_W²`.

### Section 2: Custodial `SU(2)_L × SU(2)_R → SU(2)_V` Protection & Peskin–Takeuchi `(S, T, U)`
8. `custodial_tree_rho_one_iff_T_zero`: Tree-level `M_W² = M_Z² c_W²` enforces `ρ_tree = 1`
   and `T_tree = 0`; oblique shift `ρ = 1 + α T` gives `M_W² - M_Z² c_W² = M_Z² c_W² α T`.
9. `peskin_takeuchi_oblique_dr_shift`: Cleared Peskin–Takeuchi oblique shift on `Δr`, proving
   `S = T = U = 0 → Δr_oblique = 0` and custodial `T > 0` (`S = U = 0`) gives `Δr_oblique < 0`.

### Section 3: Exact `Z`-Boson Partial & Total Widths, Positivity, `R_ℓ`, and `N_ν = 3` Lock
10. `z_channel_born_weights_identities`: Exact cleared Born fermion-channel polynomials
    (`2 W_ν = 1`, `2 W_ℓ = 1 - 4 s + 8 s²`, `6 W_u = 9 - 24 s + 32 s²`, `6 W_d = 9 - 12 s + 8 s²`,
    `6 W_had = 45 - 84 s + 88 s²`, `6 W_tot(3, s) = 63 - 120 s + 160 s²`).
11. `z_channel_weights_strictly_positive`: Unconditional strict positivity of `W_ℓ`, `W_u`,
    `W_d`, `W_had`, and `W_tot(3, s)` for EVERY `s` in any ordered commutative ring (via exact
    sum-of-squares decompositions with strictly positive discriminants).
12. `z_quarter_angle_exact_ratios`: Exact ratios at `s = 1/4` (`4 s = 1`): `Γ_inv / Γ_ℓℓ = 2 N_ν`
    (`= 6` for `N_ν = 3`) and `3 W_had = 59 W_ℓ`.
13. `z_nnu_generation_lock_unique`: Exact `N_ν = 3` generation count uniqueness from `Γ_inv` and
    `Γ_Z(N_ν) = Γ_Z(3) ↔ N_ν = 3`.
14. `z_Rl_qcd_monotonicity`: QCD factor `R_QCD > 1` strictly raises `R_ℓ = (W_had / W_ℓ) R_QCD`
    above Born.
15. `z_bb_top_vertex_reduces_rho_b`: Bernabéu–Pich–Santamaría top-vertex shift
    `3 ρ_b = ρ (3 - 4 Δρ₁)` strictly suppresses `ρ_b < ρ` when `Δρ₁ > 0`.
16. `z_total_width_positive_and_monotone_in_rho`: Total `Γ_Z > 0` and strictly increasing in `ρ`.
17. `higgs_width_channel_sum_positive`: Custodial Higgs width channel sum positivity.
18. `ElectroweakPrecisionZeroFitBridge` & `ewpo_zero_fit_bridge_consequences`: Conditional
    zero-fit EWPO bridge carrier (`§3b-cond`, NO global instance).

Audit: `docs/audits/2026-12-24-ew-precision-mw-rho-zwidth-bridge.md`
Probe: `computations/standard_model/electroweak_precision_mw_and_zwidth_bridge_probe.py`
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakPrecisionMWAndZWidthBridge

/-! ## Section 1: Sirlin `Δr` Relation & `W`-Boson Mass Monotonicity -/

section SirlinRing

variable {R : Type*} [CommRing R]

/-- **Exact `√2` cancellation in the Sirlin constant `A_0² = π α / (√2 G_F) = π α v²`:**
Whenever `G_F * (sqrt2 * v²) = 1` (the Fermi relation `G_F = 1 / (√2 v²)`), the cleared
Sirlin constant `A_0²` satisfies `G_F * sqrt2 * A_0² = p * α` if and only if
`G_F * sqrt2 * (A_0² - p * α * v²) = 0`; in particular `A_0² = p * α * v²` solves it identically. -/
theorem sirlin_A0_sq_eq_pi_alpha_vsq (p α v sqrt2 GF A0sq : R)
    (hGF : GF * (sqrt2 * v ^ 2) = 1) :
    (A0sq = p * α * v ^ 2 → GF * sqrt2 * A0sq = p * α) ∧
    (GF * sqrt2 * A0sq = p * α → A0sq = p * α * v ^ 2) := by
  refine ⟨?_, ?_⟩
  · intro hA
    linear_combination GF * sqrt2 * hA + p * α * hGF
  · intro hS
    linear_combination v ^ 2 * hS - A0sq * hGF

/-- **Cleared Sirlin quadratic & completed-square discriminant identity:**
Under the cleared Sirlin relation `MW2 * (MZ2 - MW2) * (1 - dr) = A0sq * MZ2`,
`(2 MW2 - MZ2)² * (1 - dr) = MZ2 * (MZ2 * (1 - dr) - 4 A0sq)` identically over `[CommRing R]`. -/
theorem sirlin_cleared_quadratic_and_discriminant (MW2 MZ2 A0sq dr : R)
    (hsir : MW2 * (MZ2 - MW2) * (1 - dr) = A0sq * MZ2) :
    (2 * MW2 - MZ2) ^ 2 * (1 - dr) = MZ2 * (MZ2 * (1 - dr) - 4 * A0sq) := by
  linear_combination -4 * hsir

/-- **Exact difference identity for two Sirlin `M_W²` solutions at `(dr₁, dr₂)`:**
`(1 - dr₁)(1 - dr₂)(MW2₁ - MW2₂)(MW2₁ + MW2₂ - MZ2) = A0sq * MZ2 * (dr₂ - dr₁)`. -/
theorem sirlin_upper_branch_difference_identity (MW2_1 MW2_2 MZ2 A0sq dr1 dr2 : R)
    (h1 : MW2_1 * (MZ2 - MW2_1) * (1 - dr1) = A0sq * MZ2)
    (h2 : MW2_2 * (MZ2 - MW2_2) * (1 - dr2) = A0sq * MZ2) :
    (1 - dr1) * (1 - dr2) * (MW2_1 - MW2_2) * (MW2_1 + MW2_2 - MZ2) =
      A0sq * MZ2 * (dr2 - dr1) := by
  linear_combination (1 - dr1) * h2 - (1 - dr2) * h1

end SirlinRing

section SirlinOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict monotonicity `∂M_W / ∂Δr < 0` on the physical upper branch (`c_W² > 1/2`):**
For `MZ2 > 0`, `A0sq > 0`, `dr₁ < dr₂ < 1`, and two upper-branch Sirlin solutions satisfying
`MZ2 < 2 MW2_1` and `MZ2 < 2 MW2_2`, necessarily `MW2_2 < MW2_1`. -/
theorem sirlin_monotone_in_dr (MW2_1 MW2_2 MZ2 A0sq dr1 dr2 : K)
    (hMZ : 0 < MZ2) (hA0 : 0 < A0sq)
    (hdr : dr1 < dr2) (h1lt : dr1 < 1) (h2lt : dr2 < 1)
    (hub1 : MZ2 < 2 * MW2_1) (hub2 : MZ2 < 2 * MW2_2)
    (h1 : MW2_1 * (MZ2 - MW2_1) * (1 - dr1) = A0sq * MZ2)
    (h2 : MW2_2 * (MZ2 - MW2_2) * (1 - dr2) = A0sq * MZ2) :
    MW2_2 < MW2_1 := by
  have hid := sirlin_upper_branch_difference_identity MW2_1 MW2_2 MZ2 A0sq dr1 dr2 h1 h2
  have h1d : 0 < 1 - dr1 := sub_pos.mpr h1lt
  have h2d : 0 < 1 - dr2 := sub_pos.mpr h2lt
  have hsum : 0 < MW2_1 + MW2_2 - MZ2 := by linarith
  have hrhs : 0 < A0sq * MZ2 * (dr2 - dr1) :=
    mul_pos (mul_pos hA0 hMZ) (sub_pos.mpr hdr)
  have hfac : 0 < (1 - dr1) * (1 - dr2) * (MW2_1 + MW2_2 - MZ2) :=
    mul_pos (mul_pos h1d h2d) hsum
  have hprod : 0 < (MW2_1 - MW2_2) * ((1 - dr1) * (1 - dr2) * (MW2_1 + MW2_2 - MZ2)) := by
    have heq : (MW2_1 - MW2_2) * ((1 - dr1) * (1 - dr2) * (MW2_1 + MW2_2 - MZ2)) =
        (1 - dr1) * (1 - dr2) * (MW2_1 - MW2_2) * (MW2_1 + MW2_2 - MZ2) := by ring
    rw [heq, hid]; exact hrhs
  rcases le_or_gt MW2_1 MW2_2 with hle | hgt
  · have hnp : (MW2_1 - MW2_2) * ((1 - dr1) * (1 - dr2) * (MW2_1 + MW2_2 - MZ2)) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hle) hfac.le
    linarith
  · exact hgt

/-- **Uniqueness of the physical upper-branch Sirlin solution (`c_W² > 1/2`):**
At fixed `(MZ2, A0sq, dr)` with `dr < 1`, any two solutions satisfying `MZ2 < 2 MW2` coincide. -/
theorem sirlin_upper_branch_unique (MW2_1 MW2_2 MZ2 A0sq dr : K)
    (hlt : dr < 1) (hub1 : MZ2 < 2 * MW2_1) (hub2 : MZ2 < 2 * MW2_2)
    (h1 : MW2_1 * (MZ2 - MW2_1) * (1 - dr) = A0sq * MZ2)
    (h2 : MW2_2 * (MZ2 - MW2_2) * (1 - dr) = A0sq * MZ2) :
    MW2_1 = MW2_2 := by
  have hid := sirlin_upper_branch_difference_identity MW2_1 MW2_2 MZ2 A0sq dr dr h1 h2
  have hzero : (1 - dr) * (1 - dr) * (MW2_1 - MW2_2) * (MW2_1 + MW2_2 - MZ2) = 0 := by
    rw [hid]; ring
  have h1d : 0 < 1 - dr := sub_pos.mpr hlt
  have hsum : 0 < MW2_1 + MW2_2 - MZ2 := by linarith
  have hfac : 0 < (1 - dr) * (1 - dr) * (MW2_1 + MW2_2 - MZ2) :=
    mul_pos (mul_pos h1d h1d) hsum
  have hprod : (MW2_1 - MW2_2) * ((1 - dr) * (1 - dr) * (MW2_1 + MW2_2 - MZ2)) = 0 := by
    linear_combination hzero
  rcases mul_eq_zero.mp hprod with h | h
  · exact sub_eq_zero.mp h
  · exact absurd h hfac.ne'

/-- **Positive `Δr ∈ (0, 1)` strictly lowers `M_W²` below its Born (`Δr = 0`) value:** -/
theorem sirlin_positive_dr_lowers_MW_vs_born (MW2_born MW2_rad MZ2 A0sq dr : K)
    (hMZ : 0 < MZ2) (hA0 : 0 < A0sq) (hdr0 : 0 < dr) (hdr1 : dr < 1)
    (hubB : MZ2 < 2 * MW2_born) (hubR : MZ2 < 2 * MW2_rad)
    (hB : MW2_born * (MZ2 - MW2_born) = A0sq * MZ2)
    (hR : MW2_rad * (MZ2 - MW2_rad) * (1 - dr) = A0sq * MZ2) :
    MW2_rad < MW2_born := by
  have hB' : MW2_born * (MZ2 - MW2_born) * (1 - 0) = A0sq * MZ2 := by
    linear_combination hB
  exact sirlin_monotone_in_dr MW2_born MW2_rad MZ2 A0sq 0 dr hMZ hA0 hdr0 (by norm_num) hdr1
    hubB hubR hB' hR

/-- **Veltman top-quark `Δρ > 0` shift strictly lowers `Δr` and raises `M_W²`:**
In the cleared decomposition `sW2 * dr = sW2 * da - cW2 * drho + sW2 * drRem`, increasing
`drho₁ < drho₂` (with `cW2 > 0, sW2 > 0`) strictly decreases `dr₂ < dr₁`, raising `MW2_1 < MW2_2`. -/
theorem sirlin_veltman_top_raises_MW (MW2_1 MW2_2 MZ2 A0sq sW2 cW2 da drRem drho1 drho2 dr1 dr2 : K)
    (hMZ : 0 < MZ2) (hA0 : 0 < A0sq) (hs : 0 < sW2) (hc : 0 < cW2)
    (hdrho : drho1 < drho2) (h1lt : dr1 < 1) (h2lt : dr2 < 1)
    (hub1 : MZ2 < 2 * MW2_1) (hub2 : MZ2 < 2 * MW2_2)
    (hd1 : sW2 * dr1 = sW2 * da - cW2 * drho1 + sW2 * drRem)
    (hd2 : sW2 * dr2 = sW2 * da - cW2 * drho2 + sW2 * drRem)
    (h1 : MW2_1 * (MZ2 - MW2_1) * (1 - dr1) = A0sq * MZ2)
    (h2 : MW2_2 * (MZ2 - MW2_2) * (1 - dr2) = A0sq * MZ2) :
    dr2 < dr1 ∧ MW2_1 < MW2_2 := by
  have hsdiff : sW2 * (dr1 - dr2) = cW2 * (drho2 - drho1) := by
    linear_combination hd1 - hd2
  have hdr : dr2 < dr1 := by
    have hpos : 0 < sW2 * (dr1 - dr2) := by
      rw [hsdiff]; exact mul_pos hc (sub_pos.mpr hdrho)
    rcases le_or_gt dr1 dr2 with hle | hgt
    · have hnp : sW2 * (dr1 - dr2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hs.le (sub_nonpos.mpr hle)
      linarith
    · exact hgt
  exact ⟨hdr, sirlin_monotone_in_dr MW2_2 MW2_1 MZ2 A0sq dr2 dr1 hMZ hA0 hdr h2lt h1lt hub2 hub1 h2 h1⟩

end SirlinOrdered

/-! ## Section 2: Custodial `SU(2)_L × SU(2)_R → SU(2)_V` Protection & Oblique `(S, T, U)` -/

section CustodialOblique

/-- **Custodial tree-level `ρ = 1 ⇔ T = 0` identity (`[CommRing R]`):**
Under `MW2 = ρ * MZ2 * cW2` and `ρ = 1 + α * T`, `MW2 - MZ2 * cW2 = MZ2 * cW2 * α * T`.
In particular custodial protection `T = 0` locks `ρ = 1` and `MW2 = MZ2 * cW2`. -/
theorem custodial_tree_rho_one_iff_T_zero {R : Type*} [CommRing R]
    (MW2 MZ2 cW2 ρ α T : R)
    (hMW : MW2 = ρ * MZ2 * cW2) (hρ : ρ = 1 + α * T) :
    MW2 - MZ2 * cW2 = MZ2 * cW2 * α * T ∧ (T = 0 → ρ = 1 ∧ MW2 = MZ2 * cW2) := by
  refine ⟨?_, ?_⟩
  · linear_combination hMW + MZ2 * cW2 * hρ
  · intro hT
    refine ⟨by linear_combination hρ + α * hT, ?_⟩
    linear_combination hMW + MZ2 * cW2 * hρ + MZ2 * cW2 * α * hT

/-- **Cleared Peskin–Takeuchi (1990/1992) oblique shift on `Δr`:**
Cleared of denominators (`4 sW2²`), `4 sW2² * dr_obl = α * (2 sW2 * S - 4 sW2 * cW2 * T - (cW2 - sW2) * U)`.
Proves:
1. Custodial SM reference (`S = T = U = 0`) forces `dr_obl = 0` (when `sW2 > 0`).
2. Pure custodial-breaking `T > 0` (`S = U = 0`, `α, sW2, cW2 > 0`) forces `dr_obl < 0`
   (raising `M_W` via `sirlin_monotone_in_dr`). -/
theorem peskin_takeuchi_oblique_dr_shift {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K]
    (sW2 cW2 α S T U drObl : K)
    (hs : 0 < sW2) (hc : 0 < cW2) (hα : 0 < α)
    (hobl : 4 * sW2 ^ 2 * drObl = α * (2 * sW2 * S - 4 * sW2 * cW2 * T - (cW2 - sW2) * U)) :
    (S = 0 → T = 0 → U = 0 → drObl = 0) ∧
    (S = 0 → U = 0 → 0 < T → drObl < 0) := by
  have h4s2 : 0 < 4 * sW2 ^ 2 := by positivity
  refine ⟨?_, ?_⟩
  · intro hS hT hU
    have hz : 4 * sW2 ^ 2 * drObl = 0 := by
      rw [hobl, hS, hT, hU]; ring
    rcases mul_eq_zero.mp hz with h | h
    · exact absurd h h4s2.ne'
    · exact h
  · intro hS hU hT
    have hneg : 4 * sW2 ^ 2 * drObl < 0 := by
      rw [hobl, hS, hU]
      have hpos : 0 < 4 * α * sW2 * cW2 * T :=
        mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hα) hs) hc) hT
      linarith
    rcases le_or_gt 0 drObl with hge | hlt
    · have hnn : 0 ≤ 4 * sW2 ^ 2 * drObl := mul_nonneg h4s2.le hge
      linarith
    · exact hlt

end CustodialOblique

/-! ## Section 3: `Z`-Boson Partial & Total Widths, Channel Positivity, `R_ℓ`, & `N_ν = 3` Lock -/

section ZWidthRing

variable {R : Type*} [CommRing R]

/-- Cleared neutrino Born weight `2 W_ν = 1` (each massless left-handed neutrino). -/
def zWeightNu2 : R := 1

/-- Cleared charged-lepton Born weight `2 W_ℓ(s) = 1 - 4 s + 8 s²` (`g_V = -1/2 + 2s, g_A = -1/2`). -/
def zWeightLep2 (s : R) : R := 1 - 4 * s + 8 * s ^ 2

/-- Cleared single up-type quark Born weight `6 W_u(s) = 9 - 24 s + 32 s²` (`N_c = 3, Q = +2/3`). -/
def zWeightUp6 (s : R) : R := 9 - 24 * s + 32 * s ^ 2

/-- Cleared single down-type quark Born weight `6 W_d(s) = 9 - 12 s + 8 s²` (`N_c = 3, Q = -1/3`). -/
def zWeightDown6 (s : R) : R := 9 - 12 * s + 8 * s ^ 2

/-- Cleared 5-flavor hadronic Born weight `6 W_had(s) = 2 (6 W_u) + 3 (6 W_d) = 45 - 84 s + 88 s²`. -/
def zWeightHad6 (s : R) : R := 2 * zWeightUp6 s + 3 * zWeightDown6 s

/-- Cleared total Born `Z` width weight `6 W_tot(N_ν, s) = 3 N_ν (2 W_ν) + 9 (2 W_ℓ) + 6 W_had`. -/
def zWeightTot6 (Nnu s : R) : R := 3 * Nnu * zWeightNu2 + 9 * zWeightLep2 s + zWeightHad6 s

/-- **Exact cleared Born `Z → f f̄` channel identities (`[CommRing R]`):**
Verifies exact coupling squares `(g_V^f)² + (g_A^f)²` cleared of all denominators and the
5-flavor hadronic and 3-generation total weight polynomials. -/
theorem z_channel_born_weights_identities (Nnu s : R) :
    4 * (zWeightLep2 s) = (-1 + 4 * s) ^ 2 + (-1 : R) ^ 2 + 2 * (1 - 4 * s + 8 * s ^ 2) ∧
    2 * zWeightLep2 s = (-1 + 4 * s) ^ 2 + (-1 : R) ^ 2 ∧
    6 * zWeightUp6 s = 3 * ((3 - 8 * s) ^ 2 + (3 : R) ^ 2) ∧
    6 * zWeightDown6 s = 3 * ((-3 + 4 * s) ^ 2 + (-3 : R) ^ 2) ∧
    zWeightHad6 s = 45 - 84 * s + 88 * s ^ 2 ∧
    zWeightTot6 Nnu s = 54 + 3 * Nnu - 120 * s + 160 * s ^ 2 ∧
    zWeightTot6 3 s = 63 - 120 * s + 160 * s ^ 2 := by
  unfold zWeightTot6 zWeightHad6 zWeightUp6 zWeightDown6 zWeightLep2 zWeightNu2
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- **Exact `s = 1/4` (`4 s = 1`) tree-level width ratios:**
At `4 s = 1`, `2 W_ℓ = 1/2`, `Γ_inv / Γ_ℓℓ = 2 N_ν` (`= 6` for `N_ν = 3`), and
`3 W_had = 59 W_ℓ` (`W_had / W_ℓ = 59/3 ≈ 19.67`). -/
theorem z_quarter_angle_exact_ratios (Nnu s : R) (hs : 4 * s = 1) :
    2 * zWeightLep2 s = 1 ∧
    (3 * Nnu * zWeightNu2) = (2 * Nnu) * (3 * zWeightLep2 s) ∧
    zWeightHad6 s = 59 * zWeightLep2 s := by
  unfold zWeightHad6 zWeightUp6 zWeightDown6 zWeightLep2 zWeightNu2
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (4 * s - 1) * hs
  · linear_combination -3 * Nnu * (4 * s - 1) * hs
  · linear_combination (14 - 96 * s) * hs

end ZWidthRing

section ZWidthOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Unconditional strict positivity of all `Z → f f̄` Born channel weights for EVERY `s : K`:**
Every channel polynomial has strictly negative discriminant (`b² - 4 a c < 0`), proved by exact
sum-of-squares completion over any ordered commutative ring. -/
theorem z_channel_weights_strictly_positive (s : K) :
    0 < zWeightLep2 s ∧
    0 < zWeightUp6 s ∧
    0 < zWeightDown6 s ∧
    0 < zWeightHad6 s ∧
    0 < zWeightTot6 3 s := by
  have hlep : 0 < zWeightLep2 s := by
    have e : 2 * zWeightLep2 s = (4 * s - 1) ^ 2 + 1 := by unfold zWeightLep2; ring
    have hpos : 0 < 2 * zWeightLep2 s := by rw [e]; positivity
    linarith
  have hup : 0 < zWeightUp6 s := by
    have e : 8 * zWeightUp6 s = (16 * s - 6) ^ 2 + 36 := by unfold zWeightUp6; ring
    have hpos : 0 < 8 * zWeightUp6 s := by rw [e]; positivity
    linarith
  have hdn : 0 < zWeightDown6 s := by
    have e : 2 * zWeightDown6 s = (4 * s - 3) ^ 2 + 9 := by unfold zWeightDown6; ring
    have hpos : 0 < 2 * zWeightDown6 s := by rw [e]; positivity
    linarith
  have hhad : 0 < zWeightHad6 s := by
    have e : 22 * zWeightHad6 s = (44 * s - 21) ^ 2 + 549 := by
      unfold zWeightHad6 zWeightUp6 zWeightDown6; ring
    have hpos : 0 < 22 * zWeightHad6 s := by rw [e]; positivity
    linarith
  have htot : 0 < zWeightTot6 3 s := by
    have e : 10 * zWeightTot6 3 s = (40 * s - 15) ^ 2 + 405 := by
      unfold zWeightTot6 zWeightHad6 zWeightUp6 zWeightDown6 zWeightLep2 zWeightNu2; ring
    have hpos : 0 < 10 * zWeightTot6 3 s := by rw [e]; positivity
    linarith
  exact ⟨hlep, hup, hdn, hhad, htot⟩

/-- **Exact `N_ν = 3` generation count lock (`LEP / PDG` invisible-width uniqueness):**
For any strictly positive single-neutrino width `Γ_ν > 0` and visible width `Γ_vis`:
1. `Γ_inv = N_ν * Γ_ν` uniquely determines `N_ν`.
2. Total width `Γ_Z(N_ν) = Γ_vis + N_ν * Γ_ν` matches the 3-generation width `Γ_Z(3)` iff `N_ν = 3`.
3. Adding a fourth light active neutrino strictly raises `Γ_Z` by `Γ_ν > 0`. -/
theorem z_nnu_generation_lock_unique (Gnu Gvis Nnu Nnu' : K) (hGnu : 0 < Gnu) :
    (Nnu * Gnu = Nnu' * Gnu → Nnu = Nnu') ∧
    (Gvis + Nnu * Gnu = Gvis + 3 * Gnu ↔ Nnu = 3) ∧
    Gvis + 3 * Gnu < Gvis + 4 * Gnu := by
  refine ⟨?_, ?_, ?_⟩
  · intro heq
    have hprod : (Nnu - Nnu') * Gnu = 0 := by linear_combination heq
    rcases mul_eq_zero.mp hprod with h | h
    · exact sub_eq_zero.mp h
    · exact absurd h hGnu.ne'
  · constructor
    · intro heq
      have hprod : (Nnu - 3) * Gnu = 0 := by linear_combination heq
      rcases mul_eq_zero.mp hprod with h | h
      · exact sub_eq_zero.mp h
      · exact absurd h hGnu.ne'
    · intro h3; rw [h3]
  · linarith

/-- **QCD final-state radiation (`R_QCD > 1`) strictly increases `R_ℓ = Γ_had / Γ_ℓℓ` above Born:**
Cleared of denominators (`3 * zWeightLep2 s`), if `3 * zWeightLep2 s * Rl_born = zWeightHad6 s`
and `3 * zWeightLep2 s * Rl_qcd = zWeightHad6 s * RQCD` with `1 < RQCD`, then `Rl_born < Rl_qcd`. -/
theorem z_Rl_qcd_monotonicity (s RQCD RlBorn RlQcd : K) (hQCD : 1 < RQCD)
    (hB : 3 * zWeightLep2 s * RlBorn = zWeightHad6 s)
    (hQ : 3 * zWeightLep2 s * RlQcd = zWeightHad6 s * RQCD) :
    RlBorn < RlQcd := by
  have ⟨hlep, _, _, hhad, _⟩ := z_channel_weights_strictly_positive s
  have h3l : 0 < 3 * zWeightLep2 s := by linarith
  have hdiff : (3 * zWeightLep2 s) * (RlQcd - RlBorn) = zWeightHad6 s * (RQCD - 1) := by
    linear_combination hQ - hB
  have hpos : 0 < (3 * zWeightLep2 s) * (RlQcd - RlBorn) := by
    rw [hdiff]; exact mul_pos hhad (sub_pos.mpr hQCD)
  rcases le_or_gt RlQcd RlBorn with hle | hgt
  · have hnp : (3 * zWeightLep2 s) * (RlQcd - RlBorn) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos h3l.le (sub_nonpos.mpr hle)
    linarith
  · exact hgt

/-- **Bernabéu–Pich–Santamaría (1988) `Z → b b̄` heavy-top vertex suppression:**
With cleared vertex factor `3 * ρ_b = ρ * (3 - 4 * drho1)`, any positive top shift `drho1 > 0`
(with `ρ > 0`) strictly suppresses `ρ_b < ρ`. -/
theorem z_bb_top_vertex_reduces_rho_b (ρ ρb drho1 : K) (hρ : 0 < ρ) (hdt : 0 < drho1)
    (hbb : 3 * ρb = ρ * (3 - 4 * drho1)) :
    ρb < ρ := by
  have hpos : 0 < 4 * ρ * drho1 := mul_pos (mul_pos (by norm_num) hρ) hdt
  linarith

/-- **Total radiative `Z` width positivity and strict monotonicity in `ρ`:**
For `pref > 0`, `ρ > 0`, `R_QCD ≥ 1`, `R_QED ≥ 1`, and `N_ν = 3`, the cleared radiative `Z`
width `6 * GZ = pref * ρ * (9 + 9 * zWeightLep2 s * RQED + zWeightHad6 s * RQCD)` is strictly
positive and strictly increasing in `ρ`. -/
theorem z_total_width_positive_and_monotone_in_rho (pref ρ1 ρ2 s RQCD RQED GZ1 GZ2 : K)
    (hpref : 0 < pref) (hρ1 : 0 < ρ1) (hρlt : ρ1 < ρ2)
    (hQCD : 1 ≤ RQCD) (hQED : 1 ≤ RQED)
    (hG1 : 6 * GZ1 = pref * ρ1 * (9 + 9 * zWeightLep2 s * RQED + zWeightHad6 s * RQCD))
    (hG2 : 6 * GZ2 = pref * ρ2 * (9 + 9 * zWeightLep2 s * RQED + zWeightHad6 s * RQCD)) :
    0 < GZ1 ∧ GZ1 < GZ2 := by
  have ⟨hlep, _, _, hhad, _⟩ := z_channel_weights_strictly_positive s
  have hbracket : 0 < 9 + 9 * zWeightLep2 s * RQED + zWeightHad6 s * RQCD := by
    have h1 : 0 < 9 * zWeightLep2 s * RQED :=
      mul_pos (mul_pos (by norm_num) hlep) (by linarith)
    have h2 : 0 < zWeightHad6 s * RQCD := mul_pos hhad (by linarith)
    linarith
  have h6G1 : 0 < 6 * GZ1 := by
    rw [hG1]; exact mul_pos (mul_pos hpref hρ1) hbracket
  have h6diff : 6 * (GZ2 - GZ1) = pref * (ρ2 - ρ1) * (9 + 9 * zWeightLep2 s * RQED + zWeightHad6 s * RQCD) := by
    linear_combination hG2 - hG1
  have h6pos : 0 < 6 * (GZ2 - GZ1) := by
    rw [h6diff]; exact mul_pos (mul_pos hpref (sub_pos.mpr hρlt)) hbracket
  exact ⟨by linarith, by linarith⟩

/-- **Custodial Higgs total width channel-sum positivity:**
The sum of the six SM Higgs decay channels (`b b̄`, `W W*`, `g g`, `τ⁺τ⁻`, `c c̄`, `Z Z*`) is
strictly positive and strictly exceeds its dominant `b b̄` partial width whenever all six partial
widths are positive. -/
theorem higgs_width_channel_sum_positive (Gbb GWW Ggg Gtt Gcc GZZ : K)
    (hbb : 0 < Gbb) (hWW : 0 < GWW) (hgg : 0 < Ggg)
    (htt : 0 < Gtt) (hcc : 0 < Gcc) (hZZ : 0 < GZZ) :
    0 < Gbb + GWW + Ggg + Gtt + Gcc + GZZ ∧
    Gbb < Gbb + GWW + Ggg + Gtt + Gcc + GZZ := by
  exact ⟨by linarith, by linarith⟩

/-! ## Section 4: Bundled Conditional Zero-Fit EWPO Bridge (`§3b-cond`, NO global instance) -/

/-- **Conditional Zero-Fit EWPO Bridge Carrier (`§3b-cond`, NO global instance):**
Bundles the cleared Sirlin `M_W` fixed point, custodial tree protection, and 3-generation
radiative `Z`-width relations over an ordered commutative ring `K`. -/
class ElectroweakPrecisionZeroFitBridge
    (MW2 MZ2 A0sq dr s pref ρ RQCD RQED GZ Gnu Gvis : K) : Prop where
  MZ2_pos : 0 < MZ2
  A0sq_pos : 0 < A0sq
  dr_pos : 0 < dr
  dr_lt_one : dr < 1
  upper_branch : MZ2 < 2 * MW2
  sirlin_eq : MW2 * (MZ2 - MW2) * (1 - dr) = A0sq * MZ2
  pref_pos : 0 < pref
  rho_pos : 0 < ρ
  RQCD_ge_one : 1 ≤ RQCD
  RQED_ge_one : 1 ≤ RQED
  Gnu_pos : 0 < Gnu
  z_width_eq : 6 * GZ = pref * ρ * (9 + 9 * zWeightLep2 s * RQED + zWeightHad6 s * RQCD)
  z_inv_split : GZ = Gvis + 3 * Gnu

/-- **Unified Wave-4 EWPO Consequences (`ElectroweakPrecisionZeroFitBridge`):**
Every model satisfying `ElectroweakPrecisionZeroFitBridge` has:
1. A unique upper-branch `M_W²` solution to the Sirlin relation,
2. Strictly positive `Z` Born channel weights and total radiative width `Γ_Z > 0`,
3. Exact `N_ν = 3` generation count lock (`Gvis + N_ν * G_ν = Γ_Z ↔ N_ν = 3`). -/
theorem ewpo_zero_fit_bridge_consequences
    (MW2 MZ2 A0sq dr s pref ρ RQCD RQED GZ Gnu Gvis : K)
    [h : ElectroweakPrecisionZeroFitBridge MW2 MZ2 A0sq dr s pref ρ RQCD RQED GZ Gnu Gvis] :
    (∀ MW2' : K, MZ2 < 2 * MW2' → MW2' * (MZ2 - MW2') * (1 - dr) = A0sq * MZ2 → MW2' = MW2) ∧
    0 < zWeightTot6 3 s ∧
    0 < GZ ∧
    (∀ Nnu : K, Gvis + Nnu * Gnu = GZ ↔ Nnu = 3) := by
  have huniq : ∀ MW2' : K, MZ2 < 2 * MW2' →
      MW2' * (MZ2 - MW2') * (1 - dr) = A0sq * MZ2 → MW2' = MW2 :=
    fun MW2' hub' h' =>
      sirlin_upper_branch_unique MW2' MW2 MZ2 A0sq dr h.dr_lt_one hub' h.upper_branch h' h.sirlin_eq
  have ⟨hlep, _, _, hhad, htot⟩ := z_channel_weights_strictly_positive s
  have hGZ : 0 < GZ := by
    have h1 : 0 < 9 * zWeightLep2 s * RQED :=
      mul_pos (mul_pos (by norm_num) hlep) (by linarith [h.RQED_ge_one])
    have h2 : 0 < zWeightHad6 s * RQCD := mul_pos hhad (by linarith [h.RQCD_ge_one])
    have h6 : 0 < 6 * GZ := by
      rw [h.z_width_eq]
      exact mul_pos (mul_pos h.pref_pos h.rho_pos) (by linarith)
    linarith
  have hlock : ∀ Nnu : K, Gvis + Nnu * Gnu = GZ ↔ Nnu = 3 := by
    intro Nnu
    rw [h.z_inv_split]
    exact (z_nnu_generation_lock_unique Gnu Gvis Nnu 3 h.Gnu_pos).2.1
  exact ⟨huniq, htot, hGZ, hlock⟩

end ZWidthOrdered

end QOU.StandardModel.ElectroweakPrecisionMWAndZWidthBridge
