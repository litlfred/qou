import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# The slope in `ħ` of Kashaev's sequence

A sequence is only given at the points `ħ = τ/N`, `τ = 2π`, so its slope in `ħ` is the slope of the
chord between neighbours (`chordSlope`).

* `tendsto_neg_sq_mul_chordSlope`: if `L N - N V/τ` has a limit, then `-ħ²` times the chord slope
  tends to `V`.
* `no_exact_slope`: the values `1, 5, 13` of the figure-eight sequence at `N = 1, 2, 3`, with the
  factor `N^(3/2)` stripped, are not taken by any function of `ħ` whose slope is exactly `-V/ħ²`.

Archimedean step: T2 tendsto_neg_sq_mul_chordSlope

LaTeX label: `conj:hbar-derivative-reading`
-/

set_option autoImplicit false

open Filter Topology

namespace QOU.Observations.HbarSlope

/-- The slope of the chord of `L` between the consecutive points `ħ = τ/N` and `τ/(N+1)`. -/
noncomputable def chordSlope (τ : ℝ) (L : ℕ → ℝ) (N : ℕ) : ℝ :=
  (L (N + 1) - L N) / (τ / (N + 1 : ℕ) - τ / N)

theorem tendsto_neg_sq_mul_chordSlope {τ V c : ℝ} (hτ : τ ≠ 0) {L : ℕ → ℝ}
    (h : Tendsto (fun N : ℕ => L N - N * V / τ) atTop (𝓝 c)) :
    Tendsto (fun N : ℕ => -(τ / N) ^ 2 * chordSlope τ L N) atTop (𝓝 V) := by
  have hd : Tendsto (fun N : ℕ => L (N + 1) - L N) atTop (𝓝 (V / τ)) := by
    have := ((h.comp (tendsto_add_atTop_nat 1)).sub h).add_const (V / τ)
    simp only [sub_self, zero_add] at this
    refine this.congr fun N => ?_
    simp only [Function.comp_apply]; push_cast; ring
  have hr : Tendsto (fun N : ℕ => 1 + 1 / (N : ℝ)) atTop (𝓝 1) := by
    simpa using tendsto_one_div_atTop_nhds_zero_nat.const_add (1 : ℝ)
  have := (hr.mul hd).const_mul τ
  rw [one_mul, mul_div_cancel₀ _ hτ] at this
  refine this.congr' ((eventually_gt_atTop 0).mono fun N hN => ?_)
  have hN' : (N : ℝ) ≠ 0 := by positivity
  have hN1 : (N : ℝ) + 1 ≠ 0 := by positivity
  unfold chordSlope
  have e : τ / ((N + 1 : ℕ) : ℝ) - τ / N = -(τ / (N * (N + 1))) := by
    push_cast; field_simp; ring
  show _ = -(τ / (N : ℝ)) ^ 2 * ((L (N + 1) - L N) / (τ / ((N + 1 : ℕ) : ℝ) - τ / N))
  rw [e]; field_simp

/-- Exact slope `V/ħ²` at every point of an interval forces `L = V/ħ + const`: values at three
consecutive `N` then satisfy a linear relation. -/
theorem eq_of_hasDerivAt {V a b : ℝ} (ha : 0 < a) {L : ℝ → ℝ}
    (h : ∀ x ∈ Set.Icc a b, HasDerivAt L (-(V / x ^ 2)) x) {x y : ℝ} (hx : x ∈ Set.Icc a b)
    (hy : y ∈ Set.Icc a b) : L x - V / x = L y - V / y := by
  have hd : ∀ z ∈ Set.Icc a b, HasDerivAt (fun z => L z - V / z) 0 z := fun z hz => by
    have hz0 : z ≠ 0 := (ha.trans_le hz.1).ne'
    have := (h z hz).sub ((hasDerivAt_inv hz0).const_mul V)
    simp only [← div_eq_mul_inv] at this
    exact this.congr_deriv (by field_simp; ring)
  have hc := constant_of_has_deriv_right_zero
    (fun z hz => (hd z hz).continuousAt.continuousWithinAt)
    fun z hz => (hd z (Set.Ico_subset_Icc_self hz)).hasDerivWithinAt
  exact (hc x hx).trans (hc y hy).symm

/-- The values `1, 5, 13` of the figure-eight sequence at `N = 1, 2, 3`, with the factor
`N^(3/2)` stripped, are not in geometric progression. So no `L` with these values has slope
exactly `-V/ħ²` on `[2π/3, 2π]`, whatever `V`. -/
theorem no_exact_slope (V : ℝ) {L : ℝ → ℝ}
    (h1 : L (2 * Real.pi / 1) = Real.log 1 - 3 / 2 * Real.log 1)
    (h2 : L (2 * Real.pi / 2) = Real.log 5 - 3 / 2 * Real.log 2)
    (h3 : L (2 * Real.pi / 3) = Real.log 13 - 3 / 2 * Real.log 3) :
    ¬ ∀ x ∈ Set.Icc (2 * Real.pi / 3) (2 * Real.pi), HasDerivAt L (-(V / x ^ 2)) x := by
  intro h
  have hp := Real.pi_pos
  have a := eq_of_hasDerivAt (by positivity) h (x := 2 * Real.pi / 1) (y := 2 * Real.pi / 2)
    ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
  have b := eq_of_hasDerivAt (by positivity) h (x := 2 * Real.pi / 2) (y := 2 * Real.pi / 3)
    ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
  rw [h1, h2] at a; rw [h2, h3] at b
  have e : ∀ k : ℝ, V / (2 * Real.pi / k) = k * (V / (2 * Real.pi)) := fun k => by
    rw [div_div_eq_mul_div, mul_comm, mul_div_assoc]
  rw [e, e] at a b
  rw [Real.log_one] at a
  have key : 4 * Real.log 5 + 3 * Real.log 3 = 2 * Real.log 13 + 6 * Real.log 2 := by linarith
  have l : Real.log (5 ^ 4 * 3 ^ 3) = Real.log (13 ^ 2 * 2 ^ 6) := by
    rw [Real.log_mul (by norm_num) (by norm_num), Real.log_mul (by norm_num) (by norm_num)]
    simp only [Real.log_pow]; push_cast; linarith
  have := Real.log_injOn_pos (by norm_num) (by norm_num) l
  norm_num at this

end QOU.Observations.HbarSlope
