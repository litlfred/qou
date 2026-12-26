import QOU.Transcendental.MassTheory.HyperbolicMetric.DHNonneg
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Function.JacobianOneDim
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.FDeriv.Measurable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# `HyperbolicMetric`, step 4 of 35: `dH_self`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetric` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dH_self
-/

set_option autoImplicit false

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **`dH x x = 0`** for `x ∈ H³`: the constant path at `x` is admissible and has
hyperbolic length `0` (its derivative vanishes). -/
theorem dH_self {x : E} (hx : x ∈ upperH) : dH x x = 0 := by
  refine le_antisymm ?_ (zero_le _)
  have hadm : AdmissiblePath (fun _ => x) x x :=
    { source := rfl
      target := rfl
      mem := fun _ _ => hx
      diff := fun _ _ => differentiableAt_const x }
  refine le_trans (dH_le_pathLenH hadm) ?_
  simp only [pathLenH, deriv_const', norm_zero, zero_div, ENNReal.ofReal_zero,
    lintegral_zero, le_refl]

/-! ### Symmetry `dH_comm` — DERIVED via the reverse path

The reverse path `t ↦ γ(1−t)` of an admissible `γ : x → y` is admissible from `y`
to `x`, and has the same hyperbolic length — the length equality is the antitone
one-dimensional change of variables `∫⁻_{[0,1]} F = ∫⁻_{[0,1]} F(1−·)`.  Hence
`dH` is symmetric.  No `IsNegInvariant` instance and no measurability of the
integrand are needed: the `JacobianOneDim` reflection Jacobian supplies the
change of variables for an arbitrary `u : ℝ → ℝ≥0∞`. -/


end QOU.Archimedean.HyperbolicMetric
