import MathlibExt.LatticeWalkFrame
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.Normed.Algebra.Exponential
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt`: `isCompact_zone`. -/

set_option autoImplicit false

open MeasureTheory Real

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

/-- The Brillouin zone `[-π, π]^d`. -/
def zone (ι : Type*) [Fintype ι] : Set (ι → ℝ) := Set.pi Set.univ fun _ => Set.Icc (-π) π

theorem isCompact_zone : IsCompact (zone ι) := isCompact_univ_pi fun _ => isCompact_Icc

end LatticeWalk.Decay
