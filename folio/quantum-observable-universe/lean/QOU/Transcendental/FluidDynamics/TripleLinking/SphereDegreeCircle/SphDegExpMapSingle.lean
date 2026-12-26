import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.ContDiffExpMap
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.IntegralCubeSplit
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.PDerExpMap
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.Perp
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle.VolPullCyc

/-!
# The degree of a map that commutes with a map into the 2-sphere: `sphDeg_expMap_single`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeCircle`.

Archimedean step: T2 `sphDeg_expMap_single`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ}

lemma sphDeg_expMap_single (h : SphMap G p) (i : Fin 3) : sphDeg (expMap (Pi.single i 1) G) = 2 * p i := by
  set a : Fin 3 → ℤ := Pi.single i 1 with ha
  have hθ : ∀ s y, linAng a (i.insertNth s y) = 2 * π * s := fun s y => by
    simp only [linAng, Fin.sum_univ_succAbove _ i, ha]; simp
  have a1 : a (i + 1) = 0 := by rw [ha, Pi.single_eq_of_ne]; fin_cases i <;> decide
  have a2 : a (i + 2) = 0 := by rw [ha, Pi.single_eq_of_ne]; fin_cases i <;> decide
  have a0 : a i = 1 := by rw [ha, Pi.single_eq_same]
  have pt : ∀ x, volPull (expMap a G) x = 2 * π * sin (linAng a x) ^ 2 * vol3 (G x) (pDer G (i + 1) x) (pDer G (i + 2) x) := fun x => by
    obtain ⟨n, hp⟩ := h.perp x
    rw [volPull_cyc _ i]
    simp only [logL, pDer_expMap h, a0, a1, a2, Int.cast_zero, Int.cast_one, mul_zero, mul_one, zero_smul, zero_add]
    exact vol3_circ (cos_sq_add_sin_sq _) (h.im x) (hp i).1 (hp _).1 (hp _).1 n (hp i).2 (hp _).2 (hp _).2
  have hs : ∫ s in Icc (0 : ℝ) 1, 2 * π * sin (2 * π * s) ^ 2 = π := by
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le zero_le_one, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_comp_mul_left (fun t => sin t ^ 2) (by positivity), integral_sin_sq]
    simp
    field_simp
  rw [sphDeg, integral_cube_split (continuous_volPull (contDiff_expMap a h.smooth)) i]
  simp only [pt, hθ, integral_const_mul]
  have := h.slice i
  simp only [sliceInt] at this
  simp only [this]
  rw [integral_mul_const, hs]
  field_simp; ring

end QOU.TripleLinking
