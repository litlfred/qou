import QOU.Transcendental.MassTheory.A4InterfaceMagnitude.B4StrictMonoOn

/-!
# `A4InterfaceMagnitude`, step 4 of 9: `uStar_root`

Split from `QOU.Transcendental.MassTheory.A4InterfaceMagnitude` so that each module carries one archimedean step
(issue #12834). The file's overview is in `A4InterfaceMagnitude.lean`.

Archimedean step: T3 uStar_root
-/

namespace QOU.MassTheory.A4InterfaceMagnitude

open Real

/-- The closed-form inverse `u*(D) = (6 − √(16 + 20D))/10` — the smaller root of the
quadratic `5u² − 6u + (1 − D) = 0` in `u = m²`.  For `D ∈ (0,1)` it lies in `(0, 1/5)`. -/
noncomputable def uStar (D : ℝ) : ℝ := (6 - Real.sqrt (16 + 20 * D)) / 10

/-- `u*(D)` is a root: `5·u*² − 6·u* = D − 1`.  Algebraic, using `√(16+20D)² = 16+20D`. -/
theorem uStar_root (D : ℝ) (hD : 0 ≤ D) : 5 * uStar D ^ 2 - 6 * uStar D = D - 1 := by
  have h16 : (0:ℝ) ≤ 16 + 20 * D := by linarith
  have hs2 : Real.sqrt (16 + 20 * D) ^ 2 = 16 + 20 * D := Real.sq_sqrt h16
  unfold uStar
  have hs := hs2
  set s := Real.sqrt (16 + 20 * D) with hsdef
  field_simp
  nlinarith [hs]

end QOU.MassTheory.A4InterfaceMagnitude
