import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.SignedIntegralDet
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityComp

/-!
# The integral over a straight simplex as a signed integral

Archimedean step: T3 integral_straightPt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Filter Topology
open QOU.Core.CornerSimplex QOU.Core.StraightPoint QOU.HyperbolicVolume MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Archimedean.HyperbolicVolume

variable {u : (Fin 3 → ℝ) → SL2C}

/-- **The integral of the pulled back density** over a straight simplex is minus the integral of the density with the sign of the simplex. The first vertex
may be ideal. -/
theorem integral_straightPt {v : Fin 4 → Fin 3 → ℝ} (hr : ∀ q ∈ corner ℝ 3 \ {0}, 0 < rad v q) {β : (Fin 3 → ℝ) → SL2C} {U : Set (Fin 3 → ℝ)}
    (h : IsSheet u U β) (hU : ∀ q ∈ corner ℝ 3 \ {0}, straightPt v q ∈ U) {κ : (Fin 3 → ℝ) → ℂ} (hκ : ∀ q ∈ corner ℝ 3 \ {0}, κ (straightPt v q) = density β (straightPt v q)) :
    ∫ q in corner ℝ 3, density (fun q => β (straightPt v q)) q =
      -∫ p in upperHalfSpace, (deg Hyperbolic.volForm (hermVec ∘ v) (hermVec p) : ℂ) * κ p := by
  have hae : corner ℝ 3 =ᵐ[volume] (corner ℝ 3 \ {0} : Set (Fin 3 → ℝ)) := (diff_null_ae_eq_self (measure_singleton _)).symm
  rw [← (integral_det_straightPt hr κ).2, setIntegral_congr_set hae, setIntegral_congr_set hae]
  refine setIntegral_congr_fun ((isCompact_corner 3).isClosed.measurableSet.diff (measurableSet_singleton 0)) fun q hq => ?_
  obtain ⟨L, hL, -⟩ := det_straightPt (hr q hq)
  have hb : ∀ i j, DifferentiableAt ℝ (fun p => β p i j) (straightPt v q) := fun i j =>
    ((h.smooth i j).contDiffAt (h.isOpen.mem_nhds (hU q hq))).differentiableAt (by norm_num)
  simp only [hκ q hq, hL.fderiv]
  exact density_of_comp 1 hL hb (fun i j => (hb i j).comp q hL.differentiableAt) (Eventually.of_forall fun q => (one_mul _).symm)

end QOU.HyperbolicVolume.Neumann
