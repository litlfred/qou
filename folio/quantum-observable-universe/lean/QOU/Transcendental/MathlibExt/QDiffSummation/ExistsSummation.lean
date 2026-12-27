import QOU.Transcendental.MathlibExt.QDiffSummation.ExistsTriangular
import QOU.Transcendental.MathlibExt.QDiffSummation.PoleBoundOf
import QOU.Transcendental.MathlibExt.QDiffSummation.CouplingDifferentiable
import QOU.Transcendental.MathlibExt.QDiffSummation.ExistsTheta

/-!
# Existence of the summation

Archimedean step: T2 exists_summation
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Finset MathlibExt.QBorelLevel

variable {k : ℕ} {V : Fin k → Type*} [∀ i, NormedAddCommGroup (V i)] [∀ i, NormedSpace ℂ (V i)]
  [∀ i, CompleteSpace (V i)]

theorem exists_summation {q c : ℂ} (hq : 1 < ‖q‖) (hc : c ≠ 0) {μ : Fin k → ℤ} (hμ : StrictMono μ)
    (A : ∀ i, (V i →L[ℂ] V i)ˣ)
    (hA : ∀ i j, i < j → ∀ n : ℤ, IsUnit (q ^ n • (1 : (V j →L[ℂ] V i) →L[ℂ] (V j →L[ℂ] V i)) -
      conjOp (scaled hc μ A i) (scaled hc μ A j)))
    (U : ∀ i l, ℂ → V l →L[ℂ] V i) (hU : ∀ i l, i < l → DifferentiableOn ℂ (U i l) {0}ᶜ) :
    ∃ F : ∀ i j, ℂ → V j →L[ℂ] V i, IsSummation q c μ A U F := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  obtain ⟨Θ, hΘ, hΘq, hΘ0, hΘ1⟩ := exists_theta hq hc
  have key := fun j => exists_triangular hq j (E := fun i => V j →L[ℂ] V i)
    (fun i => conjOp (scaled hc μ A i) (scaled hc μ A j)) (fun i hi => hA i j hi)
    (fun i l => coupling c Θ μ A U j i l)
    (fun i l hil g hg => differentiableOn_coupling hΘ hμ A j hil (hU i l hil) hg)
    (Function.update (fun i _ => 0) j fun _ => ContinuousLinearMap.id ℂ (V j)) (fun i => by
      rcases eq_or_ne i j with rfl | h
      · rw [Function.update_self]; exact differentiableOn_const _
      · rw [Function.update_of_ne h]; exact differentiableOn_const _)
  choose G hG hG0 hGe using key
  have hjj : ∀ j z, G j j z = ContinuousLinearMap.id ℂ (V j) := fun j z => by
    rw [hG0 j j (lt_irrefl j), Function.update_self]
  have hlow : ∀ i j, j < i → ∀ z, G j i z = 0 := fun i j h z => by
    rw [hG0 j i h.not_gt, Function.update_of_ne h.ne']
  refine ⟨fun i j z => Θ z ^ (-(μ j - μ i)) • G j i z, fun i z => ?_, fun i j h z => ?_,
    fun i j h => poleBound_of_holomorphic hq0 hc _ (hG j i) hΘ hΘ0 hΘ1, fun z hz ho i j => ?_⟩
  · rw [sub_self, neg_zero, zpow_zero, one_smul, hjj]
  · rw [hlow i j h, smul_zero]
  · have hqz : OffSpiral q c (q * z) := fun n hn => ho (n - 1) (by
      rw [zpow_sub_one₀ hq0]; field_simp; linear_combination hn)
    have hθ := hΘ0 z hz ho
    have hθ' := hΘ0 _ (mul_ne_zero hq0 hz) hqz
    have hcancel : ∀ {W : Type _} [AddCommGroup W] [Module ℂ W] (d : ℤ) {t : ℂ} (_ : t ≠ 0)
        (X : W), t ^ d • t ^ (-d) • X = X := fun d t ht X => by
      rw [smul_smul, ← zpow_add₀ ht, add_neg_cancel, zpow_zero, one_smul]
    rcases lt_trichotomy i j with h | rfl | h
    · refine (gauge_iff hc μ A U Θ i j hz hθ _ fun l => Θ z ^ (-(μ j - μ l)) • G j l z).1 ?_
      rw [← hΘq z hz, hcancel _ hθ', hcancel _ hθ, hGe j i h z hz]
      congr 1
      exact sum_congr rfl fun l _ => by rw [hcancel _ hθ]
    · rw [sum_eq_zero fun l hl => by rw [hlow l i (mem_Ioi.1 hl), smul_zero,
        ContinuousLinearMap.comp_zero]]
      simp only [sub_self, neg_zero, zpow_zero, one_smul, hjj, add_zero]
      rw [ContinuousLinearMap.id_comp, ContinuousLinearMap.comp_id]
    · rw [sum_eq_zero fun l hl => by rw [hlow l j (h.trans (mem_Ioi.1 hl)), smul_zero,
        ContinuousLinearMap.comp_zero], hlow i j h, hlow i j h]
      simp only [smul_zero, ContinuousLinearMap.zero_comp, ContinuousLinearMap.comp_zero, add_zero]

end MathlibExt.QDiffSummation
