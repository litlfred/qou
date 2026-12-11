import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.HasDerivAtPolylogExpNeg
import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet
import QOU.Transcendental.Core.PolylogBernoulliCoeff
import QOU.Transcendental.MathlibExt.Polylog.Basic
import QOU.Transcendental.MathlibExt.Polylog.Basic.RealPolylogLeZeta
import QOU.Transcendental.MassTheory.BlochDefectJetAssembly
import QOU.Transcendental.MassTheory.BlochDefectCalculus
import QOU.Transcendental.MassTheory.BlochDefectExactJet
import QOU.Transcendental.MassTheory.BernoulliInvExpSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import QOU.Transcendental.Core.GeometricSeriesLocatedCut
import QOU.Transcendental.Core.GeometricSeriesLocatedCut.ConvergesToTsumOfAbsLeGeometric
import Mathlib.NumberTheory.Harmonic.Defs
import Mathlib.NumberTheory.LSeries.HurwitzZetaValues

/-!
# `BernoulliJet`, step 24 of 27: `tendsto_polylog_exp_neg`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 tendsto_polylog_exp_neg
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **Abel limit of `Li_s` at `1` along `e^{−x}`.** For `s ≥ 2`, `Li_s(e^{−x}) → ζ(s)` as
`x → 0⁺`. -/
theorem tendsto_polylog_exp_neg {s : ℕ} (hs : 2 ≤ s) :
    Tendsto (fun y => realPolylog s (Real.exp (-y))) (𝓝[>] 0) (𝓝 (zetaR s)) := by
  have hc : ContinuousOn (fun y => realPolylog s (Real.exp (-y))) (Ici 0) := by
    unfold realPolylog
    refine continuousOn_tsum (u := fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ) ^ s)
      (fun n => by fun_prop) (summable_one_div_succ_pow hs) (fun n y hy => ?_)
    have hy' : Real.exp (-y) ≤ 1 := by rw [Real.exp_le_one_iff]; simp at hy; linarith
    rw [Real.norm_eq_abs, abs_div, abs_pow, abs_of_pos (Real.exp_pos _),
      abs_of_pos (by positivity : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ s)]
    exact div_le_div_of_nonneg_right (pow_le_one₀ (Real.exp_pos _).le hy') (by positivity)
  have h : Tendsto (fun y => realPolylog s (Real.exp (-y))) (𝓝[>] 0)
      (𝓝 (realPolylog s (Real.exp (-0)))) :=
    ((hc 0 left_mem_Ici).mono Ioi_subset_Ici_self).tendsto
  rwa [neg_zero, Real.exp_zero, realPolylog_one_right_eq_re hs] at h

end BernoulliJet
end Polylog
