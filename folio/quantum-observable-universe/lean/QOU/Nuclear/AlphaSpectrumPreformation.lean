/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Spectrum-Weighted BCS $\alpha$-Preformation, Magic-Shell Suppression, `AlphaNormOperator` Concentration Ceiling & `N43` RMF Spin-Orbit Scaling (Gap #4)

Pure `[CommRing R]` / `[IsStrictOrderedRing R]` formalization (zero `ℝ`, zero `ℂ`, zero `Field`,
zero `Matrix`, zero `sorry`, zero custom axioms) proving the algebraic laws behind retiring the
hardcoded `1/20` preformation factor and `(27/26, 33/26)` chamber constants via QOU's own
30-subshell `(1, C_K, D_Thomas)` / `N43` RMF spectrum:

1. **Exact `ω`-Independent `9 : 11` Actinide Doublet Splittings (§1):**
   - `twiceNilsson_proton_doublet_gap`: `twiceNilsson ω C D 5 5 false - twiceNilsson ω C D 5 3 true = 18 * (C - 2 * D)` (`ω` cancels identically; physical gap `ΔE_p = 9 (C - 2D) ħω₀`).
   - `twiceNilsson_neutron_doublet_gap`: `twiceNilsson ω C D 6 6 false - twiceNilsson ω C D 6 4 true = 22 * (C - 2 * D)` (`ω` cancels identically; physical gap `ΔE_n = 11 (C - 2D) ħω₀`).
   - `actinide_doublet_nine_eleven_ratio`: `11 * ΔE_p = 9 * ΔE_n` for all `(ω, C, D)`.
   - `actinide_doublet_gaps_pos`: both doublet gaps are strictly positive whenever `2 * D < C`.

2. **BCS Kramers Pair-Condensation Bounds & Magic-Shell Suppression (§2):**
   - `bcs_lorentzian_pos`, `bcs_lorentzian_le_one`, `bcs_lorentzian_eq_one_iff`: for any cleared
     BCS pair weight `4 * (δ² + Δ²) * P = Δ²` with `Δ ≠ 0`, `0 < 4 * P ≤ 1`, attaining `1` iff
     `δ = 0` (mid-shell Fermi resonance).
   - `bcs_shell_suppression_monotone`: larger distance from the Fermi level (`δ₁² < δ₂²`) strictly
     suppresses `4 * P₂ < 4 * P₁` (proving magic closures like `N = 126` in `²¹⁰Po` suppress
     `S_α^{BCS}` automatically with zero `1/20` special case).
   - `bcs_closed_core_suppression_bound`: when `k * Δ² ≤ δ²`, `(k + 1) * (4 * P) ≤ 1`.
   - `bcs_product_admissible`: `0 < s_p ≤ 1` and `0 < s_n ≤ 1` imply `0 < s_p * s_n ≤ 1`.

3. **`AlphaNormOperator` Single-Orbit Concentration Ceiling & Coherent Spread Bound (§3):**
   - `uv_sq_le_quarter`, `uv_sq_eq_quarter_iff`: for `u² + v² = 1`, `1 - 4 (u v)² = (u² - v²)² ≥ 0`,
     so `4 (u v)² ≤ 1` with equality iff `u² = v²`.
   - `alpha_norm_single_orbit_ceiling`: if a single subshell dominates the BCS pair (`u² + v² = 1`)
     with squared bracket weight `W = Ω * s * B ≥ 0`, its amplitude satisfies `4 * (W * (u * v)²) ≤ W`,
     explaining algebraically why weak-gap (`Δ ≪ ΔE_shell`) single-orbit concentration lands ~`32×`
     below the uncorrelated shell ceiling `23/143`.
   - `alpha_norm_coherent_spread_cauchy_schwarz`: over any finite subshell set `S`,
     `(∑_{j ∈ S} a_j * w_j)² ≤ (∑_{j ∈ S} a_j²) * (∑_{j ∈ S} w_j²)`.

4. **`N43` RMF Relativistic Dirac Spin-Orbit Scaling (§4):**
   - `rmf_spin_orbit_enhances_as_mstar_drops`: given `16 * M_N * M_star * r0² * hw * C_rmf = W_SO * hc²`
     and `16 * M_N² * r0² * hw * C_bare = W_SO * hc²` with `0 < M_star < M_N` and positive scales,
     the effective-mass reduction `M* / M_N < 1` strictly enhances spin-orbit strength
     `C_bare < C_rmf`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.AlphaSpectrumPreformation

section NilssonDoublets

variable {R : Type*} [CommRing R]

/-- Twice the dimensionless Nilsson spherical subshell centroid
`2 e(N_osc, ℓ, aligned) = 2 N_osc ω - (2ℓ(ℓ+1) - N_osc(N_osc+3)) D ± s(ℓ) C`. -/
def twiceNilsson (ω C D : R) (nOsc ell : ℕ) (aligned : Bool) : R :=
  let cent : R := ((2 * ell * (ell + 1) : ℕ) - (nOsc * (nOsc + 3) : ℕ)) * D
  let so : R :=
    if ell = 0 then 0
    else if aligned then -((2 * ell : ℕ) : R) * C
    else ((2 * (ell + 1) : ℕ) : R) * C
  ((2 * nOsc : ℕ) : R) * ω - cent + so

/-- **Exact `ω`-independent proton `N_osc = 5` doublet gap (`1h_{9/2} - 2f_{7/2}`):**
`twiceNilsson ω C D 5 5 false - twiceNilsson ω C D 5 3 true = 18 * (C - 2 * D)`. -/
theorem twiceNilsson_proton_doublet_gap (ω C D : R) :
    twiceNilsson ω C D 5 5 false - twiceNilsson ω C D 5 3 true = 18 * (C - 2 * D) := by
  unfold twiceNilsson
  norm_num
  ring

/-- **Exact `ω`-independent neutron `N_osc = 6` doublet gap (`1i_{11/2} - 2g_{9/2}`):**
`twiceNilsson ω C D 6 6 false - twiceNilsson ω C D 6 4 true = 22 * (C - 2 * D)`. -/
theorem twiceNilsson_neutron_doublet_gap (ω C D : R) :
    twiceNilsson ω C D 6 6 false - twiceNilsson ω C D 6 4 true = 22 * (C - 2 * D) := by
  unfold twiceNilsson
  norm_num
  ring

/-- **Universal `9 : 11` actinide doublet ratio:**
`11 * Δ(2e_p) = 9 * Δ(2e_n)` identically for all `(ω, C, D)`. -/
theorem actinide_doublet_nine_eleven_ratio (ω C D : R) :
    11 * (twiceNilsson ω C D 5 5 false - twiceNilsson ω C D 5 3 true) =
      9 * (twiceNilsson ω C D 6 6 false - twiceNilsson ω C D 6 4 true) := by
  rw [twiceNilsson_proton_doublet_gap, twiceNilsson_neutron_doublet_gap]
  ring

end NilssonDoublets

section OrderedBCSAndAlphaNorm

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Both actinide doublet splittings are strictly positive whenever `2 * D < C`. -/
theorem actinide_doublet_gaps_pos {ω C D : R} (hCD : 2 * D < C) :
    0 < twiceNilsson ω C D 5 5 false - twiceNilsson ω C D 5 3 true ∧
      0 < twiceNilsson ω C D 6 6 false - twiceNilsson ω C D 6 4 true := by
  rw [twiceNilsson_proton_doublet_gap, twiceNilsson_neutron_doublet_gap]
  constructor <;> linarith

/-- **BCS Kramers pair-condensation positivity:** `0 < 4 * P` whenever `Δ ≠ 0` and
`4 * (δ² + Δ²) * P = Δ²`. -/
theorem bcs_lorentzian_pos {δ Δ P : R} (hΔ : Δ ≠ 0) (hP : 4 * (δ ^ 2 + Δ ^ 2) * P = Δ ^ 2) :
    0 < 4 * P := by
  have hΔ2 : 0 < Δ ^ 2 := sq_pos_of_ne_zero hΔ
  have hden : 0 < δ ^ 2 + Δ ^ 2 := by nlinarith [sq_nonneg δ]
  have hmul : 0 < (δ ^ 2 + Δ ^ 2) * (4 * P) := by
    calc 0 < Δ ^ 2 := hΔ2
      _ = (δ ^ 2 + Δ ^ 2) * (4 * P) := by linear_combination -hP
  by_contra hle
  push_neg at hle
  have := mul_nonpos_of_nonneg_of_nonpos hden.le hle
  linarith

/-- **BCS Kramers pair-condensation upper bound (`4 * P ≤ 1`):**
for `4 * (δ² + Δ²) * P = Δ²` with `Δ ≠ 0`, `4 * P ≤ 1`. -/
theorem bcs_lorentzian_le_one {δ Δ P : R} (hΔ : Δ ≠ 0) (hP : 4 * (δ ^ 2 + Δ ^ 2) * P = Δ ^ 2) :
    4 * P ≤ 1 := by
  have hΔ2 : 0 < Δ ^ 2 := sq_pos_of_ne_zero hΔ
  have hden : 0 < δ ^ 2 + Δ ^ 2 := by nlinarith [sq_nonneg δ]
  have hdiff : 0 ≤ (δ ^ 2 + Δ ^ 2) * (1 - 4 * P) := by
    have : (δ ^ 2 + Δ ^ 2) * (1 - 4 * P) = δ ^ 2 := by linear_combination -hP
    rw [this]
    exact sq_nonneg δ
  by_contra hgt
  push_neg at hgt
  have : (δ ^ 2 + Δ ^ 2) * (1 - 4 * P) < 0 := mul_neg_of_pos_of_neg hden (by linarith)
  linarith

/-- **Exact mid-shell Fermi resonance characterization:** `4 * P = 1 ↔ δ = 0`. -/
theorem bcs_lorentzian_eq_one_iff {δ Δ P : R} (hΔ : Δ ≠ 0)
    (hP : 4 * (δ ^ 2 + Δ ^ 2) * P = Δ ^ 2) :
    4 * P = 1 ↔ δ = 0 := by
  have hΔ2 : 0 < Δ ^ 2 := sq_pos_of_ne_zero hΔ
  constructor
  · intro h1
    have hδ2 : δ ^ 2 = 0 := by
      have : (δ ^ 2 + Δ ^ 2) * (4 * P) = Δ ^ 2 := by linear_combination hP
      rw [h1, mul_one] at this
      linarith
    exact sq_eq_zero_iff.mp hδ2
  · intro h0
    subst h0
    have : Δ ^ 2 * (4 * P - 1) = 0 := by linear_combination hP
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hΔ2.ne'
    · linarith

/-- **Strict magic-shell suppression monotonicity:**
if `δ₁² < δ₂²` at common pairing gap `Δ ≠ 0`, then `4 * P₂ < 4 * P₁`.
This proves that crossing a magic shell gap (such as `N = 126` in `²¹⁰Po`) strictly suppresses
`S_α^{BCS}` with zero hardcoded `1/20` special case. -/
theorem bcs_shell_suppression_monotone {δ₁ δ₂ Δ P₁ P₂ : R} (hΔ : Δ ≠ 0)
    (hP₁ : 4 * (δ₁ ^ 2 + Δ ^ 2) * P₁ = Δ ^ 2)
    (hP₂ : 4 * (δ₂ ^ 2 + Δ ^ 2) * P₂ = Δ ^ 2)
    (hδ : δ₁ ^ 2 < δ₂ ^ 2) :
    4 * P₂ < 4 * P₁ := by
  have hΔ2 : 0 < Δ ^ 2 := sq_pos_of_ne_zero hΔ
  have hd1 : 0 < δ₁ ^ 2 + Δ ^ 2 := by nlinarith [sq_nonneg δ₁]
  have hd2 : 0 < δ₂ ^ 2 + Δ ^ 2 := by nlinarith [sq_nonneg δ₂]
  have hprod : (δ₁ ^ 2 + Δ ^ 2) * (δ₂ ^ 2 + Δ ^ 2) * (4 * P₁ - 4 * P₂) =
      Δ ^ 2 * (δ₂ ^ 2 - δ₁ ^ 2) := by
    linear_combination (δ₂ ^ 2 + Δ ^ 2) * hP₁ - (δ₁ ^ 2 + Δ ^ 2) * hP₂
  have hrhs : 0 < Δ ^ 2 * (δ₂ ^ 2 - δ₁ ^ 2) := mul_pos hΔ2 (by linarith)
  have hden : 0 < (δ₁ ^ 2 + Δ ^ 2) * (δ₂ ^ 2 + Δ ^ 2) := mul_pos hd1 hd2
  by_contra hle
  push_neg at hle
  have := mul_nonpos_of_nonneg_of_nonpos hden.le (sub_nonpos.mpr hle)
  linarith

/-- **Quantitative closed-shell suppression ceiling:**
if `k * Δ² ≤ δ²` and `4 * (δ² + Δ²) * P = Δ²` with `Δ ≠ 0`, then `(k + 1) * (4 * P) ≤ 1`. -/
theorem bcs_closed_core_suppression_bound {k δ Δ P : R} (hΔ : Δ ≠ 0)
    (hP : 4 * (δ ^ 2 + Δ ^ 2) * P = Δ ^ 2) (hgap : k * Δ ^ 2 ≤ δ ^ 2) :
    (k + 1) * (4 * P) ≤ 1 := by
  have hΔ2 : 0 < Δ ^ 2 := sq_pos_of_ne_zero hΔ
  have hpos : 0 < 4 * P := bcs_lorentzian_pos hΔ hP
  have h1 : (k + 1) * Δ ^ 2 * (4 * P) ≤ (δ ^ 2 + Δ ^ 2) * (4 * P) := by
    exact mul_le_mul_of_nonneg_right (by linarith) hpos.le
  have h2 : (δ ^ 2 + Δ ^ 2) * (4 * P) = Δ ^ 2 := by linear_combination hP
  rw [h2] at h1
  have h3 : Δ ^ 2 * ((k + 1) * (4 * P) - 1) ≤ 0 := by linarith
  by_contra hgt
  push_neg at hgt
  have := mul_pos hΔ2 (by linarith : 0 < (k + 1) * (4 * P) - 1)
  linarith

/-- **Admissibility of the proton–neutron BCS preformation product:**
`0 < s_p ≤ 1` and `0 < s_n ≤ 1` imply `0 < s_p * s_n ≤ 1`. -/
theorem bcs_product_admissible {sp sn : R} (hp0 : 0 < sp) (hp1 : sp ≤ 1)
    (hn0 : 0 < sn) (hn1 : sn ≤ 1) :
    0 < sp * sn ∧ sp * sn ≤ 1 := by
  refine ⟨mul_pos hp0 hn0, ?_⟩
  calc sp * sn ≤ 1 * sn := mul_le_mul_of_nonneg_right hp1 hn0.le
    _ = sn := one_mul sn
    _ ≤ 1 := hn1

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Single-orbit `u v` ceiling identity:** `1 - 4 (u v)² = (u² - v²)²` when `u² + v² = 1`. -/
theorem uv_sq_identity {u v : R} (huv : u ^ 2 + v ^ 2 = 1) :
    1 - 4 * (u * v) ^ 2 = (u ^ 2 - v ^ 2) ^ 2 := by
  linear_combination -(u ^ 2 + v ^ 2 + 1) * huv

/-- **Single-orbit `u v` ceiling (`4 (u v)² ≤ 1`):** for `u² + v² = 1`, `4 * (u * v)² ≤ 1`. -/
theorem uv_sq_le_quarter {u v : R} (huv : u ^ 2 + v ^ 2 = 1) :
    4 * (u * v) ^ 2 ≤ 1 := by
  have h := uv_sq_identity huv
  have hsq : 0 ≤ (u ^ 2 - v ^ 2) ^ 2 := sq_nonneg _
  linarith

/-- **Single-orbit equality holds iff half-filled (`u² = v²`):**
for `u² + v² = 1`, `4 * (u * v)² = 1 ↔ u² = v²`. -/
theorem uv_sq_eq_quarter_iff {u v : R} (huv : u ^ 2 + v ^ 2 = 1) :
    4 * (u * v) ^ 2 = 1 ↔ u ^ 2 = v ^ 2 := by
  have h := uv_sq_identity huv
  constructor
  · intro h1
    have h0 : (u ^ 2 - v ^ 2) ^ 2 = 0 := by linarith
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp h0)
  · intro heq
    rw [heq, sub_self, zero_pow two_ne_zero] at h
    linarith

/-- **`AlphaNormOperator` single-orbit concentration ceiling:**
when BCS concentrates a pair onto a single subshell of weight `W = Ω * s * B ≥ 0` (`u² + v² = 1`),
`4 * (W * (u * v)²) ≤ W`. -/
theorem alpha_norm_single_orbit_ceiling {W u v : R} (hW : 0 ≤ W) (huv : u ^ 2 + v ^ 2 = 1) :
    4 * (W * (u * v) ^ 2) ≤ W := by
  have h := uv_sq_le_quarter huv
  calc 4 * (W * (u * v) ^ 2) = W * (4 * (u * v) ^ 2) := by ring
    _ ≤ W * 1 := mul_le_mul_of_nonneg_left h hW
    _ = W := mul_one W

/-- **`AlphaNormOperator` multi-orbit coherent-spread Cauchy–Schwarz bound:**
over any finite subshell set `S`, `(∑_{j ∈ S} a_j * w_j)² ≤ (∑_{j ∈ S} a_j²) * (∑_{j ∈ S} w_j²)`. -/
theorem alpha_norm_coherent_spread_cauchy_schwarz {ι : Type*} (S : Finset ι) (a w : ι → R) :
    (∑ j ∈ S, a j * w j) ^ 2 ≤ (∑ j ∈ S, a j ^ 2) * (∑ j ∈ S, w j ^ 2) :=
  Finset.sum_mul_sq_le_sq_mul_sq S a w

/-- **`N43` RMF relativistic spin-orbit enhancement:**
for `16 * M_N * M_star * r0² * hw * C_rmf = W_SO * hc²` and
`16 * M_N² * r0² * hw * C_bare = W_SO * hc²`, effective-mass reduction `0 < M_star < M_N`
strictly enhances the spin-orbit coupling: `C_bare < C_rmf`. -/
theorem rmf_spin_orbit_enhances_as_mstar_drops
    {M_N M_star r0 hw W_SO hc C_rmf C_bare : R}
    (hMN : 0 < M_N) (hMs : 0 < M_star) (hdrop : M_star < M_N)
    (hr0 : r0 ≠ 0) (hhw : 0 < hw) (hW : 0 < W_SO) (hhc : hc ≠ 0)
    (hrmf : 16 * M_N * M_star * r0 ^ 2 * hw * C_rmf = W_SO * hc ^ 2)
    (hbare : 16 * M_N ^ 2 * r0 ^ 2 * hw * C_bare = W_SO * hc ^ 2) :
    C_bare < C_rmf := by
  have hrhs : 0 < W_SO * hc ^ 2 := mul_pos hW (sq_pos_of_ne_zero hhc)
  have hfac : 0 < 16 * M_N * r0 ^ 2 * hw :=
    mul_pos (mul_pos (mul_pos (by norm_num) hMN) (sq_pos_of_ne_zero hr0)) hhw
  have heq : M_star * C_rmf = M_N * C_bare := by
    have hdiff : (16 * M_N * r0 ^ 2 * hw) * (M_star * C_rmf - M_N * C_bare) = 0 := by
      linear_combination hrmf - hbare
    rcases mul_eq_zero.mp hdiff with h | h
    · exact absurd h hfac.ne'
    · linarith
  have hCb_pos : 0 < C_bare := by
    have hden : 0 < 16 * M_N ^ 2 * r0 ^ 2 * hw :=
      mul_pos (mul_pos (mul_pos (by norm_num) (sq_pos_of_ne_zero hMN.ne')) (sq_pos_of_ne_zero hr0)) hhw
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos hden.le hle
    linarith
  have hlt : M_star * C_bare < M_star * C_rmf := by
    calc M_star * C_bare < M_N * C_bare := mul_lt_mul_of_pos_right hdrop hCb_pos
      _ = M_star * C_rmf := heq.symm
  exact lt_of_mul_lt_mul_left hlt hMs.le

end OrderedBCSAndAlphaNorm

end QOU.Nuclear.AlphaSpectrumPreformation
