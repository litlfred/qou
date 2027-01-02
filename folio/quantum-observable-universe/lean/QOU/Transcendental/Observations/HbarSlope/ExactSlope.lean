import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# An exact slope `-V/ħ²` fixes the function up to a constant

Archimedean step: T3 eq_of_hasDerivAt

LaTeX label: `prop:hbar-slope-limit`
-/

set_option autoImplicit false

open Filter

namespace QOU.Observations.HbarSlope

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

end QOU.Observations.HbarSlope
