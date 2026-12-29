import Mathlib.NumberTheory.ZetaValues
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# Second differences from the second derivative

If `m ≤ f'' ≤ M` on `[x − h, x + h]`, then `h² m ≤ f(x+h) − 2f(x) + f(x−h) ≤ h² M`: the second
difference is `∫_0^h (f'(x+t) − f'(x−t)) dt` and each integrand lies in `[2tm, 2tM]` by the mean value
theorem.

Archimedean step: T3 second_diff
-/

open Real MeasureTheory intervalIntegral

namespace QOU.RowLemma

set_option maxHeartbeats 1000000 in
/-- **Second differences from the second derivative.** -/
theorem second_diff (f f' f'' : ℝ → ℝ) (hf : ∀ x, HasDerivAt f (f' x) x)
    (hf' : ∀ x, HasDerivAt f' (f'' x) x) (x h m M : ℝ) (hh : 0 < h)
    (hb : ∀ t ∈ Set.Icc (x - h) (x + h), m ≤ f'' t ∧ f'' t ≤ M) :
    h ^ 2 * m ≤ f (x + h) - 2 * f x + f (x - h) ∧ f (x + h) - 2 * f x + f (x - h) ≤ h ^ 2 * M := by
  have f'c : Continuous f' := continuous_iff_continuousAt.2 fun x => (hf' x).continuousAt
  have hF : ∀ t, HasDerivAt (fun t => f (x + t) + f (x - t)) (f' (x + t) - f' (x - t)) t := by
    intro t
    have h1 := (hf (x + t)).comp t ((hasDerivAt_id t).const_add x)
    have h2 := (hf (x - t)).comp t ((hasDerivAt_id t).const_sub x)
    convert h1.add h2 using 1
    · rfl
    · ring
  have hI : ∫ t in (0 : ℝ)..h, (f' (x + t) - f' (x - t)) = f (x + h) - 2 * f x + f (x - h) := by
    rw [integral_eq_sub_of_hasDerivAt (fun t _ => hF t)
      (((f'c.comp (continuous_const.add continuous_id)).sub
        (f'c.comp (continuous_const.sub continuous_id))).intervalIntegrable _ _)]
    simp; ring
  have hmv : ∀ t ∈ Set.Icc (0 : ℝ) h, 2 * t * m ≤ f' (x + t) - f' (x - t) ∧
      f' (x + t) - f' (x - t) ≤ 2 * t * M := by
    intro t ht
    rcases eq_or_lt_of_le ht.1 with h0 | hpos
    · subst h0; simp
    obtain ⟨ξ, hξ, hd⟩ := exists_hasDerivAt_eq_slope f' f'' (show x - t < x + t by linarith)
      (f'c.continuousOn) (fun y _ => hf' y)
    have hξI : ξ ∈ Set.Icc (x - h) (x + h) := ⟨by linarith [hξ.1, ht.2], by linarith [hξ.2, ht.2]⟩
    have ht0 : (2 : ℝ) * t ≠ 0 := by positivity
    have he : f' (x + t) - f' (x - t) = f'' ξ * (2 * t) := by
      rw [hd, show x + t - (x - t) = 2 * t by ring, div_mul_cancel₀ _ ht0]
    rw [he]; constructor <;> nlinarith [(hb ξ hξI).1, (hb ξ hξI).2]
  have hc1 : IntervalIntegrable (fun t => 2 * t * m) volume 0 h := by
    exact (by fun_prop : Continuous fun t : ℝ => 2 * t * m).intervalIntegrable _ _
  have hc2 : IntervalIntegrable (fun t => 2 * t * M) volume 0 h := by
    exact (by fun_prop : Continuous fun t : ℝ => 2 * t * M).intervalIntegrable _ _
  have hc3 : IntervalIntegrable (fun t => f' (x + t) - f' (x - t)) volume 0 h :=
    ((f'c.comp (continuous_const.add continuous_id)).sub
        (f'c.comp (continuous_const.sub continuous_id))).intervalIntegrable _ _
  have l1 := integral_mono_on hh.le hc1 hc3 (fun t ht => (hmv t ht).1)
  have l2 := integral_mono_on hh.le hc3 hc2 (fun t ht => (hmv t ht).2)
  have e1 : ∫ t in (0 : ℝ)..h, 2 * t * m = h ^ 2 * m := by
    rw [show (fun t : ℝ => 2 * t * m) = fun t => (2 * m) * t by ext; ring,
      intervalIntegral.integral_const_mul]
    have hid : ∫ t in (0 : ℝ)..h, t = h ^ 2 / 2 := by
      rw [integral_eq_sub_of_hasDerivAt (f := fun t : ℝ => t ^ 2 / 2) (f' := fun t : ℝ => t) (fun t _ => by
        convert (hasDerivAt_pow 2 t).div_const 2 using 1; ring)
        (continuous_id.intervalIntegrable _ _)]; ring
    rw [hid]; ring
  have e2 : ∫ t in (0 : ℝ)..h, 2 * t * M = h ^ 2 * M := by
    rw [show (fun t : ℝ => 2 * t * M) = fun t => (2 * M) * t by ext; ring,
      intervalIntegral.integral_const_mul]
    have hid : ∫ t in (0 : ℝ)..h, t = h ^ 2 / 2 := by
      rw [integral_eq_sub_of_hasDerivAt (f := fun t : ℝ => t ^ 2 / 2) (f' := fun t : ℝ => t) (fun t _ => by
        convert (hasDerivAt_pow 2 t).div_const 2 using 1; ring)
        (continuous_id.intervalIntegrable _ _)]; ring
    rw [hid]; ring
  rw [hI, e1] at l1; rw [hI, e2] at l2
  exact ⟨l1, l2⟩

end QOU.RowLemma
