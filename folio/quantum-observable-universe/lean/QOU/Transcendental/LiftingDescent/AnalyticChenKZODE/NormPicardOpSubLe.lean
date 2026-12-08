import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.EqOn

/-!
# `AnalyticChenKZODE`, step 4 of 12: `norm_picardOp_sub_le`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T3 norm_picardOp_sub_le
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section PicardAndGronwall
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- **Picard integral operator** `(picardOp X Φ)(t) = 1 + ∫_0^t X(s) Φ(s) ds`. -/
noncomputable def picardOp (X Φ : ℝ → A) (t : ℝ) : A :=
  1 + ∫ s in (0 : ℝ)..t, X s * Φ s

omit [CompleteSpace A] [NormOneClass A] in
/-- **Picard Cauchy contraction bound on `[0, t]`:**
    `‖picardOp X Φ₁ t - picardOp X Φ₂ t‖ ≤ M * t * B` whenever `‖X s‖ ≤ M` and `‖Φ₁ s - Φ₂ s‖ ≤ B`. -/
theorem norm_picardOp_sub_le {X Φ₁ Φ₂ : ℝ → A} {t M B : ℝ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) (hM0 : 0 ≤ M)
    (hXc : ContinuousOn X (Icc 0 1))
    (hΦ₁ : ContinuousOn Φ₁ (Icc 0 1)) (hΦ₂ : ContinuousOn Φ₂ (Icc 0 1))
    (hX : ∀ s ∈ Icc (0 : ℝ) 1, ‖X s‖ ≤ M)
    (hΦ : ∀ s ∈ Icc (0 : ℝ) t, ‖Φ₁ s - Φ₂ s‖ ≤ B) :
    ‖picardOp X Φ₁ t - picardOp X Φ₂ t‖ ≤ M * t * B := by
  have hsub : Icc (0 : ℝ) t ⊆ Icc 0 1 := Icc_subset_Icc le_rfl ht1
  have hi1 : IntervalIntegrable (fun s => X s * Φ₁ s) MeasureTheory.volume 0 t :=
    ((hXc.mono hsub).mul (hΦ₁.mono hsub)).intervalIntegrable_of_Icc ht0
  have hi2 : IntervalIntegrable (fun s => X s * Φ₂ s) MeasureTheory.volume 0 t :=
    ((hXc.mono hsub).mul (hΦ₂.mono hsub)).intervalIntegrable_of_Icc ht0
  have heq : picardOp X Φ₁ t - picardOp X Φ₂ t = ∫ s in (0 : ℝ)..t, X s * (Φ₁ s - Φ₂ s) := by
    unfold picardOp
    rw [add_sub_add_left_eq_sub, ← intervalIntegral.integral_sub hi1 hi2]
    congr 1; funext s; rw [mul_sub]
  rw [heq]
  have hbd : ∀ s ∈ uIoc (0 : ℝ) t, ‖X s * (Φ₁ s - Φ₂ s)‖ ≤ M * B := by
    intro s hs
    rw [uIoc_of_le ht0] at hs
    have hst : s ∈ Icc (0 : ℝ) t := ⟨hs.1.le, hs.2⟩
    calc ‖X s * (Φ₁ s - Φ₂ s)‖ ≤ ‖X s‖ * ‖Φ₁ s - Φ₂ s‖ := norm_mul_le _ _
      _ ≤ M * B := mul_le_mul (hX s (hsub hst)) (hΦ s hst) (norm_nonneg _) hM0
  calc ‖∫ s in (0 : ℝ)..t, X s * (Φ₁ s - Φ₂ s)‖
      ≤ (M * B) * |t - 0| := intervalIntegral.norm_integral_le_of_norm_le_const hbd
    _ = M * t * B := by rw [sub_zero, abs_of_nonneg ht0]; ring

end PicardAndGronwall
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
