import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.CurlEqClassical

/-!
# `KhesinHelicityR3`, step 6 of 25: `dForm_eq_curl_dot_cross`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 dForm_eq_curl_dot_cross
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

theorem dForm_eq_curl_dot_cross {B : E3 → E3} {y : E3} (hB : DifferentiableAt ℝ B y)
    (u v : E3) : dForm B y u v = curl B y ⬝ᵥ (u ⨯₃ v) := by
  have hD : ∀ w : E3, fderiv ℝ B y w = ∑ k, w k • fderiv ℝ B y (e k) := fun w => by
    conv_lhs => rw [eq_sum_e w]
    simp [map_sum, map_smul]
  rw [curl_eq_classical hB, dForm_of_differentiableAt hB, hD u, hD v]
  simp [dotProduct, Fin.sum_univ_three, cross_apply]
  ring

end QOU.FluidDynamics.KhesinHelicityR3
