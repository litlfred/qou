import QOU.Transcendental.MassTheory.BindingRecurrenceSpectralReal.LambdaSumEqTau

/-!
# The real roots of the depth-2 binding kernel (transcendental boundary)

The ℝ instance of `QOU.MassTheory.BindingRecurrenceSpectral`, moved behind the
boundary under the owner ruling of 2026-11-27 (bean `qou-dk7p`). The algebraic
file carries a root `λ` of `x² − τx + 1` as a parameter; here the roots are
written with `Real.sqrt`,

  `lambdaPlus τ = (τ + √(τ²−4))/2`, `lambdaMinus τ = (τ − √(τ²−4))/2`,

and shown to be the dominant root and its partner, so every algebraic theorem
applies to them.

LaTeX label: `prop:binding-recurrence-extensive`.

## References
- [leitner2026] §mass-theory/binding-genfun-qdifference

The earlier steps of this file are a chain of modules under `BindingRecurrenceSpectralReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 binding_extensive_at_substrate_lambdaPlus
-/

namespace QOU.Mass

/-- `binding_extensive_at_substrate` at the explicit real root. -/
theorem binding_extensive_at_substrate_lambdaPlus {q : ℝ} (hq : 0 < q) :
    1 < lambdaPlus (tauAnchor q) :=
  binding_extensive_at_substrate hq (lambdaPlus_dominant _)

end QOU.Mass
