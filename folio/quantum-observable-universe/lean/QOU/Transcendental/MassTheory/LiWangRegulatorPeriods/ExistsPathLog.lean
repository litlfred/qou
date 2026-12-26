import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# `LiWangRegulatorPeriods`, step 45 of 51: `exists_path_log`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 exists_path_log
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Set Real

/-- A `C¹` function on `[0,1]` without zeros has a differentiable logarithm. -/
theorem exists_path_log {L : ℝ → ℂ} (hL : ContDiffOn ℝ 1 L (Icc 0 1)) (h0 : ∀ t, L t ≠ 0) (c : ℂ) (hc :
    Complex.exp c = L 0) :
    ∃ A φ : ℝ → ℂ, Continuous A ∧ (∀ t, HasDerivAt φ (A t) t) ∧ (∀ t ∈ Icc (0:ℝ) 1, Complex.exp (φ t) =
        L t) ∧ φ 0 = c ∧
      (∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt L (L t * A t) (Icc 0 1) t) ∧ (∀ t ∈ Ioo (0:ℝ) 1,
          deriv L t / L t = A t) ∧
      ∀ t, φ t = c + ∫ s in (0:ℝ)..t, A s := by
  have h01 : (0:ℝ) ≤ 1 := zero_le_one
  have uq := uniqueDiffOn_Icc (zero_lt_one (α := ℝ))
  have ca : ContinuousOn (fun t => derivWithin L (Icc 0 1) t / L t) (Icc 0 1) :=
    (hL.continuousOn_derivWithin uq le_rfl).div hL.continuousOn fun t _ => h0 t
  set A : ℝ → ℂ := IccExtend h01 ((Icc 0 1).restrict fun t => derivWithin L (Icc 0 1) t / L t) with hA
  have cA : Continuous A := (continuousOn_iff_continuous_restrict.1 ca).Icc_extend'
  have eA : ∀ t ∈ Icc (0:ℝ) 1, A t = derivWithin L (Icc 0 1) t / L t := fun t ht => IccExtend_of_mem h01 _ ht
  have dL : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt L (L t * A t) (Icc 0 1) t := fun t ht => by
    rw [eA t ht, mul_div_cancel₀ _ (h0 t)]
    exact (hL.differentiableOn one_ne_zero t ht).hasDerivWithinAt
  let φ : ℝ → ℂ := fun t => c + ∫ s in (0:ℝ)..t, A s
  have dφ : ∀ t, HasDerivAt φ (A t) t := fun t =>
    (intervalIntegral.integral_hasDerivAt_right (cA.intervalIntegrable _ _)
        (cA.stronglyMeasurableAtFilter _ _) cA.continuousAt).const_add c
  have φ0 : φ 0 = c := by simp [φ]
  refine ⟨A, φ, cA, dφ, ?_, φ0, dL, ?_, fun t => rfl⟩
  · have hk : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt (fun t => L t * Complex.exp (-(φ t))) 0 (Icc 0 1) t :=
      fun t ht => by
      refine ((dL t ht).mul (dφ t).neg.cexp.hasDerivWithinAt).congr_deriv ?_; ring
    intro t ht
    have := (convex_Icc (0:ℝ) 1).norm_image_sub_le_of_norm_hasDerivWithin_le (C := 0) hk (fun _ _ => by simp)
      (left_mem_Icc.2 h01) ht
    rw [zero_mul, norm_le_zero_iff, sub_eq_zero, φ0, ← hc, ← Complex.exp_add, add_neg_cancel,
        Complex.exp_zero, Complex.exp_neg,
      mul_inv_eq_one₀ (Complex.exp_ne_zero _)] at this
    exact this.symm
  · intro t ht
    rw [eA t (Ioo_subset_Icc_self ht), derivWithin_of_mem_nhds (Icc_mem_nhds ht.1 ht.2)]

end QOU.MassTheory.LiWangRegulatorPeriods
