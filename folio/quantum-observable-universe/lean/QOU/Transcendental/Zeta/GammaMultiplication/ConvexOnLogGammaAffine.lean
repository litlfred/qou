import QOU.Transcendental.Zeta.GammaMultiplication.ProdSinPiDiv
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 4 of 10: `convexOn_log_Gamma_affine`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 convexOn_log_Gamma_affine
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section
namespace GaussReal
open Real Set

/-- `x ↦ log Γ((x+k)/n)` is convex on `x > 0`. -/
theorem convexOn_log_Gamma_affine (n : ℕ) (hn : 0 < n) (k : ℕ) :
    ConvexOn ℝ (Ioi 0) fun x : ℝ => Real.log (Real.Gamma ((x + k) / n)) := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨convex_Ioi 0, fun x hx y hy a b ha hb hab => ?_⟩
  have hx' : (x + k) / n ∈ Ioi (0 : ℝ) := by
    have : (0 : ℝ) < x := hx; simp only [Set.mem_Ioi]; positivity
  have hy' : (y + k) / n ∈ Ioi (0 : ℝ) := by
    have : (0 : ℝ) < y := hy; simp only [Set.mem_Ioi]; positivity
  have := convexOn_log_Gamma.2 hx' hy' ha hb hab
  simp only [smul_eq_mul, Function.comp_apply] at this ⊢
  convert this using 3
  linear_combination (-(k : ℝ) / n) * hab

end GaussReal
end
end QOU.Transcendental.Zeta.GammaMultiplication
