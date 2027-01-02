import QOU.Transcendental.QCalculus.ModularLawObstruction.NomeAddNat
import QOU.Transcendental.QCalculus.ModularLawObstruction.LogRelation
import Mathlib.Analysis.SpecialFunctions.Pow.Complex

/-!
# The weight of a law for a function of the nome

Archimedean step: T3 weight_of_law
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- **The weight of a law for a function of `q`.**  Let `f` be any function of `q`.  If
`f(-1/τ) = (-iτ)^k f(τ)` on the upper half-plane and `f` is not zero there, then `k` is a multiple
of `4`. -/
theorem weight_of_law {f : ℂ → ℂ} {k : ℂ}
    (law : ∀ τ : ℂ, 0 < τ.im → f (nome (-1 / τ)) = (-I * τ) ^ k * f (nome τ))
    (hf : ∃ τ : ℂ, 0 < τ.im ∧ f (nome τ) ≠ 0) : ∃ n : ℤ, k = 4 * n := by
  obtain ⟨τ, h, hne⟩ := hf
  have h1 : 0 < (τ + 1).im := by simpa using h
  have n0 : τ ≠ 0 := by rintro rfl; simp at h
  have n1 : τ + 1 ≠ 0 := by intro e; rw [e] at h1; simp at h1
  have e2 : τ / (τ + 1) = -1 / (τ + 1) + (1 : ℕ) := by push_cast; field_simp; ring
  have h2 : 0 < (τ / (τ + 1)).im := by
    rw [e2, add_im, natCast_im, add_zero]; exact S_im_pos h1
  have nz (w : ℂ) (hw : w ≠ 0) : -I * w ≠ 0 := mul_ne_zero (neg_ne_zero.mpr I_ne_zero) hw
  have a1 := law _ h1
  have a2 := law _ h2
  have a0 := law _ h
  have p1 : nome (τ + 1) = nome τ := by simpa using nome_add_nat τ 1
  have p2 : nome (τ / (τ + 1)) = nome (-1 / (τ + 1)) := by rw [e2, nome_add_nat]
  have p3 : nome (-1 / (τ / (τ + 1))) = nome (-1 / τ) := by
    rw [← nome_add_nat _ 1]; congr 1; push_cast; field_simp; ring
  rw [p3, p2, a1, p1, a0, ← mul_assoc] at a2
  have a3 := mul_right_cancel₀ hne a2
  rw [cpow_def_of_ne_zero (nz _ n0), cpow_def_of_ne_zero (nz _ (div_ne_zero n0 n1)),
    cpow_def_of_ne_zero (nz _ n1), ← exp_add, ← add_mul, log_relation h, sub_mul, exp_sub,
    eq_div_iff (exp_ne_zero _), mul_eq_left₀ (exp_ne_zero _), exp_eq_one_iff] at a3
  obtain ⟨n, hn⟩ := a3
  refine ⟨n, ?_⟩
  have hp : (Real.pi : ℂ) * I ≠ 0 := by simp [Real.pi_ne_zero]
  apply mul_left_cancel₀ hp
  linear_combination 2 * hn

end QOU.Transcendental.QCalculus.ModularLaw
