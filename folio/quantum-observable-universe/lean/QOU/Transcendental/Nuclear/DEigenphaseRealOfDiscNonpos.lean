import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Real Eigenphase Realization Under Nonpositive Discriminant (`T² ≤ 4 s²`)

Split from `QOU.Transcendental.Nuclear.DEigenphaseRealOrImaginary` (`qou-dk7p` / `qou-tnz0`).

Archimedean step: T2 real_phase_of_disc_nonpos
-/

namespace QOU.QBeta.DEigenphase

/-- If the discriminant is non-positive (`T² ≤ 4 s²`), the half-normalised trace is a real cosine. -/
theorem real_phase_of_disc_nonpos {T s : ℝ} (hs : 0 < s)
    (hdisc : T ^ 2 ≤ 4 * s ^ 2) : ∃ φ : ℝ, Real.cos φ = T / (2 * s) := by
  have h2s : 0 < 2 * s := by linarith
  have hsq : T ^ 2 ≤ (2 * s) ^ 2 := by nlinarith
  obtain ⟨hlo, hhi⟩ := abs_le_of_sq_le_sq' hsq h2s.le
  have h1 : -1 ≤ T / (2 * s) := by
    rw [le_div_iff₀ h2s]; linarith
  have h2 : T / (2 * s) ≤ 1 := by
    rw [div_le_iff₀ h2s]; linarith
  exact ⟨Real.arccos (T / (2 * s)), Real.cos_arccos h1 h2⟩

end QOU.QBeta.DEigenphase
