import QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.SegPathMem

/-!
# Conjugate monodromy gives a single-valued differentiable gauge

Let `D ⊆ E` be open and path-connected and `ω₁, ω₂` flat connection forms on `D`.  Transport of
`ωᵢ` along continuous paths is `LocalCocycle.transport (flatCocycle hD hᵢ)`
(`QOU.MathlibExt.LocalCocycleTransport`, `FlatCocycle`).  Suppose the two monodromies at a base
point `x₀` are conjugate by `c`, in the sense of `LocalCocycle.ConjMonodromy`.  Then

    g(y) = T₂(γ) · c · T₁(γ)⁻¹        (γ any path from x₀ to y)

is well defined (`LocalCocycle.gauge`), a unit at every point, and **differentiable** with

    dg(y)(v) = ω₂(y)(v) · g(y) − g(y) · ω₁(y)(v),

i.e. `ω₂ = (dg + g ω₁) g⁻¹`: the two connections are gauge equivalent by a single-valued
differentiable gauge (`hasFDerivAt_flatGauge`).  This is the uniqueness half of the
Riemann–Hilbert correspondence in the smooth category, proved from Mathlib's covering-space
theory and the corpus's flat transport; no analytic input beyond `IsFlatOn` is used.

(The algebraic upgrade, `g` rational on `Conf_n`, is Deligne's theorem and is not proved here.)

The earlier steps of this file are a chain of modules under `FlatGauge/`, one
archimedean step each (issue #12834).

Archimedean step: T3 `flatGauge_of_mem`. The remaining 3 statement(s) of this file are one per module in the `FlatGauge/` chain; import `QOU.Transcendental.MassTheory.KZHolonomy.FlatGauge.HasFDerivAtFlatGauge` for all of them.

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

/-- The gauge, as an `A`-valued function on `E` (zero off `D`). -/
noncomputable def flatGauge (z : E) : A := by
  classical
  exact if hz : z ∈ D then
    ((LocalCocycle.gauge (flatCocycle hD h₁) (flatCocycle hD h₂) x₀ c ⟨z, hz⟩).unop : A)
  else 0

variable {hD h₁ h₂ x₀ c}

theorem flatGauge_of_mem {z : E} (hz : z ∈ D) :
    flatGauge hD h₁ h₂ x₀ c z =
      ((LocalCocycle.gauge (flatCocycle hD h₁) (flatCocycle hD h₂) x₀ c ⟨z, hz⟩).unop : A) := by
  rw [flatGauge, dif_pos hz]


end KZHolonomy
