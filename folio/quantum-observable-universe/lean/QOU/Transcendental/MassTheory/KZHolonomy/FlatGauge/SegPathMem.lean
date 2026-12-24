import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.RadialTransportSelfOfMem

/-!
# `FlatGauge`, step 2 of 3: `segPath_mem`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FlatGauge.lean`.

Archimedean step: T1 segPath_mem
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace KZHolonomy
open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  {ω₁ ω₂ : E → E →L[ℝ] A} {ω₁' ω₂' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}

/-- The straight segment from `y` to `z` inside `D`, when it lies in the cocycle ball of `y`. -/
noncomputable def segPath (hD : IsOpen D) (y : D) (z : E) (hz : z ∈ ball y.1 (ballRadius hD y)) :
    Path y ⟨z, ball_subset hD y hz⟩ where
  toFun t := ⟨y.1 + (t : ℝ) • (z - y.1), ball_subset hD y
    ((convex_ball y.1 _).add_smul_sub_mem (mem_ball_self (ballRadius_pos hD y)) hz t.2)⟩
  continuous_toFun := by fun_prop
  source' := by ext; simp
  target' := by ext; simp

theorem segPath_mem (hD : IsOpen D) (y : D) (z : E) (hz : z ∈ ball y.1 (ballRadius hD y))
    (t : unitInterval) : (segPath hD y z hz t).1 ∈ ball y.1 (ballRadius hD y) :=
  (convex_ball y.1 _).add_smul_sub_mem (mem_ball_self (ballRadius_pos hD y)) hz t.2

end KZHolonomy
