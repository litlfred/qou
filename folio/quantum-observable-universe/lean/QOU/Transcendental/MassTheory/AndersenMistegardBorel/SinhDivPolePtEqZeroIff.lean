import QOU.Transcendental.MassTheory.AndersenMistegardBorel.AnalyticAtSinhDiv

/-!
# `AndersenMistegardBorel`, step 5 of 17: `sinh_div_polePt_eq_zero_iff`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 sinh_div_polePt_eq_zero_iff
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles

/-- The point `w = iπm`. -/
noncomputable def polePt (m : ℤ) : ℂ := (m : ℂ) * π * I

lemma sinh_div_polePt_eq_zero_iff {p : ℕ} (hp : p ≠ 0) (m : ℤ) :
    sinh (polePt m / p) = 0 ↔ (p : ℤ) ∣ m := by
  have hp' : (p : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hp
  have e : polePt m / p = ((m : ℂ) * π / p) * I := by unfold polePt; ring
  rw [e, sinh_mul_I, mul_eq_zero, or_iff_left I_ne_zero, sin_eq_zero_iff]
  constructor
  · rintro ⟨k, hk⟩
    have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
    have hm : (m : ℂ) = p * k := by
      field_simp at hk
      linear_combination hk
    exact ⟨k, by exact_mod_cast hm⟩
  · rintro ⟨k, rfl⟩
    exact ⟨k, by push_cast; field_simp⟩

end Poles
end QOU.Mass.AndersenMistegard
