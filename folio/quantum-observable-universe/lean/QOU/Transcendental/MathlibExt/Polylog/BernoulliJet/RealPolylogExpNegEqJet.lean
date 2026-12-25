import QOU.Transcendental.MathlibExt.Polylog.BernoulliJet.TendstoPolylogExpNeg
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
# `BernoulliJet`, step 25 of 27: `realPolylog_exp_neg_eq_jet`

Split from `QOU.Transcendental.MathlibExt.Polylog.BernoulliJet` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `BernoulliJet.lean`, which holds step 1.

Archimedean step: T2 realPolylog_exp_neg_eq_jet
-/

set_option autoImplicit false
namespace Polylog
namespace BernoulliJet
open Real Filter Topology Set

/-! ## The expansion -/

/-- **The expansion at every weight, as an identity of functions on `(0, 2π)`.** For every
`n ≥ 0` and `0 < x < 2π`, `Li_{n+1}(e^{−x}) = J_{n+1}(x)`. -/
theorem realPolylog_exp_neg_eq_jet (n : ℕ) :
    ∀ x ∈ Ioo 0 (2 * π), realPolylog (n + 1) (Real.exp (-x)) = jet (n + 1) x := by
  have hpi : 0 < π := pi_pos
  induction n with
  | zero =>
    have e := QOU.Archimedean.BlochDefectJetAssembly.eq_zero_of_deriv_zero
      (f := fun y => realPolylog 1 (Real.exp (-y)) - jet 1 y) (f' := fun _ => 0) (b := 2 * π)
      (fun x hx => by
        have h := (hasDerivAt_polylog_exp_neg 0 hx.1).sub (hasDerivAt_jet_one hx.1 hx.2)
        rw [realPolylog_zero_exp_neg hx.1] at h
        convert h using 1; ring)
      (fun _ _ => rfl)
      (by
        have h := ((QOU.Archimedean.BlochDefectCalculus.tendsto_F2_sub_log).neg).sub
          (tendsto_tail 0)
        rw [neg_zero, sub_zero] at h
        refine h.congr' ?_
        filter_upwards [self_mem_nhdsWithin] with y (hy : 0 < y)
        have hr0 : 0 < Real.exp (-y) := Real.exp_pos _
        have hr1 : Real.exp (-y) < 1 := by rw [Real.exp_lt_one_iff]; linarith
        rw [realPolylog_one_eq (by rw [abs_of_pos hr0]; exact hr1), jet_one_eq,
          QOU.Archimedean.BlochDefectCalculus.F2]
        ring)
    intro x hx
    have := e x hx
    try simp only at this
    linarith
  | succ n ih =>
    have e := QOU.Archimedean.BlochDefectJetAssembly.eq_zero_of_deriv_zero
      (f := fun y => realPolylog (n + 2) (Real.exp (-y)) - jet (n + 2) y)
      (f' := fun y => -(realPolylog (n + 1) (Real.exp (-y)) - jet (n + 1) y)) (b := 2 * π)
      (fun x hx => by
        have h := (hasDerivAt_polylog_exp_neg (n + 1) hx.1).sub
          (hasDerivAt_jet_succ_succ n hx.1 hx.2)
        convert h using 1; ring)
      (fun x hx => by simp only [ih x hx, sub_self, neg_zero])
      (by
        have h := (tendsto_polylog_exp_neg (s := n + 2) (by omega)).sub (tendsto_jet n)
        rwa [sub_self] at h)
    intro x hx
    have := e x hx
    try simp only at this
    linarith

end BernoulliJet
end Polylog
