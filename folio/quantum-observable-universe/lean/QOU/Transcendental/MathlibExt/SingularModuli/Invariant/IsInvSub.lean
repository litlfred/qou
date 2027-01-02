import Mathlib.LinearAlgebra.Matrix.FixedDetMatrices
import QOU.Transcendental.MathlibExt.SingularModuli.Theta.ThetaNe

/-!
# Invariant functions are polynomials in `j`: `IsInv.sub`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsInv.sub`
-/

set_option autoImplicit false
open Complex hiding I
open UpperHalfPlane hiding I
open Complex (I)
open Filter Topology ModularForm ModularGroup CongruenceSubgroup Polynomial
open scoped Real MatrixGroups Manifold

namespace MathlibExt.SingularModuli

noncomputable section

/-- A holomorphic function on the upper half-plane, invariant under `τ ↦ τ + 1` and
`τ ↦ -1 / τ`. -/
structure IsInv (f : ℂ → ℂ) : Prop where
  diff : ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ f τ
  add_one : ∀ τ : ℂ, 0 < τ.im → f (τ + 1) = f τ
  inv : ∀ τ : ℂ, 0 < τ.im → f (-1 / τ) = f τ

variable {f g : ℂ → ℂ}

theorem IsInv.sub (hf : IsInv f) (hg : IsInv g) : IsInv fun τ => f τ - g τ :=
  ⟨fun τ h => (hf.diff τ h).sub (hg.diff τ h), fun τ h => by rw [hf.add_one τ h, hg.add_one τ h],
    fun τ h => by rw [hf.inv τ h, hg.inv τ h]⟩

end

end MathlibExt.SingularModuli
