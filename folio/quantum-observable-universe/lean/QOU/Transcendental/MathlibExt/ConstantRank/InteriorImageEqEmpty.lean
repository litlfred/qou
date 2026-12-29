import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.FDeriv.Equiv
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# The image of a map of constant rank, step 1 of 3: `interior_image_eq_empty`

The overview is in `QOU.Transcendental.MathlibExt.ConstantRank`.

Archimedean step: T3 `MathlibExt.ConstantRank.interior_image_eq_empty`
-/

namespace MathlibExt.ConstantRank

open Filter Topology Module MeasureTheory

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- A map that factors differentiably through a proper quotient has an image with empty interior. -/
theorem interior_image_eq_empty {R : Type*} [NormedAddCommGroup R] [NormedSpace ℝ R]
    [FiniteDimensional ℝ R] (hR : finrank ℝ R < finrank ℝ E) (P : E →L[ℝ] R)
    {φ : R → E} {s : Set R} (hφ : ∀ y ∈ s, DifferentiableAt ℝ φ y) :
    interior ((fun e => φ (P e)) '' (P ⁻¹' s)) = ∅ := by
  let _ : MeasurableSpace E := borel E
  have : BorelSpace E := ⟨rfl⟩
  let μ : Measure E := Measure.addHaar
  have h0 : μ ((fun e => φ (P e)) '' (P ⁻¹' s)) = 0 := by
    refine addHaar_image_eq_zero_of_det_fderivWithin_eq_zero μ
      (f' := fun e => (fderiv ℝ φ (P e)).comp P)
      (fun e he => ((hφ _ he).hasFDerivAt.comp e P.hasFDerivAt).hasFDerivWithinAt) fun e _ => ?_
    by_contra h
    have h1 : LinearMap.ker ((fderiv ℝ φ (P e)).comp P).toLinearMap = ⊥ := by
      by_contra h2
      exact h (LinearMap.det_eq_zero_iff_ker_ne_bot.mpr h2)
    have h2 : Function.Injective P := fun x y hxy => LinearMap.ker_eq_bot.mp h1 (by
      change fderiv ℝ φ (P e) (P x) = fderiv ℝ φ (P e) (P y)
      rw [hxy])
    exact absurd (LinearMap.finrank_le_finrank_of_injective (f := P.toLinearMap) h2)
      (not_le.mpr hR)
  exact (isOpen_interior.measure_eq_zero_iff μ).mp (measure_mono_null interior_subset h0)

end MathlibExt.ConstantRank
