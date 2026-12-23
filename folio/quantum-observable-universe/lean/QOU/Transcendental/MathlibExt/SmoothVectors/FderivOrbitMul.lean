import QOU.Transcendental.MathlibExt.SmoothVectors.ApplyMem

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 6 of 16: `fderiv_orbit_mul`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.fderiv_orbit_mul`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

/-- The derivative of the orbit map at a unit in terms of the derivative at `1`. -/
theorem fderiv_orbit_mul {v : H} (hv : v ∈ smoothVectors π) (g : Aˣ) (x : A) :
    fderiv ℝ (orbit π v) g (g * x) = π g (fderiv ℝ (orbit π v) 1 x) := by
  have h₁ : HasFDerivAt (fun y : A => orbit π v (g * y))
      ((fderiv ℝ (orbit π v) g).comp (ContinuousLinearMap.mul ℝ A g)) 1 := by
    have h := hasFDerivAt_orbit hv g
    rw [← mul_one (g : A)] at h
    have h' := h.comp (1 : A) (ContinuousLinearMap.mul ℝ A (g : A)).hasFDerivAt
    rwa [mul_one] at h'
  have h₂ : HasFDerivAt (fun y : A => π g (orbit π v y))
      ((π g).comp (fderiv ℝ (orbit π v) 1)) 1 :=
    (π g).hasFDerivAt.comp (1 : A) (hasFDerivAt_orbit hv 1)
  have h₃ : (fun y : A => orbit π v (g * y)) =ᶠ[𝓝 1] fun y => π g (orbit π v y) := by
    filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with y ⟨k, hk⟩
    rw [← hk, ← Units.val_mul, orbit_coe, orbit_coe, map_mul]
    rfl
  exact DFunLike.congr_fun (h₁.unique (h₂.congr_of_eventuallyEq h₃)) x

end MathlibExt.SmoothVectors
