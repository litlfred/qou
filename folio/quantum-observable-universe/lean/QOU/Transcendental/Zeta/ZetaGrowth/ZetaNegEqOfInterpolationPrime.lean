import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonType
import QOU.Transcendental.Zeta.ZetaGrowth
import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# `ZetaGrowth`, step 8 of 8: `zeta_neg_eq_of_interpolation'`

Split from `QOU.Transcendental.Zeta.ZetaGrowth` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `ZetaGrowth.lean`, which holds step 1.

Archimedean step: T1 zeta_neg_eq_of_interpolation'
-/

open Complex Filter Topology MeasureTheory Set
namespace QOU.Transcendental.Zeta.ZetaGrowth
open QOU.Transcendental.Zeta.CarlsonReduction

/-- **`ζ` at the non-positive reals from its values at the negative integers, unconditionally.**
If `G` is holomorphic on `Re s > 0`, continuous on `Re s ≥ 0`, of exponential type `< π` there,
and takes the rational values `(-1)^n B_{n+1} / ((n+1) n!)` at `n ∈ ℕ`, then
`ζ(−s) = Γ(1+s) G(s)` on `Re s ≥ 0`. -/
theorem zeta_neg_eq_of_interpolation' {G : ℂ → ℂ} {σ : ℝ} (hσ : σ < Real.pi)
    (hGd : DifferentiableOn ℂ G {z | 0 < z.re}) (hGc : ContinuousOn G {z | 0 ≤ z.re})
    (hG : HasTypeOnRight G σ)
    (hval : ∀ n : ℕ, G n = ((-1 : ℚ) ^ n * bernoulli (n + 1) / ((n + 1) * n.factorial) : ℚ)) :
    ∀ s : ℂ, 0 ≤ s.re → riemannZeta (-s) = Gamma (1 + s) * G s :=
  zeta_neg_eq_of_interpolation zetaCarlsonType hσ hGd hGc hG hval

end QOU.Transcendental.Zeta.ZetaGrowth
