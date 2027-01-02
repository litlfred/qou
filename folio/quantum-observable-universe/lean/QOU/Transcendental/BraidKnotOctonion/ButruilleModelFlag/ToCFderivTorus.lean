import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.ExistsModelFlag

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 5 of 9: `toC_fderiv_torus`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.toC_fderiv_torus`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

theorem toC_fderiv_torus {g : SU 3} (hg : g ∈ torusSU3) (v : E6) :
    toC (fderiv ℝ (charted.move g) 0 v) = ![(g.1 0 0)⁻¹ * g.1 1 1 * toC v 0,
      (g.1 0 0)⁻¹ * g.1 2 2 * toC v 1, (star (g.1 2 2))⁻¹ * star (g.1 1 1) * toC v 2] := by
  have z {i j : Fin 3} (h : i ≠ j) : g.1 i j = 0 := hg i j h
  have n (j : Fin 3) : g.1 j j ≠ 0 := (mul_torus 1 g hg j j).2
  have a0 : den0 g 0 = g.1 0 0 := by
    rw [den0, toC_zero, lin_apply]; simp
  have a2 : den2 g 0 = star (g.1 2 2) := by
    rw [den2, toC_zero, lin'_apply]; simp
  rw [toC_fderiv_move g (a0 ▸ n 0) (a2 ▸ star_ne_zero.mpr (n 2)), a0, a2, toC_zero]
  refine funext3 ?_ ?_ ?_
  · rw [dact_0, act_0]
    simp only [lin_apply, z (show (1 : Fin 3) ≠ 0 by decide), z (show (1 : Fin 3) ≠ 2 by decide),
      z (show (0 : Fin 3) ≠ 1 by decide), z (show (0 : Fin 3) ≠ 2 by decide)]
    simp [mul_assoc]
  · rw [dact_1, act_1]
    simp only [lin_apply, z (show (2 : Fin 3) ≠ 0 by decide), z (show (2 : Fin 3) ≠ 1 by decide),
      z (show (0 : Fin 3) ≠ 1 by decide), z (show (0 : Fin 3) ≠ 2 by decide)]
    simp [mul_assoc]
  · rw [dact_2, act_2]
    simp only [lin'_apply, z (show (2 : Fin 3) ≠ 0 by decide), z (show (2 : Fin 3) ≠ 1 by decide),
      z (show (1 : Fin 3) ≠ 0 by decide), z (show (1 : Fin 3) ≠ 2 by decide)]
    simp [mul_assoc]

end QOU.Eightfold.ButruilleNK.Flag
