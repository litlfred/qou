import Mathlib.NumberTheory.LSeries.HurwitzZetaValues
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Topology.Algebra.Order.Floor
import QOU.Transcendental.Zeta.CarlsonTheorem
import QOU.Transcendental.Zeta.CarlsonTheorem.Carlson
/-!
# `CarlsonReduction`, step 1 of 11: `carlsonTheorem`

Split from `QOU.Transcendental.Zeta.CarlsonReduction` so that each module carries one archimedean step
(issue #12834). The file's overview is in `CarlsonReduction.lean`.

Archimedean step: T1 carlsonTheorem
-/

namespace QOU.Transcendental.Zeta.CarlsonReduction

open Complex Filter Topology

/-- `F` has exponential type at most `τ` on the closed right half-plane `Re z ≥ 0`. -/
def HasTypeOnRight (F : ℂ → ℂ) (τ : ℝ) : Prop :=
  ∃ C : ℝ, ∀ z : ℂ, 0 ≤ z.re → ‖F z‖ ≤ C * Real.exp (τ * ‖z‖)

/-- **Carlson's theorem** (Carlson 1914; Boas, *Entire functions*, Thm 9.2.1; Titchmarsh,
*Theory of functions*, §5.81), in the special case of a type bound on the whole half-plane. -/
def CarlsonTheorem : Prop :=
  ∀ (F : ℂ → ℂ) (τ : ℝ), τ < Real.pi →
    DifferentiableOn ℂ F {z | 0 < z.re} → ContinuousOn F {z | 0 ≤ z.re} →
    HasTypeOnRight F τ → (∀ n : ℕ, F n = 0) → ∀ z : ℂ, 0 ≤ z.re → F z = 0

/-- **Carlson's theorem holds**, proved from Phragmén–Lindelöf in
`QOU.Transcendental.Zeta.CarlsonTheorem.carlson`. -/
theorem carlsonTheorem : CarlsonTheorem := fun F τ hτ hd hc ht h0 =>
  QOU.Transcendental.Zeta.CarlsonTheorem.carlson F τ hτ hd hc ht h0

end QOU.Transcendental.Zeta.CarlsonReduction
