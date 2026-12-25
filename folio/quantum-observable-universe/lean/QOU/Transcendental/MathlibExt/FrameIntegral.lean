import QOU.Transcendental.MathlibExt.FrameIntegral.LintegralSnoc

/-!
# Integrals over frames in Gram–Schmidt coordinates

Consider the frames of `k` vectors in `𝕜ⁿ`, where `𝕜` is `ℝ` or `ℂ`, for which all Gram–Schmidt
coefficients are at most `c`.  The integral over these frames of a function of the lengths `r_j` of
the Gram–Schmidt vectors is at most a constant times the integral of the function over the `r_j > 0`
with the density `∏ r_j ^ (e (n - j) - 1 + e (k - 1 - j))`, where `e` is the degree of `𝕜` over `ℝ`.

* `FrameIntegral.radius`: the lengths.
* `FrameIntegral.boundedFrames`: the set of frames.
* `FrameIntegral.exists_lintegral_frame_le`: the estimate.

Archimedean step: T1 `FrameIntegral.exists_lintegral_frame_le`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

/-- **The estimate for the integral over the frames.** -/
theorem exists_lintegral_frame_le (𝕜 : Type*) [RCLike 𝕜] {n : ℕ}
    (μ : Measure (EuclideanSpace 𝕜 (Fin n))) [μ.IsAddHaarMeasure] {c : ℝ} (hc : 0 ≤ c) {k : ℕ}
    (hk : k ≤ n) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ F : (Fin k → ℝ) → ℝ≥0∞, Measurable F →
      ∫⁻ v in boundedFrames 𝕜 n k c, F (fun j => radius v j) ∂(Measure.pi fun _ => μ) ≤
        C * ∫⁻ r in Set.pi univ fun _ => Ioi 0, density (finrank ℝ 𝕜) n k r * F r := by
  induction k with
  | zero =>
    refine ⟨1, ENNReal.one_ne_top, fun F _ => ?_⟩
    have h : (Set.pi univ fun _ : Fin 0 => Ioi (0 : ℝ)) = univ := eq_univ_of_forall fun r i =>
        i.elim0
    have h' : boundedFrames 𝕜 n 0 c = univ := eq_univ_of_forall fun v j hj => by omega
    rw [h, h', Measure.restrict_univ, Measure.restrict_univ, volume_pi, pi_of_empty, pi_of_empty,
      lintegral_dirac, lintegral_dirac, density, Finset.univ_eq_empty, Finset.prod_empty, one_mul,
      one_mul]
    exact le_of_eq (congrArg F (Subsingleton.elim _ _))
  | succ k ih =>
    obtain ⟨C, hC, ih⟩ := ih (by omega)
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (show k ≤ n by omega)
    obtain ⟨C₁, hC₁, h₁⟩ := exists_lintegral_vector_le 𝕜 (k := k) (m := m) (by omega) μ
    let e := finrank ℝ 𝕜
    let I : Set (Fin k → ℝ) := Set.pi univ fun _ => Ioi 0
    have hI : MeasurableSet I := MeasurableSet.univ_pi fun _ => measurableSet_Ioi
    let I' : Set (Fin (k + 1) → ℝ) := Set.pi univ fun _ => Ioi 0
    have hI' : MeasurableSet I' := MeasurableSet.univ_pi fun _ => measurableSet_Ioi
    refine ⟨C * (C₁ * ENNReal.ofReal (c ^ e) ^ k), ENNReal.mul_ne_top hC
      (ENNReal.mul_ne_top hC₁ (ENNReal.pow_ne_top ENNReal.ofReal_ne_top)), fun F hF => ?_⟩
    let H (r : Fin k → ℝ) : ℝ≥0∞ := (∏ i, ENNReal.ofReal (r i ^ e)) *
      ∫⁻ s in Ioi (0 : ℝ), ENNReal.ofReal (s ^ (e * m - 1)) * F (Fin.snoc r s)
    have hH₁ : Measurable fun p : (Fin k → ℝ) × ℝ =>
        ENNReal.ofReal (p.2 ^ (e * m - 1)) * F (Fin.snoc p.1 p.2) :=
      (measurable_snd.pow_const _).ennreal_ofReal.mul (hF.comp (measurable_snoc k))
    have hH : Measurable H :=
      (Finset.measurable_prod _ fun i _ => ((measurable_pi_apply i).pow_const _).ennreal_ofReal).mul
        hH₁.lintegral_prod_right'
    have hS := measurableSet_boundedFrames (𝕜 := 𝕜) (n := k + m) (k := k) c
    have hS' := measurableSet_boundedFrames (𝕜 := 𝕜) (n := k + m) (k := k + 1) c
    have hR : Measurable fun v : Fin (k + 1) → EuclideanSpace 𝕜 (Fin (k + m)) =>
        F fun j => radius v j := hF.comp (measurable_pi_iff.2 fun j => measurable_radius j)
    -- the integral over the last vector
    have h₂ (w : Fin k → EuclideanSpace 𝕜 (Fin (k + m))) :
        ∫⁻ x, (boundedFrames 𝕜 (k + m) (k + 1) c).indicator (fun v => F fun j => radius v j)
          (Fin.snoc w x) ∂μ ≤ (boundedFrames 𝕜 (k + m) k c).indicator (fun w =>
            C₁ * ENNReal.ofReal (c ^ e) ^ k * H fun j => radius w j) w := by
      by_cases hw : w ∈ boundedFrames 𝕜 (k + m) k c
      · have hw₀ : ∀ i < k, 0 < radius w i := fun i hi => (hw i hi).1
        have hG : Measurable fun s : ℝ => F (Fin.snoc (fun j : Fin k => radius w j) s) :=
          hF.comp ((measurable_snoc k).comp
              (measurable_prodMk_left (x := fun j : Fin k => radius w j)))
        rw [indicator_of_mem hw]
        have h₃ := h₁ (unitVec w) (orthonormal_unitVec hw₀) (fun i => c * radius w i)
          (fun i => mul_nonneg hc (norm_nonneg _)) _ hG
        have h₄ : ∏ i : Fin k, ENNReal.ofReal ((c * radius w i) ^ e) = ENNReal.ofReal (c ^ e) ^ k *
            ∏ i : Fin k, ENNReal.ofReal (radius w i ^ e) := by
          simp only [mul_pow, ENNReal.ofReal_mul (pow_nonneg hc _)]
          rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
        rw [h₄] at h₃
        have hP : MeasurableSet {x | ∀ i, ‖⟪unitVec w i, x⟫_𝕜‖ ≤ c * radius w i} := by
          simp only [setOf_forall]
          exact MeasurableSet.iInter fun i => measurableSet_le
            (continuous_const.inner continuous_id).norm.measurable measurable_const
        rw [← lintegral_indicator hP] at h₃
        refine (lintegral_mono fun x => ?_).trans (h₃.trans_eq (by simp only [H]; ring))
        by_cases hx : (Fin.snoc w x : Fin (k + 1) → _) ∈ boundedFrames 𝕜 (k + m) (k + 1) c
        swap
        · rw [indicator_of_notMem hx]
          exact zero_le _
        rw [indicator_of_mem hx,
          indicator_of_mem (show x ∈ {x | ∀ i, ‖⟪unitVec w i, x⟫_𝕜‖ ≤ c * radius w i} from
            (snoc_mem_boundedFrames x hx).2)]
        refine le_of_eq (congrArg F (funext fun i => ?_))
        induction i using Fin.lastCases with
        | last =>
          rw [Fin.snoc_last]
          exact radius_snoc_self x hw₀
        | cast i =>
          rw [Fin.snoc_castSucc]
          exact radius_snoc_of_lt w x i.2
      · rw [indicator_of_notMem hw]
        refine (lintegral_congr fun x => ?_).trans_le (lintegral_zero (μ := μ)).le
        exact indicator_of_notMem (fun h => hw (snoc_mem_boundedFrames x h).1) _
    rw [← lintegral_indicator hS', lintegral_snoc μ k (hR.indicator hS')]
    refine (lintegral_mono h₂).trans ?_
    rw [lintegral_indicator hS]
    refine (lintegral_const_mul _ (hH.comp
      (measurable_pi_iff.2 fun j => measurable_radius j))).trans_le ?_
    refine (mul_le_mul_right (ih H hH) _).trans (le_of_eq ?_)
    have h₅ : ∫⁻ r in I', density e (k + m) (k + 1) r * F r =
        ∫⁻ r in I, density e (k + m) k r * H r := by
      have hD : Measurable fun r => density e (k + m) (k + 1) r * F r :=
        (measurable_density _ _ _).mul hF
      rw [← lintegral_indicator hI', ← lintegral_indicator hI]
      refine (lintegral_snoc volume k (hD.indicator hI')).trans (lintegral_congr fun r => ?_)
      by_cases hr : r ∈ I
      · rw [indicator_of_mem hr]
        have h₆ (s : ℝ) : I'.indicator (fun r => density e (k + m) (k + 1) r * F r)
            (Fin.snoc r s) = (Ioi (0 : ℝ)).indicator (fun s => density e (k + m) k r *
              (∏ i, ENNReal.ofReal (r i ^ e)) *
                (ENNReal.ofReal (s ^ (e * m - 1)) * F (Fin.snoc r s))) s := by
          by_cases hs : 0 < s
          · have h₇ : (Fin.snoc r s : Fin (k + 1) → ℝ) ∈ I' := fun i _ => by
              induction i using Fin.lastCases with
              | last => rwa [Fin.snoc_last]
              | cast i => rw [Fin.snoc_castSucc]; exact hr i (mem_univ i)
            rw [indicator_of_mem h₇, indicator_of_mem (show s ∈ Ioi (0 : ℝ) from hs),
              density_snoc r (fun i => (hr i (mem_univ i)).le), Nat.add_sub_cancel_left]
            ring
          · rw [indicator_of_notMem (show s ∉ Ioi (0 : ℝ) from hs), indicator_of_notMem]
            intro h
            have h₇ := h (Fin.last k) (mem_univ _)
            rw [Fin.snoc_last] at h₇
            exact hs h₇
        rw [lintegral_congr h₆, lintegral_indicator measurableSet_Ioi]
        refine (lintegral_const_mul _ (hH₁.comp (measurable_prodMk_left (x := r)))).trans ?_
        exact mul_assoc _ _ _
      · rw [indicator_of_notMem hr]
        refine (lintegral_congr fun s => ?_).trans lintegral_zero
        refine indicator_of_notMem (fun h => hr fun i _ => ?_) _
        have h₆ := h i.castSucc (mem_univ _)
        rwa [Fin.snoc_castSucc] at h₆
    refine Eq.trans ?_ (congrArg (_ * ·) h₅.symm)
    ring

end MathlibExt.FrameIntegral
