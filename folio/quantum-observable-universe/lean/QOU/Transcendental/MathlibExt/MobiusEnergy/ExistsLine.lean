import QOU.Transcendental.MathlibExt.MobiusEnergy.Defs
import Mathlib.Analysis.SpecialFunctions.NonIntegrable
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MathlibExt.MobiusEnergy.LoopDefs

/-!
# The Möbius energy of a rectifiable loop: `exists_line`

Archimedean step: T3 `exists_line`

-- Ref: [bryson-freedman-he-wang1993] Theorem A
-/

open Filter Set Topology MeasureTheory
open scoped RealInnerProductSpace ENNReal

namespace MobiusEnergy

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A curve on a line that leaves every ball at both ends and passes its points in order covers the line. -/
theorem exists_line {V : ℝ → E} {a b : ℝ} (hab : a < b) (hV : ContinuousOn V (Ioo a b))
    (hl : Tendsto (fun s => ‖V s‖) (𝓝[>] a) atTop) (hr : Tendsto (fun s => ‖V s‖) (𝓝[<] b) atTop)
    (hw : ∀ x ∈ Ioo a b, ∀ y ∈ Ioo a b, ∀ z ∈ Ioo a b, x ≤ y → y ≤ z → Wbtw ℝ (V x) (V y) (V z)) :
    ∃ (m w : E) (r : ℝ → ℝ), ‖w‖ = 1 ∧ (∀ s ∈ Ioo a b, V s = m + r s • w) ∧ r '' Ioo a b = univ := by
  haveI : NeBot (𝓝[<] b) := nhdsLT_neBot _
  haveI : NeBot (𝓝[>] a) := nhdsGT_neBot _
  set m := (a + b) / 2 with hm
  have hmm : m ∈ Ioo a b := ⟨by linarith, by linarith⟩
  have hgr (R : ℝ) : ∃ s ∈ Ioo m b, R < ‖V s - V m‖ := by
    obtain ⟨s, h1, h2⟩ := ((hr.eventually_gt_atTop (R + ‖V m‖)).and (Ioo_mem_nhdsLT hmm.2)).exists
    exact ⟨s, h2, by linarith [norm_sub_norm_le (V s) (V m)]⟩
  have hgl (R : ℝ) : ∃ s ∈ Ioo a m, R < ‖V s - V m‖ := by
    obtain ⟨s, h1, h2⟩ := ((hl.eventually_gt_atTop (R + ‖V m‖)).and (Ioo_mem_nhdsGT hmm.1)).exists
    exact ⟨s, h2, by linarith [norm_sub_norm_le (V s) (V m)]⟩
  obtain ⟨q, hq, hq0⟩ := hgr 0
  have hqI : q ∈ Ioo a b := ⟨hmm.1.trans hq.1, hq.2⟩
  set w := ‖V q - V m‖⁻¹ • (V q - V m) with hwd
  have hw1 : ‖w‖ = 1 := by rw [hwd, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hq0.ne']
  have key {v : E} (hv : SameRay ℝ v (V q - V m)) : v = ‖v‖ • w := by
    rw [hwd, smul_comm, hv.norm_smul_eq, inv_smul_smul₀ hq0.ne']
  have hR (s : ℝ) (hs : s ∈ Ioo a b) (hms : m ≤ s) : V s - V m = ‖V s - V m‖ • w := by
    refine key ?_
    rcases le_total s q with h | h
    · exact (hw m hmm s hs q hqI hms h).sameRay_vsub_left
    · exact (hw m hmm q hqI s hs hq.1.le h).sameRay_vsub_left.symm
  have hL (s : ℝ) (hs : s ∈ Ioo a b) (hms : s ≤ m) : V s - V m = (-‖V s - V m‖) • w := by
    have h1 : V m - V s = ‖V m - V s‖ • w := key (hw s hs m hmm q hqI hms hq.1.le).sameRay_vsub
    rw [neg_smul, norm_sub_rev, ← h1, neg_sub]
  have hin (s : ℝ) (x : ℝ) (e : V s - V m = x • w) : ⟪V s - V m, w⟫ = x := by
    rw [e, inner_smul_left, real_inner_self_eq_norm_sq, hw1]; simp
  refine ⟨V m, w, fun s => ⟪V s - V m, w⟫, hw1, fun s hs => ?_, eq_univ_of_forall fun R => ?_⟩
  · change V s = V m + ⟪V s - V m, w⟫ • w
    rcases le_total m s with h | h
    · rw [hin s _ (hR s hs h), ← hR s hs h, add_sub_cancel]
    · rw [hin s _ (hL s hs h), ← hL s hs h, add_sub_cancel]
  · obtain ⟨s₁, h1, h1'⟩ := hgl |R|
    obtain ⟨s₂, h2, h2'⟩ := hgr |R|
    have i1 : s₁ ∈ Ioo a b := ⟨h1.1, h1.2.trans hmm.2⟩
    have i2 : s₂ ∈ Ioo a b := ⟨hmm.1.trans h2.1, h2.2⟩
    have hc : ContinuousOn (fun s => ⟪V s - V m, w⟫) (Icc s₁ s₂) :=
      ((hV.mono (Icc_subset_Ioo i1.1 i2.2)).sub continuousOn_const).inner continuousOn_const
    obtain ⟨s, hs, e⟩ := intermediate_value_Icc (h1.2.trans h2.1).le hc (show R ∈ Icc _ _ from by
      rw [hin s₁ _ (hL s₁ i1 h1.2.le), hin s₂ _ (hR s₂ i2 h2.1.le)]
      exact ⟨by linarith [neg_abs_le R], by linarith [le_abs_self R]⟩)
    exact ⟨s, Icc_subset_Ioo i1.1 i2.2 hs, e⟩

end MobiusEnergy
