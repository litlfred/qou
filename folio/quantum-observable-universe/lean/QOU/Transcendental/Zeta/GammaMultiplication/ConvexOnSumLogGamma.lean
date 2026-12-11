import QOU.Transcendental.Zeta.GammaMultiplication.ConvexOnLogGammaAffine
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 5 of 10: `convexOn_sum_log_Gamma`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 convexOn_sum_log_Gamma
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- `x ↦ ∑_{k<m} log Γ((x+k)/n)` is convex on `x > 0`. -/
theorem convexOn_sum_log_Gamma (n : ℕ) (hn : 0 < n) (m : ℕ) :
    ConvexOn ℝ (Ioi 0) fun x : ℝ => ∑ k ∈ range m, Real.log (Real.Gamma ((x + k) / n)) := by
  induction m with
  | zero => simpa using convexOn_const (0 : ℝ) (convex_Ioi (0 : ℝ))
  | succ m ih =>
    simp_rw [sum_range_succ]; exact ih.add (convexOn_log_Gamma_affine n hn m)

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
