import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric.KerPhiFormNeTop

/-!
# `ConfGeneric`, step 8 of 9: `generic_segment`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ConfGeneric.lean`.

Archimedean step: T1 generic_segment
-/

set_option autoImplicit false
namespace KZHolonomy

open Set Complex MeasureTheory Metric

variable {m : ℕ}
/-- A segment from a generic `x` to a point off every `ker φ_x` is generic throughout. -/
theorem generic_segment {x p : Fin (m + 1) → ℂ} (hx : Generic x)
    (hp : ∀ q : PairPair m, phiForm x q p ≠ 0) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    Generic ((1 - t) • x + t • p) := by
  intro q ⟨h1, h2⟩
  have hφw : phiForm x q ((1 - t) • x + t • p) = 0 := by
    rw [phiForm_apply, h1, h2]; ring
  have hφx : phiForm x q x = 0 := by rw [phiForm_apply]; ring
  rw [map_add, map_smul, map_smul, hφx, smul_zero, zero_add, smul_eq_mul] at hφw
  rcases mul_eq_zero.1 hφw with h | h
  · subst h
    simp only [sub_zero, one_smul, zero_smul, add_zero] at h1 h2
    exact hx q ⟨h1, h2⟩
  · exact hp q h

end KZHolonomy
