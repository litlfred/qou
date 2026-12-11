import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.EqSumE

/-!
# `KhesinHelicityR3`, step 4 of 25: `dForm_of_differentiableAt`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T3 dForm_of_differentiableAt
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- The exterior derivative of the 1-form `z ↦ B z ⬝ᵥ ·`, evaluated on `(u, v)`:
`dB(u, v) = ∂ᵤ(B ⬝ᵥ v) − ∂ᵥ(B ⬝ᵥ u)`. -/
noncomputable def dForm (B : E3 → E3) (y u v : E3) : ℝ :=
  fderiv ℝ (fun z => B z ⬝ᵥ v) y u - fderiv ℝ (fun z => B z ⬝ᵥ u) y v

/-- The curl, as the vector representing the 2-form `dB`:
`curl B = (dB(e₁,e₂), dB(e₂,e₀), dB(e₀,e₁))`. -/
noncomputable def curl (B : E3 → E3) (y : E3) : E3 :=
  ![dForm B y (e 1) (e 2), dForm B y (e 2) (e 0), dForm B y (e 0) (e 1)]

theorem dForm_of_differentiableAt {B : E3 → E3} {y : E3} (hB : DifferentiableAt ℝ B y)
    (u v : E3) : dForm B y u v = fderiv ℝ B y u ⬝ᵥ v - fderiv ℝ B y v ⬝ᵥ u := by
  unfold dForm
  rw [fderiv_dot_apply hB (differentiableAt_const v), fderiv_dot_apply hB (differentiableAt_const u)]
  simp

end QOU.FluidDynamics.KhesinHelicityR3
