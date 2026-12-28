import QOU.Core.VectorAction
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The point of the projective line of a vector
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.VectorAction

/-- The point `u₀ / u₁` of the projective line. -/
noncomputable def idealOf (u : Fin 2 → ℂ) : Option ℂ := if u 1 = 0 then none else some (u 0 / u 1)

theorem idealOf_smul {c : ℂ} (hc : c ≠ 0) (u : Fin 2 → ℂ) : idealOf (c • u) = idealOf u := by
  unfold idealOf
  simp only [Pi.smul_apply, smul_eq_mul, mul_eq_zero, hc, false_or, mul_div_mul_left _ _ hc]

/-- Vectors with the same ideal point are proportional. -/
theorem idealOf_eq {u v : Fin 2 → ℂ} (hu : u ≠ 0) (hv : v ≠ 0) (h : idealOf u = idealOf v) : ∃ c : ℂ, c ≠ 0 ∧ u = c • v := by
  have hz : ∀ {w : Fin 2 → ℂ}, w ≠ 0 → w 1 = 0 → w 0 ≠ 0 := fun {w} hw h1 h0 => hw (funext fun i => by fin_cases i; exacts [h0, h1])
  unfold idealOf at h
  split_ifs at h with h1 h2 h2
  · have a := hz hu h1
    have b := hz hv h2
    exact ⟨u 0 / v 0, div_ne_zero a b, funext fun i => by fin_cases i; exacts [(div_mul_cancel₀ _ b).symm, by simp [h1, h2]]⟩
  · refine ⟨u 1 / v 1, div_ne_zero h1 h2, funext fun i => ?_⟩
    have e := Option.some.inj h
    rw [div_eq_div_iff h1 h2] at e
    fin_cases i
    · show u 0 = u 1 / v 1 * v 0
      rw [div_mul_eq_mul_div, eq_div_iff h2, e, mul_comm]
    · exact (div_mul_cancel₀ _ h2).symm

/-- Proportional vectors have the same ideal point. -/
theorem idealOf_eq_of_br {u v : Fin 2 → ℂ} (hu : u ≠ 0) (hv : v ≠ 0) (h : br u v = 0) : idealOf u = idealOf v := by
  have hz : ∀ {w : Fin 2 → ℂ}, w ≠ 0 → w 1 = 0 → w 0 ≠ 0 := fun {w} hw h1 h0 => hw (funext fun i => by fin_cases i; exacts [h0, h1])
  unfold br at h
  unfold idealOf
  by_cases h1 : u 1 = 0
  · have h2 : v 1 = 0 := (mul_eq_zero.1 (show u 0 * v 1 = 0 by linear_combination h + v 0 * h1)).resolve_left (hz hu h1)
    rw [if_pos h1, if_pos h2]
  · have h2 : v 1 ≠ 0 := fun e => hz hv e ((mul_eq_zero.1 (show u 1 * v 0 = 0 by linear_combination u 0 * e - h)).resolve_left h1)
    rw [if_neg h1, if_neg h2]
    congr 1
    rw [div_eq_div_iff h1 h2]
    linear_combination h

end QOU.HyperbolicVolume.Neumann
