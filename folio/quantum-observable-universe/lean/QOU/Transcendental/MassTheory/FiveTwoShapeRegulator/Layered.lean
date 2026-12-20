import QOU.Transcendental.MassTheory.FiveTwoShapeRegulator
import QOU.MassTheory.FiveTwoTriangulationComparison

/-!
# The layered `5₂` class has regulator `VOL_5_2`

`FiveTwoShapeBloch.three_smul_fiveTwoClass_eq` proves `3·(3[y]) = 3·(2[θ] + 2[ε])` in
`P(F)`, so the two triangulation classes of `S³ ∖ 5₂` differ at most by `3`-torsion.
`ℝ` has no torsion, so the Bloch–Wigner regulator takes the same value on both, and
`regulator_fiveTwoClass` (`D(3[y]) = VOL_5_2`) carries over to the layered
four-tetrahedron class: `D(2[θ] + 2[ε]) = VOL_5_2`.

Archimedean step: T1 regulator_layeredClass
-/

namespace QOU.Archimedean.FiveTwoShapeRegulator

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.TriangulationBlochClass
  QOU.Archimedean.FiveTwoShapeBloch QOU.Archimedean.NahmRegulator QOU.Knot.FiveTwoVolume

noncomputable section

/-- **`D(2[θ] + 2[ε]) = VOL_5_2`** for the layered class at the `5₂` shape. -/
theorem regulator_layeredClass :
    regulator (layeredClass (fiveTwoShape ^ 2 - fiveTwoShape + 1)) = VOL_5_2 := by
  have h3 := congrArg regulator (three_smul_fiveTwoClass_eq fiveTwoShape_cubic)
  rw [map_zsmul, map_zsmul, regulator_fiveTwoClass, zsmul_eq_mul, zsmul_eq_mul] at h3
  have : (3 : ℝ) ≠ 0 := by norm_num
  exact (mul_left_cancel₀ (by exact_mod_cast this) h3).symm

end

end QOU.Archimedean.FiveTwoShapeRegulator

#print axioms QOU.Archimedean.FiveTwoShapeRegulator.regulator_layeredClass
