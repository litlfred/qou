import QOU.Transcendental.MassTheory.FigureEightVolumeCDT.SummableLTerms

/-!
# `FigureEightVolumeCDT`, step 4 of 5: `sin_residue`

Split from `QOU.Transcendental.MassTheory.FigureEightVolumeCDT` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sin_residue
-/

namespace QOU.Transcendental.Volumes
open Real

/-! ## `Cl₂(π/3) = (√3/2)(T₁ + T₂ − T₄ − T₅)` -/

/-- The six values `sin((r+1)π/3)` for `r = 0, …, 5`. -/
lemma sin_residue (r : ℕ) (hr : r < 6) (m : ℕ) :
    Real.sin ((((6 * m + r : ℕ) : ℝ) + 1) * π / 3) =
      (![√3 / 2, √3 / 2, 0, -(√3 / 2), -(√3 / 2), 0] : Fin 6 → ℝ) ⟨r, hr⟩ := by
  have hshift : (((6 * m + r : ℕ) : ℝ) + 1) * π / 3 =
      ((r : ℝ) + 1) * π / 3 + (m : ℤ) * (2 * π) := by push_cast; ring
  rw [hshift, Real.sin_add_int_mul_two_pi]
  have s3 : Real.sin (π / 3) = √3 / 2 := Real.sin_pi_div_three
  interval_cases r
  · simp [s3]
  · have : ((1 : ℕ) + 1 : ℝ) * π / 3 = π - π / 3 := by push_cast; ring
    rw [this, Real.sin_pi_sub, s3]; rfl
  · have : ((2 : ℕ) + 1 : ℝ) * π / 3 = π := by push_cast; ring
    rw [this, Real.sin_pi]; rfl
  · have : ((3 : ℕ) + 1 : ℝ) * π / 3 = π / 3 + π := by push_cast; ring
    rw [this, Real.sin_add_pi, s3]; rfl
  · have h5 : ((4 : ℕ) + 1 : ℝ) * π / 3 = -(π / 3) + 2 * π := by push_cast; ring
    rw [h5, Real.sin_add_two_pi, Real.sin_neg, s3]; rfl
  · have : ((5 : ℕ) + 1 : ℝ) * π / 3 = 2 * π := by push_cast; ring
    rw [this, Real.sin_two_pi]; rfl
end QOU.Transcendental.Volumes
