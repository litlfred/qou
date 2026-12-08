import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DFormOfDifferentiableAt

/-!
# `KhesinHelicityR3`, step 5 of 25: `curl_eq_classical`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 curl_eq_classical
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- Sanity check: for differentiable `B`, `curl` is the classical curl
`(∂₁B₂ − ∂₂B₁, ∂₂B₀ − ∂₀B₂, ∂₀B₁ − ∂₁B₀)`, with `∂ⱼBₖ = (DB · eⱼ)ₖ`. -/
theorem curl_eq_classical {B : E3 → E3} {y : E3} (hB : DifferentiableAt ℝ B y) :
    curl B y = ![fderiv ℝ B y (e 1) 2 - fderiv ℝ B y (e 2) 1,
      fderiv ℝ B y (e 2) 0 - fderiv ℝ B y (e 0) 2,
      fderiv ℝ B y (e 0) 1 - fderiv ℝ B y (e 1) 0] := by
  ext i; fin_cases i <;>
    simp [curl, dForm_of_differentiableAt hB, dotProduct, Fin.sum_univ_three, e]

end QOU.FluidDynamics.KhesinHelicityR3
