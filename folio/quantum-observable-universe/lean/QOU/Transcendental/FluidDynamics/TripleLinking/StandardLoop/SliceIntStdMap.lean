import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.IntegralStdMap

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `sliceInt_stdMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `sliceInt_stdMap`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The integral over a slice whose form is the one of `integral_stdMap`. -/
lemma sliceInt_stdMap {i j : Fin 3} {c : ℝ} (s : ℝ) (h2 : ∀ q : ℝ × ℝ, (i.insertNth s ![q.1, q.2] : E3) 2 = q.2)
    (h : ∀ {x : E3}, 0 < x 2 → x 2 < 1 → vol3 (stdMap j x) (pDer (stdMap j) (i + 1) x) (pDer (stdMap j) (i + 2) x) =
      c * (2 * π * deriv (fun u => cos (π * riseA u)) (x 2))) : sliceInt (stdMap j) i s = c * -(4 * π) := by
  rw [sliceInt, integral_square, ← integral_stdMap, ← integral_const_mul]
  have e : (Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1 : Set (ℝ × ℝ)) =ᵐ[volume] Ioo (0 : ℝ) 1 ×ˢ Ioo (0 : ℝ) 1 := by
    rw [Measure.volume_eq_prod]
    exact (Measure.set_prod_ae_eq Ioo_ae_eq_Ioc Ioo_ae_eq_Ioc).symm
  rw [setIntegral_congr_set e, setIntegral_congr_set e]
  refine setIntegral_congr_fun (measurableSet_Ioo.prod measurableSet_Ioo) fun q hq => ?_
  have := h (x := i.insertNth s ![q.1, q.2]) (by rw [h2]; exact hq.2.1) (by rw [h2]; exact hq.2.2)
  rw [h2] at this
  exact this

end QOU.TripleLinking
