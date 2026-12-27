import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCoord
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBSome
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBNone

/-!
# The ideal point of a vector

Archimedean step: T1 smulB_idealOf
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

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
      field_simp
      linear_combination e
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

/-- **The action on ideal points** is the action on vectors. -/
theorem smulB_idealOf (g : SL2) {u : Fin 2 → ℂ} (hu : u ≠ 0) : smulB g (idealOf u) = idealOf (act (toSL2C g) u) := by
  have e1 : act (toSL2C g) u 1 = e10 (ent g) * u 0 + e11 (ent g) * u 1 := rfl
  have e0 : act (toSL2C g) u 0 = e00 (ent g) * u 0 + e01 (ent g) * u 1 := rfl
  by_cases h : u 1 = 0
  · have h0 : u 0 ≠ 0 := fun h0 => hu (funext fun i => by fin_cases i; exacts [h0, h])
    rw [show idealOf u = none from if_pos h, smulB_none]
    unfold idealOf
    rw [e0, e1, h, mul_zero, mul_zero, add_zero, add_zero]
    simp only [mul_eq_zero, h0, or_false, mul_div_mul_right _ _ h0]
  · rw [show idealOf u = some (u 0 / u 1) from if_neg h, smulB_some]
    unfold idealOf
    have e : e10 (ent g) * (u 0 / u 1) + e11 (ent g) = act (toSL2C g) u 1 / u 1 := by rw [e1]; field_simp
    have e' : e00 (ent g) * (u 0 / u 1) + e01 (ent g) = act (toSL2C g) u 0 / u 1 := by rw [e0]; field_simp
    rw [e, e']
    simp only [div_eq_zero_iff, h, or_false, div_div_div_cancel_right₀ h]

end QOU.HyperbolicVolume.Neumann
