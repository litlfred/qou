import QOU.Transcendental.MathlibExt.ArnoldSphere.SphereFlow
import Mathlib.Geometry.Manifold.MFDeriv.SpecificFunctions

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A flow on a closed 3-manifold, carried to `S³`

`e : M → S³` is a homeomorphism, differentiable as a map to `ℝ⁴`. It carries every flow of a vector
field `Ξ` on `M` to a flow of the image field `de(Ξ)` (`isSphereFlow_carried`).

Archimedean step: T2 the chain rule along an integral curve
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped NNReal ENNReal RealInnerProductSpace Manifold

namespace MathlibExt.ArnoldSphere

variable {H : Type*} [TopologicalSpace H]
  {I : ModelWithCorners ℝ (EuclideanSpace ℝ (Fin 3)) H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  {ξ : Eu4 → Eu4}

/-- `g` is a flow of the vector field `Ξ` on `M`. -/
structure IsManifoldFlow (Ξ : ∀ x : M, TangentSpace I x) (g : ℝ → M → M) : Prop where
  zero : ∀ x, g 0 x = x
  deriv : ∀ x t, HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => g s x) t
    ((1 : ℝ →L[ℝ] ℝ).smulRight (Ξ (g t x)))

/-- The flow carried to `S³`. -/
def carried (e : M ≃ₜ Sph 4) (g : ℝ → M → M) (t : ℝ) (p : Sph 4) : Sph 4 := e (g t (e.symm p))

/-- A homeomorphism to `S³` carries a flow of `Ξ` to a flow of `de(Ξ)`. -/
lemma isSphereFlow_carried {e : M ≃ₜ Sph 4}
    (he : MDifferentiable I 𝓘(ℝ, Eu4) fun x => (e x : Eu4)) {Ξ : ∀ x : M, TangentSpace I x}
    (hΞ : ∀ x, ξ (e x) = mfderiv I 𝓘(ℝ, Eu4) (fun y => (e y : Eu4)) x (Ξ x))
    {g : ℝ → M → M} (hg : IsManifoldFlow Ξ g) : IsSphereFlow ξ (carried e g) where
  zero := fun p => by simp [carried, hg.zero]
  deriv := fun p t => by
    have h1 := (he (g t (e.symm p))).hasMFDerivAt.comp t (hg.deriv (e.symm p) t)
    have h2 := h1.hasFDerivAt.hasDerivAt
    have h3 : ξ (carried e g t p) = mfderiv I 𝓘(ℝ, Eu4) (fun y => (e y : Eu4))
        (g t (e.symm p)) (Ξ (g t (e.symm p))) := hΞ _
    rw [h3]
    refine h2.congr_deriv ?_
    change mfderiv I 𝓘(ℝ, Eu4) (fun y => (e y : Eu4)) (g t (e.symm p))
      ((1 : ℝ) • Ξ (g t (e.symm p))) = _
    rw [one_smul]

end MathlibExt.ArnoldSphere
