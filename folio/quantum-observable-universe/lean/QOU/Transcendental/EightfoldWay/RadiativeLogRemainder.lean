import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# The cubic remainder of `log (1 + h)`, two-sided

`h⁴/(4(1 + h)) ≤ h - h²/2 + h³/3 - log (1 + h) ≤ h⁴/4` for `h ≥ 0`.

Archimedean step: T2 log_one_add_cubic_bounds
-/

namespace QOU.EightfoldWay.RadiativeRemainders

open Set

theorem log_one_add_cubic_bounds {h : ℝ} (hh : 0 ≤ h) :
    h ^ 4 / (4 * (1 + h)) ≤ h - h ^ 2 / 2 + h ^ 3 / 3 - Real.log (1 + h) ∧
      h - h ^ 2 / 2 + h ^ 3 / 3 - Real.log (1 + h) ≤ h ^ 4 / 4 := by
  have hd : ∀ x : ℝ, 0 ≤ x →
      HasDerivAt (fun y => y - y ^ 2 / 2 + y ^ 3 / 3 - Real.log (1 + y)) (x ^ 3 / (1 + x)) x := by
    intro x hx
    have h1 : 1 + x ≠ 0 := by linarith
    have := ((((hasDerivAt_id x).sub ((hasDerivAt_pow 2 x).div_const 2)).add
      ((hasDerivAt_pow 3 x).div_const 3)).sub (((hasDerivAt_id x).const_add 1).log h1))
    convert this using 1
    · first | rfl | (funext y; simp [id])
    simp only [id]; field_simp; push_cast; ring
  have hq : ∀ x : ℝ, 0 ≤ x → HasDerivAt (fun y : ℝ => y ^ 4 / (4 * (1 + y)))
      (x ^ 3 / (1 + x) - x ^ 4 / (4 * (1 + x) ^ 2)) x := by
    intro x hx
    have h1 : 1 + x ≠ 0 := by linarith
    have := (hasDerivAt_pow 4 x).div (((hasDerivAt_id x).const_add 1).const_mul 4)
      (mul_ne_zero four_ne_zero h1)
    convert this using 1
    · first | rfl | (funext y; simp [id])
    simp only [id]; field_simp; push_cast; ring
  have key : ∀ (f f' : ℝ → ℝ), (∀ x, 0 ≤ x → HasDerivAt f (f' x) x) → (∀ x, 0 ≤ x → 0 ≤ f' x) →
      f 0 ≤ f h := by
    intro f f' hf hf'
    refine monotoneOn_of_deriv_nonneg (convex_Ici 0)
      (fun x hx => (hf x hx).continuousAt.continuousWithinAt)
      (fun x hx => (hf x (interior_subset hx)).differentiableAt.differentiableWithinAt)
      (fun x hx => ?_) self_mem_Ici hh hh
    rw [(hf x (interior_subset hx)).deriv]
    exact hf' x (interior_subset hx)
  constructor
  · have := key _ _ (fun x hx => (hd x hx).sub (hq x hx)) (fun x hx => by
      have : 0 ≤ x ^ 4 / (4 * (1 + x) ^ 2) := by positivity
      linarith)
    simp at this; linarith
  · have := key _ _ (fun x hx => ((hasDerivAt_pow 4 x).div_const 4).sub (hd x hx)) (fun x hx => by
      have h1 : 0 < 1 + x := by linarith
      have : x ^ 3 / (1 + x) ≤ x ^ 3 := div_le_self (by positivity) (by linarith)
      push_cast; linarith)
    simp at this; linarith

end QOU.EightfoldWay.RadiativeRemainders
