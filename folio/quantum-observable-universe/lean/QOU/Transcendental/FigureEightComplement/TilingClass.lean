import QOU.MassTheory.TriangulationBlochClass
import QOU.Transcendental.MassTheory.NahmRegulator.RegulatorMkGen
import QOU.Transcendental.MassTheory.BlochWignerFiveTermInstance
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.SumOverTiling

/-!
# The regulator of the Bloch class of an ideal tiling is the volume

Let finitely many ideal tetrahedra tile the quotient of `ℍ³` by a countable group `Γ`. The sum of the classes of their shapes is an element of the pre-Bloch group
of `ℂ`, and the Bloch–Wigner regulator takes it to the volume of `ℍ³/Γ` (`regulator_shapeClass`).

Archimedean step: T3 regulator_shapeClass
-/

set_option autoImplicit false

namespace QOU.Archimedean.ThurstonVolumeAdditivity

open QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.NahmRegulator QOU.Archimedean.HyperbolicManifoldVolume

/-- **The regulator of the Bloch class of an ideal tiling is the volume of the quotient.** -/
theorem regulator_shapeClass {Γ : Subgroup SL2C} [Countable Γ] {ι : Type*} [Fintype ι] (T : IdealTiling Γ ι) :
    quotientVolume Γ = ENNReal.ofReal (regulator (shapeClass T.shape)) := by
  rw [quotientVolume_eq_sum_D Γ T, shapeClass, map_sum]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  have hi := T.shape_im_pos i
  rw [cls, regulator_mk_gen (fun e => by rw [e] at hi; simp at hi) (fun e => by rw [e] at hi; simp at hi),
    QOU.Archimedean.FiveTermProof.blochD_eq_lob hi]

end QOU.Archimedean.ThurstonVolumeAdditivity
