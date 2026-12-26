import QOU.Transcendental.MathlibExt.SmoothVectors.FderivMem

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 10 of 16: `fderiv_fderiv`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.fderiv_fderiv`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

/-- The second derivative, in terms of the product of the algebra. -/
theorem fderiv_fderiv {v : H} (hv : v ∈ smoothVectors π) (x y : A) :
    fderiv ℝ (orbit π (fderiv ℝ (orbit π v) 1 x)) 1 y =
      fderiv ℝ (fderiv ℝ (orbit π v)) 1 y x + fderiv ℝ (orbit π v) 1 (y * x) := by
  have h₀ : {x : A | IsUnit x} ∈ 𝓝 (1 : A) := (isOpen_isUnit A).mem_nhds isUnit_one
  have h₁ : HasFDerivAt (fderiv ℝ (orbit π v)) (fderiv ℝ (fderiv ℝ (orbit π v)) 1) (1 : A) :=
    (((contDiffOn_fderiv_orbit hv).contDiffAt h₀).differentiableAt (by simp)).hasFDerivAt
  have h₂ : HasFDerivAt (fun y : A => y * x) ((ContinuousLinearMap.mul ℝ A).flip x) 1 :=
    ((ContinuousLinearMap.mul ℝ A).flip x).hasFDerivAt
  have h₃ := (h₁.clm_apply h₂).congr_of_eventuallyEq ((orbit_fderiv hv x).eventuallyEq_of_mem h₀)
  rw [h₃.fderiv]
  simp [add_comm]

end MathlibExt.SmoothVectors
