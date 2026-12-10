import QOU.Transcendental.MassTheory.AndersenMistegardBorel.MeromorphicOrderAtBorelCore

/-!
# `AndersenMistegardBorel`, step 10 of 17: `sinh_eq_zero_imp`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 sinh_eq_zero_imp
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Poles
variable {n : ℕ}

lemma sinh_eq_zero_imp {w : ℂ} (h : sinh w = 0) : ∃ m : ℤ, w = polePt m := by
  have e : w = (-I * w) * I := by ring_nf; rw [I_sq]; ring
  rw [e, sinh_mul_I, mul_eq_zero, or_iff_left I_ne_zero, sin_eq_zero_iff] at h
  obtain ⟨k, hk⟩ := h
  refine ⟨k, ?_⟩
  unfold polePt
  linear_combination I * hk + w * I_sq

end Poles
end QOU.Mass.AndersenMistegard
