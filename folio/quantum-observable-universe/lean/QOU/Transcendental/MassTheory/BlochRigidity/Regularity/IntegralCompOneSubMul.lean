import QOU.Transcendental.MassTheory.BlochRigidity.Regularity.IntegralCompMul
import QOU.Transcendental.MassTheory.BlochRigidity.Regularity
import Mathlib.MeasureTheory.Function.Jacobian
import Mathlib.RingTheory.Complex
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Analysis.Calculus.BumpFunction.Normed
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.Deriv.Inv
import QOU.MassTheory.BlochRigidity.Algebra
import QOU.Core.RegularityAlgebra

/-!
# `Regularity`, step 3 of 9: `integral_comp_one_sub_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_comp_one_sub_mul
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity


/-- `∫ F(y) dy = ‖c‖² ∫ F(1 − c t) dt`. -/
theorem integral_comp_one_sub_mul {c : ℂ} (hc : c ≠ 0) (F : ℂ → ℝ) :
    ∫ y, F y = ∫ t, Complex.normSq c * F (1 - c * t) := by
  have h := integral_image_holo (g := fun t => 1 - c * t) (g' := fun _ => -c) MeasurableSet.univ
    (fun y _ => by simpa using ((hasDerivAt_id y).const_mul c).const_sub 1)
    (fun a _ b _ hab => mul_left_cancel₀ hc (by simpa using hab)) F
  have himg : (fun t => 1 - c * t) '' Set.univ = Set.univ := by
    apply Set.eq_univ_of_forall; intro y; exact ⟨(1 - y) / c, trivial, by field_simp; ring⟩
  rw [himg, setIntegral_univ, setIntegral_univ] at h
  simpa [Complex.normSq_neg] using h


end QOU.Archimedean.BlochRigidity
