import BraidKnotOctonion.terms_2_6_higher_operations
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# Archimedean `ℝ` / `ℂ` Specialization of `terms_2_6_higher_operations`

Supplies the concrete analytic instantiation of `QOU.BraidKnot.Terms26HigherOperations`
at `ζ_ℓ = exp(2πi/ℓ)`, `Filter.Tendsto · atTop (𝓝 ·)`, Cauchy circle-integral residue
`(2πi)⁻¹ ∮_{|z - ζ| = ε} F`, and `HasSum`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/terms-2-6-higher-operations
-- Ref: [habiro2004] Habiro, "A unified Witten-Reshetikhin-Turaev invariant for integral homology spheres"

Archimedean step: T3 `norm_cyclotomicRoot`. The remaining 4 statement(s) of this file are one per module in the `terms_2_6_higher_operationsReal/` chain; import `QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal.NotConjOfDivergentReal` for all of them.

-/

namespace QOU.BraidKnot

open Filter Topology

/-- The primitive `ℓ`-th root of unity `ζ_ℓ = exp(2πi/ℓ)`. -/
noncomputable def cyclotomicRoot (ℓ : ℕ) : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / ℓ)

/-- `r` is the residue of `F` at `ζ`: for every sufficiently small `ε > 0`,
`(2πi)⁻¹ ∮_{|z − ζ| = ε} F z dz = r`. No simple-pole assumption. -/
def IsResidueAt (F : ℂ → ℂ) (ζ r : ℂ) : Prop :=
  ∀ᶠ ε in 𝓝[>] (0 : ℝ), (2 * Real.pi * Complex.I)⁻¹ * (∮ z in C(ζ, ε), F z) = r

/-- `‖ζ_ℓ‖ = 1`. -/
theorem norm_cyclotomicRoot (ℓ : ℕ) : ‖cyclotomicRoot ℓ‖ = 1 := by
  unfold cyclotomicRoot
  have h : (2 * Real.pi * Complex.I / ℓ : ℂ) = ((2 * Real.pi / ℓ : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [h, Complex.norm_exp_ofReal_mul_I]


end QOU.BraidKnot
