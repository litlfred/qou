import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.ContDiffZeroAt
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.IsPerZeroAt
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.PDerZeroAt

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `slice_zeroAt`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `slice_zeroAt`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The restriction to a coordinate torus.** -/
lemma SphMap.slice_zeroAt {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : SphMap G p) (i : Fin 3) : SphMap (fun x => G (zeroAt i x)) (Pi.single i (p i)) := by
  refine ⟨h.smooth.comp (contDiff_zeroAt i), isPer_zeroAt h.per i, fun x => h.unit _, fun x => h.im _, fun j s => ?_⟩
  rcases eq_or_ne j i with rfl | hj
  · rw [Pi.single_eq_same, ← h.slice j 0]
    refine integral_congr_ae (Eventually.of_forall fun y => ?_)
    have e : zeroAt j (j.insertNth s y) = j.insertNth 0 y := by
      ext k
      refine Fin.succAboveCases j ?_ (fun k => ?_) k
      · simp [zeroAt]
      · simp [zeroAt, Fin.succAbove_ne]
    simp only [pDer_zeroAt h.smooth, e]
    rw [if_neg (by fin_cases j <;> decide), if_neg (by fin_cases j <;> decide)]
  · rw [Pi.single_eq_of_ne hj, Int.cast_zero, mul_zero]
    refine integral_eq_zero_of_ae (Eventually.of_forall fun y => ?_)
    simp only [pDer_zeroAt h.smooth]
    have : j + 1 = i ∨ j + 2 = i := by revert hj; revert i j; decide
    rcases this with e | e
    · rw [if_pos e]; simp [vol3]
    · rw [if_pos e]; simp [vol3]

end QOU.TripleLinking
