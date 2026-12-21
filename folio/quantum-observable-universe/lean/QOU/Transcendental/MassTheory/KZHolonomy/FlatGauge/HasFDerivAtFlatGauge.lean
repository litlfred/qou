import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.FlatGaugeLocal
import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.SegPathMem

/-!
# `FlatGauge`, step 4 of 4: `hasFDerivAt_flatGauge`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasFDerivAt_flatGauge
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false


namespace KZHolonomy

open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  {ω₁ ω₂ : E → E →L[ℝ] A} {ω₁' ω₂' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}
variable (hD : IsOpen D) (h₁ : IsFlatOn ω₁ ω₁' D) (h₂ : IsFlatOn ω₂ ω₂' D)
  [PathConnectedSpace D] (x₀ : D) (c : Aˣᵐᵒᵖ)
variable {hD h₁ h₂ x₀ c}


/-- **The gauge is differentiable** with `dg = ω₂ g − g ω₁`. -/
theorem hasFDerivAt_flatGauge
    (hc : LocalCocycle.ConjMonodromy (flatCocycle hD h₁) (flatCocycle hD h₂) x₀ c) (y : D) :
    HasFDerivAt (flatGauge hD h₁ h₂ x₀ c)
      ((ContinuousLinearMap.mul ℝ A).flip (flatGauge hD h₁ h₂ x₀ c y.1) ∘L ω₂ y.1 -
        (ContinuousLinearMap.mul ℝ A (flatGauge hD h₁ h₂ x₀ c y.1)) ∘L ω₁ y.1) y.1 := by
  set gy := flatGauge hD h₁ h₂ x₀ c y.1
  have hseg : ∀ t ∈ Icc (0:ℝ) 1, y.1 + t • (y.1 - y.1) ∈ D := fun _ _ => by simp [y.2]
  have d₁ := hasFDerivAt_radialTransport hD h₁ hseg
  have d₂ := hasFDerivAt_radialTransport hD h₂ hseg
  have hinv : HasFDerivAt (Ring.inverse : A → A)
      (-ContinuousLinearMap.mulLeftRight ℝ A 1 1) (radialTransport ω₁ y.1 y.1) := by
    rw [radialTransport_self_of_mem hD h₁ y]
    exact hasFDerivAt_ringInverse (𝕜 := ℝ) (1 : Aˣ) |>.congr_fderiv (by simp)
  have dinv := hinv.comp y.1 d₁
  have hprod := (d₂.mul_const' gy).mul' dinv
  have heq : (fun z => radialTransport ω₂ y.1 z * gy * Ring.inverse (radialTransport ω₁ y.1 z))
      =ᶠ[nhds y.1] flatGauge hD h₁ h₂ x₀ c := by
    filter_upwards [isOpen_ball.mem_nhds (mem_ball_self (ballRadius_pos hD y))] with z hz
    exact (flatGauge_local hc y hz).symm
  refine (hprod.congr_of_eventuallyEq heq.symm).congr_fderiv ?_
  ext v
  simp [radialTransport_self_of_mem hD h₁ y, radialTransport_self_of_mem hD h₂ y, gy]
  abel


end KZHolonomy
