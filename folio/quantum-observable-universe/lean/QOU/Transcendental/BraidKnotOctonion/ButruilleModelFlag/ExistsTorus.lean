import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.ToCFderivTorus

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 6 of 9: `exists_torus`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.exists_torus`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

/-- The elements of the torus that are necessary. -/
theorem exists_torus {a c : ℂ} (ha : a * star a = 1) (hc : c * star c = 1) :
    ∃ g ∈ torusSU3, ∀ v, toC (fderiv ℝ (charted.move g) 0 v) =
      ![star a * star (a * c) * toC v 0, star a * c * toC v 1, c * (a * c) * toC v 2] := by
  let g : SU 3 := frame ![a, 0, 0] ![0, 0, star c] (by rw [dot3]; simpa using ha)
    (by rw [dot3]; simpa [mul_comm] using hc) (by rw [dot3]; simp)
  have e0 (i : Fin 3) : g.1 i 0 = (![a, 0, 0] : C3) i := rfl
  have e2 (i : Fin 3) : g.1 i 2 = star ((![0, 0, star c] : C3) i) := rfl
  have e1 : g.1 1 1 = star (a * c) := by
    refine (cross1 (![0, 0, star c] : C3) (star ![a, 0, 0])).trans ?_
    simp [mul_comm]
  have hg : g ∈ torusSU3 := mem_torus_of_col g (e0 1) (e0 2) ((e2 0).trans (star_zero ℂ))
    ((e2 1).trans (star_zero ℂ))
  have i0 : (g.1 0 0)⁻¹ = star a := inv_eq_of_mul_eq_one_right ha
  have k2 : g.1 2 2 = c := star_star c
  have i2 : (star (g.1 2 2))⁻¹ = c := by
    rw [k2]; exact inv_eq_of_mul_eq_one_left hc
  exact ⟨g, hg, fun v => by rw [toC_fderiv_torus hg, i0, i2, k2, e1, star_star]⟩

end QOU.Eightfold.ButruilleNK.Flag
