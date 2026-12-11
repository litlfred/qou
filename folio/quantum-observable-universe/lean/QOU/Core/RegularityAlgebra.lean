import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.MassTheory.BlochRigidity.Algebra

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.BlochRigidity.Regularity`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.BlochRigidity.Regularity`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Archimedean.BlochRigidity

theorem contDiff_normSq {n : ℕ∞} : ContDiff ℝ n (fun z : ℂ => Complex.normSq z) := by
  have hr : ContDiff ℝ n (fun z : ℂ => z.re) := Complex.reCLM.contDiff
  have hi : ContDiff ℝ n (fun z : ℂ => z.im) := Complex.imCLM.contDiff
  simpa [Complex.normSq_apply] using (hr.mul hr).add (hi.mul hi)

/-- Membership in `{0,1}ᶜ`. -/
theorem mem_U {z : ℂ} : z ∈ ({0, 1}ᶜ : Set ℂ) ↔ z ≠ 0 ∧ z ≠ 1 := by
  simp [Set.mem_compl_iff, Set.mem_insert_iff, not_or]

end QOU.Archimedean.BlochRigidity

