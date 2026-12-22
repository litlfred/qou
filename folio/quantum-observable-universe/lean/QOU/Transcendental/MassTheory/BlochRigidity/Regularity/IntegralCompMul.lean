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
# `Regularity`, step 2 of 9: `integral_comp_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Regularity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_comp_mul
-/


open MeasureTheory Complex

namespace QOU.Archimedean.BlochRigidity


/-- `∫ F(y) dy = ‖x‖² ∫ F(x t) dt`. -/
theorem integral_comp_mul {x : ℂ} (hx : x ≠ 0) (F : ℂ → ℝ) :
    ∫ y, F y = ∫ t, Complex.normSq x * F (x * t) := by
  have h := integral_image_holo (g := fun t => x * t) (g' := fun _ => x) MeasurableSet.univ
    (fun y _ => by simpa using (hasDerivAt_id y).const_mul x)
    (fun a _ b _ hab => mul_left_cancel₀ hx hab) F
  have himg : (fun t => x * t) '' Set.univ = Set.univ := by
    apply Set.eq_univ_of_forall; intro y; exact ⟨y / x, trivial, by field_simp⟩
  rw [himg, setIntegral_univ, setIntegral_univ] at h
  exact h


end QOU.Archimedean.BlochRigidity
