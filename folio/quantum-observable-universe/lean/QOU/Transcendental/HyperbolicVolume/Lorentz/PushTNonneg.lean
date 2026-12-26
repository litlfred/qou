import QOU.Transcendental.HyperbolicVolume.Lorentz.PushTLe

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `pushT_nonneg`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `pushT_nonneg`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

section Push
variable {X O : ℝ × ℂ × ℝ}

theorem pushT_nonneg (hX : Causal X) (hOc : Causal O) (hO : 0 < Q O) : 0 ≤ pushT X O := by
  have hB := Bf_nonneg hX hOc
  have : Real.sqrt (disc X O) ≤ Bf X O := by
    rw [← Real.sqrt_sq hB]
    exact Real.sqrt_le_sqrt (by rw [disc]; nlinarith [hX.1])
  exact div_nonneg (by linarith) hO.le

end Push
end QOU.HyperbolicVolume
