import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.TiltZeroLeft
import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import Mathlib.MeasureTheory.Integral.Pi

/-!
# `symbol_eq`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 symbol_eq
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real MeasureTheory UnitAddTorus Set

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
/-- The symbol is the total weight minus the jump part. -/
theorem symbol_eq {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ}
    (hS : ∀ e ∈ S, -e ∈ S ∧ w (-e) = w e) (x : UnitAddTorus ι) :
    (LatticeGreen.symbol S w x : ℂ) = ((∑ e ∈ S, w e : ℝ) : ℂ) - jump S w 0 x := by
  have h1 : jump S w 0 x = ∑ e ∈ S, (w e : ℂ) * mFourier e x := by simp [jump, tilt_zero_left]
  have h2 : jump S w 0 x = ∑ e ∈ S, (w e : ℂ) * (starRingEnd ℂ) (mFourier e x) := by
    rw [h1, ← sum_symm fun e he => (hS e he).1]
    exact Finset.sum_congr rfl fun e he => by rw [(hS e he).2, mFourier_neg]
  have h3 : jump S w 0 x = ∑ e ∈ S, (w e : ℂ) * ((mFourier e x).re : ℂ) := by
    have : jump S w 0 x + jump S w 0 x = 2 * ∑ e ∈ S, (w e : ℂ) * ((mFourier e x).re : ℂ) := by
      conv_lhs => rw [h2]; arg 1; rw [← h2, h1]
      rw [← Finset.sum_add_distrib, Finset.mul_sum]
      exact Finset.sum_congr rfl fun e _ => by rw [← mul_add, Complex.add_conj]; push_cast; ring
    linear_combination this / 2
  rw [h3, LatticeGreen.symbol]; push_cast
  rw [← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun e _ => by ring

end LatticeGreenDecay
