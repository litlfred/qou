/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Top-Down Proton Mass (`T3`–`T6`): Spectral-Action Wilson Coupling, Branch 2 Y-Junction, & `q₀`-Filtration (`[CommRing R]`)

Pure ring-first (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`)
algebraic bridge connecting Stage 4 (`f₄ tr(D⁴)` Y-junction Wilson plaquette) to Regimes A & B —
zero `ℝ`, zero `ℂ`, zero `Field`, zero `Matrix`, zero `Classical`:

1. **Exact Wilson–spectral-action bare coupling bridge (`wilson_beta3_eq_24_f4k4`):**
   From `β₃ · g₃² = 6` (`N_c = 3` Wilson normalization) and `4 · (|f₄| κ⁴) · g₃² = 1` (Stage 4
   non-abelian square holonomy `ΔS⁽⁴⁾`), proves `(β₃ - 24 |f₄| κ⁴) · g₃² = 0` unconditionally
   over every `[CommRing R]`, and `β₃ = 24 |f₄| κ⁴` whenever `g₃²` is regular.
2. **Split Levi Branch 2 strictly raises proton Y-junction confinement (`branch2_y_junction_exceeds_branch1`):**
   With primitive 30th root `t · t⁻¹ = 1`, `q = t³⁰`, Branch 1 plaquette weight `c₃⁽¹⁾ = t⁻⁸⁰`
   (`q⁻⁸/³`), and Split Levi Branch 2 plaquette weight `c₃⁽²⁾ = t⁻⁸⁴` (`q⁻¹⁴/⁵`), proves the exact
   ring difference `E_gluon⁽²⁾(p) - E_gluon⁽¹⁾(p) = 4 [3]_q t⁻⁸⁴ (t⁴ - 1)` and strict ordering
   `0 < E_gluon⁽¹⁾(p) < E_gluon⁽²⁾(p)` for every `t > 1`.
3. **Finite `q₀`-filtration 1-loop QCD `β₀` step ordering (`q0_filtration_beta0_step_ordering`):**
   For cleared 1-loop `SU(3)_c` steps `6 Δ₃(N_f) = (33 - 2 N_f) · ℓ`, proves exact flavor-threshold
   increments `2 ℓ`, the 4-threshold sum `27 s₃ + 25 s₄ + 23 s₅ + 21 s₆`, and strict ordering
   `0 < Δ₃(6) < Δ₃(5) < Δ₃(4) < Δ₃(3)` for every `ℓ > 0`.
4. **Ring-first minimal-SM 1-loop coupling-triangle invariant (`smTriangle_cleared_step_invariant`):**
   In 30×-cleared integer steps `(123, -95, -210)` (zero fractions!), proves
   `smTriangle = 115 α₁⁻¹ - 333 α₂⁻¹ + 218 α₃⁻¹` is strictly invariant along every 1-loop trajectory
   and vanishes identically at any unified boundary `α₁⁻¹ = α₂⁻¹ = α₃⁻¹`.

`0` `sorry`, `0` custom axioms.
-/

set_option autoImplicit false

namespace QOU.Nuclear.ProtonSpectralActionBridge

section CommRingLayer

variable {R : Type*} [CommRing R]

/-- Balanced color quantum dimension `[3]_q = q² + 1 + q⁻²`. -/
def threeQ (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Three-arm `SU_q(3)` Y-junction Wilson plaquette energy `4 [3]_q (1 - c)`. -/
def yJunctionEnergy (q qi c : R) : R := 4 * threeQ q qi * (1 - c)

/-- Substrate `q = t³⁰` and inverse `q⁻¹ = t⁻³⁰` (encoding `κ = 1/30` division-free). -/
def qOf (t : R) : R := t ^ 30
def qiOf (ti : R) : R := ti ^ 30

/-- Branch 1 (`N30`, `θ_W = q^{8/3}`) color plaquette weight `c₃⁽¹⁾ = q^{-8/3} = t⁻⁸⁰`. -/
def c3Branch1 (ti : R) : R := ti ^ 80

/-- Split Levi Branch 2 (`κ = 1/30`, `θ_W = q^{14/5}`) color plaquette weight `c₃⁽²⁾ = q^{-14/5} = t⁻⁸⁴`. -/
def c3Branch2 (ti : R) : R := ti ^ 84

/-- Unconditional cleared Wilson–spectral-action identity `(β₃ - 24 |f₄| κ⁴) · g₃² = 0`
over any `[CommRing R]`. -/
theorem wilson_beta3_cleared {β3 f4k4 g3sq : R}
    (hW : β3 * g3sq = 6)
    (hS : 4 * f4k4 * g3sq = 1) :
    (β3 - 24 * f4k4) * g3sq = 0 := by
  linear_combination hW - 6 * hS

/-- **Exact Wilson–spectral-action bare coupling bridge (`wilson_beta3_eq_24_f4k4`).**
Whenever `g₃²` is right-regular in `R`, `β₃ · g₃² = 6` and `4 |f₄| κ⁴ · g₃² = 1` force
`β₃ = 24 |f₄| κ⁴`. -/
theorem wilson_beta3_eq_24_f4k4 {β3 f4k4 g3sq : R}
    (hreg : ∀ x : R, x * g3sq = 0 → x = 0)
    (hW : β3 * g3sq = 6)
    (hS : 4 * f4k4 * g3sq = 1) :
    β3 = 24 * f4k4 :=
  sub_eq_zero.mp (hreg _ (wilson_beta3_cleared hW hS))

/-- Exact `[CommRing R]` proton Y-junction confinement excess of Split Levi Branch 2 over Branch 1:
`E_gluon⁽²⁾(p) - E_gluon⁽¹⁾(p) = 4 [3]_q t⁻⁸⁴ (t⁴ - 1)`. -/
theorem branch2_sub_branch1_y_junction {t ti : R} (ht : t * ti = 1) :
    yJunctionEnergy (qOf t) (qiOf ti) (c3Branch2 ti) -
      yJunctionEnergy (qOf t) (qiOf ti) (c3Branch1 ti) =
    4 * threeQ (qOf t) (qiOf ti) * ti ^ 84 * (t ^ 4 - 1) := by
  have ht4 : t ^ 4 * ti ^ 4 = 1 := by rw [← mul_pow, ht, one_pow]
  unfold yJunctionEnergy c3Branch1 c3Branch2
  calc
    4 * threeQ (qOf t) (qiOf ti) * (1 - ti ^ 84) -
        4 * threeQ (qOf t) (qiOf ti) * (1 - ti ^ 80)
      = 4 * threeQ (qOf t) (qiOf ti) * (ti ^ 80 - ti ^ 84) := by ring
    _ = 4 * threeQ (qOf t) (qiOf ti) * (ti ^ 80 * (t ^ 4 * ti ^ 4) - ti ^ 84) := by
        rw [ht4, mul_one]
    _ = 4 * threeQ (qOf t) (qiOf ti) * ti ^ 84 * (t ^ 4 - 1) := by ring

/-- Cleared 1-loop `SU(3)_c` finite `q₀`-filtration step `6 Δ₃(N_f) = (33 - 2 N_f) · ℓ`. -/
def clearedBeta0Step (nf : ℕ) (step : R) : R :=
  ((33 : R) - 2 * (nf : R)) * step

/-- Exact flavor-threshold increment across one active quark threshold: `2 ℓ`. -/
theorem clearedBeta0Step_threshold_diff (nf : ℕ) (step : R) :
    clearedBeta0Step nf step - clearedBeta0Step (nf + 1) step = 2 * step := by
  unfold clearedBeta0Step
  push_cast
  ring

/-- Exact 4-regime (`N_f = 3, 4, 5, 6`) finite `q₀`-filtration sum over `[CommRing R]`. -/
theorem clearedBeta0Step_four_regime_sum (s3 s4 s5 s6 : R) :
    clearedBeta0Step 3 s3 + clearedBeta0Step 4 s4 +
      clearedBeta0Step 5 s5 + clearedBeta0Step 6 s6 =
    27 * s3 + 25 * s4 + 23 * s5 + 21 * s6 := by
  unfold clearedBeta0Step
  norm_num

/-- Minimal-SM 1-loop coupling-triangle invariant `115 α₁⁻¹ - 333 α₂⁻¹ + 218 α₃⁻¹` over `[CommRing R]`. -/
def smTriangle (invA1 invA2 invA3 : R) : R :=
  115 * invA1 - 333 * invA2 + 218 * invA3

/-- **Ring-first minimal-SM 1-loop triangle invariance & unification vanishing (`smTriangle_cleared_step_invariant`).**
Under 30×-cleared 1-loop SM steps `(b₁, b₂, b₃) = (123, -95, -210)`, `smTriangle` is strictly
invariant for every `s : R` and vanishes identically on the unified diagonal `invA1 = invA2 = invA3`. -/
theorem smTriangle_cleared_step_invariant (invA1 invA2 invA3 invAUV s : R) :
    smTriangle (invA1 + 123 * s) (invA2 - 95 * s) (invA3 - 210 * s) =
      smTriangle invA1 invA2 invA3 ∧
    smTriangle invAUV invAUV invAUV = 0 := by
  unfold smTriangle
  constructor <;> ring

end CommRingLayer

section OrderedCommRingLayer

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_pos_mul_pos {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  by_contra hnb
  have hmul : a * b ≤ a * 0 := mul_le_mul_of_nonneg_left (le_of_not_gt hnb) (le_of_lt ha)
  rw [mul_zero] at hmul
  exact not_lt_of_ge hmul hab

/-- **Split Levi Branch 2 strictly raises proton Y-junction confinement (`branch2_y_junction_exceeds_branch1`).**
Over any strictly ordered commutative ring with `t · t⁻¹ = 1` and `1 < t`:
`0 < c₃⁽²⁾ < c₃⁽¹⁾ < 1` and `0 < E_gluon⁽¹⁾(p) < E_gluon⁽²⁾(p)`. -/
theorem branch2_y_junction_exceeds_branch1 {t ti : R} (ht : t * ti = 1) (ht1 : 1 < t) :
    0 < c3Branch2 ti ∧
    c3Branch2 ti < c3Branch1 ti ∧
    c3Branch1 ti < 1 ∧
    0 < yJunctionEnergy (qOf t) (qiOf ti) (c3Branch1 ti) ∧
    yJunctionEnergy (qOf t) (qiOf ti) (c3Branch1 ti) <
      yJunctionEnergy (qOf t) (qiOf ti) (c3Branch2 ti) := by
  have ht_pos : 0 < t := lt_trans zero_lt_one ht1
  have hti_pos : 0 < ti := pos_of_pos_mul_pos ht_pos (by rw [ht]; exact zero_lt_one)
  have hti_lt1 : ti < 1 := by
    have hfac : t * (1 - ti) = t - 1 := by linear_combination -ht
    exact sub_pos.mp (pos_of_pos_mul_pos ht_pos (by rw [hfac]; exact sub_pos.mpr ht1))
  have hc2_pos : 0 < c3Branch2 ti := pow_pos hti_pos 84
  have hc1_lt1 : c3Branch1 ti < 1 := pow_lt_one₀ hti_pos.le hti_lt1 (by norm_num)
  have hc2_lt_c1 : c3Branch2 ti < c3Branch1 ti := by
    unfold c3Branch2 c3Branch1
    have h4 : ti ^ 4 < 1 := pow_lt_one₀ hti_pos.le hti_lt1 (by norm_num)
    have h80 : 0 < ti ^ 80 := pow_pos hti_pos 80
    have hsplit : ti ^ 84 = ti ^ 80 * ti ^ 4 := by ring
    rw [hsplit]
    calc ti ^ 80 * ti ^ 4 < ti ^ 80 * 1 := mul_lt_mul_of_pos_left h4 h80
      _ = ti ^ 80 := mul_one _
  have hq3_pos : 0 < threeQ (qOf t) (qiOf ti) := by
    unfold threeQ qOf qiOf
    have h1 : 0 < (t ^ 30) ^ 2 := pow_pos (pow_pos ht_pos 30) 2
    have h2 : 0 < (ti ^ 30) ^ 2 := pow_pos (pow_pos hti_pos 30) 2
    linarith
  have hE1_pos : 0 < yJunctionEnergy (qOf t) (qiOf ti) (c3Branch1 ti) := by
    unfold yJunctionEnergy
    exact mul_pos (mul_pos (by norm_num) hq3_pos) (sub_pos.mpr hc1_lt1)
  have hE_diff : 0 < yJunctionEnergy (qOf t) (qiOf ti) (c3Branch2 ti) -
      yJunctionEnergy (qOf t) (qiOf ti) (c3Branch1 ti) := by
    rw [branch2_sub_branch1_y_junction ht]
    have ht4_gt1 : (1 : R) < t ^ 4 := one_lt_pow₀ ht1 (by norm_num)
    exact mul_pos (mul_pos (mul_pos (by norm_num) hq3_pos) (pow_pos hti_pos 84))
      (sub_pos.mpr ht4_gt1)
  exact ⟨hc2_pos, hc2_lt_c1, hc1_lt1, hE1_pos, sub_pos.mp hE_diff⟩

/-- **Strict `q₀`-filtration `β₀` ordering (`q0_filtration_beta0_step_ordering`).**
For any positive filtration step `ℓ > 0` in a strictly ordered commutative ring,
`0 < Δ₃(6) < Δ₃(5) < Δ₃(4) < Δ₃(3)` (asymptotic-freedom running accelerates across every IR
quark threshold). -/
theorem q0_filtration_beta0_step_ordering {step : R} (hstep : 0 < step) :
    0 < clearedBeta0Step 6 step ∧
    clearedBeta0Step 6 step < clearedBeta0Step 5 step ∧
    clearedBeta0Step 5 step < clearedBeta0Step 4 step ∧
    clearedBeta0Step 4 step < clearedBeta0Step 3 step := by
  unfold clearedBeta0Step
  norm_num
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

end OrderedCommRingLayer

end QOU.Nuclear.ProtonSpectralActionBridge
