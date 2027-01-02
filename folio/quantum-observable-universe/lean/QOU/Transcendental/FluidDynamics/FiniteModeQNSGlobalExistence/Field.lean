import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# The finite-mode `q`-Navier–Stokes field and its hypotheses

The Galerkin-truncated (finite-mode) right-hand side `x ↦ -ν Λ x + B(x, x)` on a real
inner product space, the hypotheses under which it produces no energy, and its smoothness.
This is the finite-mode system only, not the conjecture `conj:q-ns-wellposedness`.
-/

open Set
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteModeQNS

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The finite-mode right-hand side `x ↦ -ν Λ x + B(x, x)`. -/
def field (ν : ℝ) (Λ : E →L[ℝ] E) (B : E →L[ℝ] E →L[ℝ] E) (x : E) : E :=
  -(ν • Λ x) + B x x

/-- The hypotheses of the finite-mode system: nonnegative viscosity, positive
semidefinite dissipation, and an advection term that does no work. Self-adjointness of
`Λ` is not needed. -/
structure Hypotheses (ν : ℝ) (Λ : E →L[ℝ] E) (B : E →L[ℝ] E →L[ℝ] E) : Prop where
  nu_nonneg : 0 ≤ ν
  lam_nonneg : ∀ x, 0 ≤ ⟪Λ x, x⟫
  energy : ∀ x, ⟪B x x, x⟫ = 0

/-- The finite-mode field is `C¹` (it is a polynomial of degree two). -/
lemma contDiff_field (ν : ℝ) (Λ : E →L[ℝ] E) (B : E →L[ℝ] E →L[ℝ] E) :
    ContDiff ℝ 1 (field ν Λ B) :=
  (contDiff_const.smul Λ.contDiff).neg.add (B.contDiff.clm_apply contDiff_id)

end QOU.FluidDynamics.FiniteModeQNS
