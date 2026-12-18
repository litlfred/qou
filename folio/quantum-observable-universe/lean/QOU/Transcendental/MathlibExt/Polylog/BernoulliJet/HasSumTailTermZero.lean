import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.TendstoTail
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
# `BernoulliJet`, step 11 of 27: `hasSum_tailTerm_zero`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 hasSum_tailTerm_zero
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-- **`T₀` is the Bernoulli generating function.** For `0 < x < 2π`,
`Σ_{m ≥ 0} ζ(−m) (−x)^m/m! = 1/(eˣ − 1) − 1/x`. -/
theorem hasSum_tailTerm_zero (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) :
    HasSum (tailTerm 0 x) (1 / (Real.exp x - 1) - 1 / x) := by
  have hB := QOU.Archimedean.BernoulliInvExpSeries.hasSum_bernoulli_inv_exp_sub_one x hx hx2
  have hinj : Function.Injective (fun i : ℕ => 2 * i) := by
    intro a b hab; simp only at hab; omega
  have hzero : ∀ n ∉ Set.range (fun i : ℕ => 2 * i), tailTerm 0 x (n + 1) = 0 := by
    intro n hn
    obtain ⟨j, rfl⟩ : Odd n := by
      rcases Nat.even_or_odd n with ⟨j, rfl⟩ | h
      · exact absurd ⟨j, by simp only; ring⟩ hn
      · exact h
    unfold tailTerm zetaNeg
    rw [bernoulli_eq_bernoulli'_of_ne_one (by omega),
      bernoulli'_eq_zero_of_odd ⟨j + 1, by ring⟩ (by omega)]
    simp
  have h1 : HasSum (fun n => tailTerm 0 x (n + 1)) (1 / (Real.exp x - 1) - 1 / x + 1 / 2) := by
    refine (hinj.hasSum_iff hzero).mp ?_
    convert hB using 1
    funext i
    exact tailTerm_zero_odd x i
  refine (hasSum_nat_add_iff' 1).mp ?_
  convert h1 using 1
  simp [tailTerm, zetaNeg, bernoulli_one]
  ring

end BernoulliJet
end Polylog
