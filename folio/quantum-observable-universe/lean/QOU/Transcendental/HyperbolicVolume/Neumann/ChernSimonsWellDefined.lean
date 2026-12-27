import QOU.Transcendental.HyperbolicVolume.Neumann.Link.FrameIndependence
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEq
import QOU.Transcendental.HyperbolicVolume.Neumann.ChernSimonsWellDefined.IsComplexVolumeExistsSubEq

/-!
# The Chern–Simons invariant of a hyperbolic manifold is defined modulo `π²`

Archimedean step: T1 IsChernSimons.exists_sub_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

variable {Γ : Subgroup SL2C} [Countable Γ]

/-- **The Chern–Simons invariant is defined modulo `π²`.** -/
theorem IsChernSimons.exists_sub_eq (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1) (hvol : quotientVolume Γ ≠ ⊤)
    {x y : ℝ} (hx : IsChernSimons Γ x) (hy : IsChernSimons Γ y) : ∃ n : ℤ, x - y = n * Real.pi ^ 2 := by
  obtain ⟨V, hV, rfl⟩ := hx
  obtain ⟨V', hV', rfl⟩ := hy
  obtain ⟨n, hn⟩ := hV.exists_sub_eq hfree hvol hV'
  refine ⟨n, ?_⟩
  have h1 := congrArg Complex.im hn
  rw [show (n : ℂ) * ((Real.pi : ℂ) ^ 2 * Complex.I) = ((n * Real.pi ^ 2 : ℝ) : ℂ) * Complex.I by push_cast; ring, Complex.im_ofReal_mul, Complex.I_im,
    mul_one] at h1
  exact h1

end QOU.HyperbolicVolume.Neumann
