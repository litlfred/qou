import QOU.Transcendental.LiftingDescent.AnalyticChenKZODE.IsFundSolNormLeExp

/-!
# `AnalyticChenKZODE`, step 6 of 12: `norm_isFundSol_step_truncation_le`

Split from `QOU.Transcendental.LiftingDescent.AnalyticChenKZODE` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AnalyticChenKZODE.lean`.

Archimedean step: T3 norm_isFundSol_step_truncation_le
-/

set_option autoImplicit false
open Matrix Set Filter Topology
open QOU.Torsion.ChenMultiplicativeIntegralBridge
namespace QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
section PicardAndGronwall
variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormOneClass A]

/-- Local single-step `O(1/N²)` truncation bound for `U' = X U` on `[k/N, (k+1)/N]`. -/
theorem norm_isFundSol_step_truncation_le {X U : ℝ → A} (hXc : ContinuousOn X (Icc 0 1))
    (hU : IsLinearFundSol X U) {M : ℝ} (hM0 : 0 ≤ M) (hX : ∀ t ∈ Icc (0 : ℝ) 1, ‖X t‖ ≤ M)
    {N k : ℕ} (hk : k < N) :
    ‖U (meshPt N (k + 1)) -
        (1 + ∫ s in (meshPt N k)..(meshPt N (k + 1)), X s) * U (meshPt N k)‖ ≤
      M ^ 2 * Real.exp M / (N : ℝ) ^ 2 := by
  have hNpos : (0 : ℝ) < N := Nat.cast_pos.mpr (Nat.zero_lt_of_lt hk)
  set a := meshPt N k
  set b := meshPt N (k + 1)
  have hab_eq : b - a = 1 / (N : ℝ) := by
    simp only [a, b, meshPt]; push_cast; ring
  have hab : a ≤ b := by
    have hba : (0 : ℝ) ≤ b - a := by rw [hab_eq]; positivity
    linarith
  have ha0 : 0 ≤ a := by simp only [a, meshPt]; positivity
  have hb1 : b ≤ 1 := by
    simp only [b, meshPt]
    rw [div_le_one hNpos]
    exact_mod_cast Nat.succ_le_of_lt hk
  have hsub : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc ha0 hb1
  have hXUc : ContinuousOn (fun s => X s * U s) (Icc a b) :=
    (hXc.mono hsub).mul (hU.continuousOn.mono hsub)
  have hftc : ∫ s in a..b, X s * U s = U b - U a := by
    refine intervalIntegral.integral_eq_sub_of_hasDeriv_right ?_ ?_
      (hXUc.intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hab)
    · rw [uIcc_of_le hab]; exact hU.continuousOn.mono hsub
    · intro x hx
      rw [min_eq_left hab, max_eq_right hab] at hx
      have hx01 : x ∈ Ico (0 : ℝ) 1 := ⟨ha0.trans hx.1.le, hx.2.trans_le hb1⟩
      exact (hasDerivWithinAt_Ici_of_Icc_zero_one hx01 (hU.2 x (Ico_subset_Icc_self hx01))).mono
        Ioi_subset_Ici_self
  let R_Ua : A →L[ℝ] A := (ContinuousLinearMap.mul ℝ A).flip (U a)
  have hR : (∫ s in a..b, X s) * U a = ∫ s in a..b, X s * U a := by
    have := (R_Ua.intervalIntegral_comp_comm
      ((hXc.mono hsub).intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hab)).symm
    simpa [R_Ua] using this
  have hdiff_eq :
      U b - (1 + ∫ s in a..b, X s) * U a = ∫ s in a..b, X s * (U s - U a) := by
    rw [add_mul, one_mul, hR]
    have hsub_eq : U b - (U a + ∫ s in a..b, X s * U a) =
        (∫ s in a..b, X s * U s) - ∫ s in a..b, X s * U a := by
      rw [hftc]; abel
    rw [hsub_eq, ← intervalIntegral.integral_sub (f := fun s => X s * U s) (g := fun s => X s * U a)
      (hXUc.intervalIntegrable_of_Icc (μ := MeasureTheory.volume) hab)
      (((hXc.mono hsub).mul continuousOn_const).intervalIntegrable_of_Icc
        (μ := MeasureTheory.volume) hab)]
    congr 1; funext s; rw [mul_sub]
  rw [hdiff_eq]
  have hUbound : ∀ s ∈ Icc (0 : ℝ) 1, ‖X s * U s‖ ≤ M * Real.exp M := by
    intro s hs
    calc ‖X s * U s‖ ≤ ‖X s‖ * ‖U s‖ := norm_mul_le _ _
      _ ≤ M * Real.exp (M * s) := mul_le_mul (hX s hs) (isFundSol_norm_le_exp hU hX hs)
          (norm_nonneg _) hM0
      _ ≤ M * Real.exp M := by
          gcongr
          calc M * s ≤ M * 1 := mul_le_mul_of_nonneg_left hs.2 hM0
            _ = M := mul_one M
  have hmvt : ∀ s ∈ Icc a b, ‖U s - U a‖ ≤ M * Real.exp M / (N : ℝ) := by
    intro s hs
    have h1 := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
      (𝕜 := ℝ) (s := Icc (0 : ℝ) 1) (f := U) (f' := fun r => X r * U r)
      hU.2 hUbound (convex_Icc 0 1) (hsub ⟨le_rfl, hab⟩) (hsub hs)
    rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr hs.1)] at h1
    have hsb : s - a ≤ 1 / (N : ℝ) := by linarith [hs.2, hab_eq]
    calc ‖U s - U a‖ ≤ M * Real.exp M * (s - a) := h1
      _ ≤ M * Real.exp M * (1 / (N : ℝ)) := mul_le_mul_of_nonneg_left hsb (by positivity)
      _ = M * Real.exp M / (N : ℝ) := by ring
  have hint_bound : ∀ s ∈ uIoc a b, ‖X s * (U s - U a)‖ ≤ M ^ 2 * Real.exp M / (N : ℝ) := by
    intro s hs
    rw [uIoc_of_le hab] at hs
    have hsab : s ∈ Icc a b := ⟨hs.1.le, hs.2⟩
    calc ‖X s * (U s - U a)‖ ≤ ‖X s‖ * ‖U s - U a‖ := norm_mul_le _ _
      _ ≤ M * (M * Real.exp M / (N : ℝ)) :=
          mul_le_mul (hX s (hsub hsab)) (hmvt s hsab) (norm_nonneg _) hM0
      _ = M ^ 2 * Real.exp M / (N : ℝ) := by ring
  calc ‖∫ s in a..b, X s * (U s - U a)‖
      ≤ (M ^ 2 * Real.exp M / (N : ℝ)) * |b - a| :=
        intervalIntegral.norm_integral_le_of_norm_le_const hint_bound
    _ = (M ^ 2 * Real.exp M / (N : ℝ)) * (1 / (N : ℝ)) := by
        rw [hab_eq, abs_of_pos (by positivity)]
    _ = M ^ 2 * Real.exp M / (N : ℝ) ^ 2 := by ring

end PicardAndGronwall
end QOU.Transcendental.LiftingDescent.AnalyticChenKZODE
