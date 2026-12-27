import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPairs.ExistsPairBound

/-!
# The absolute Gauss integral of two shortest geodesics

`absGauss_geodesics`: the absolute Gauss integral of a shortest geodesic and a piece of another one
in a ball of a chart is bounded, uniformly for all geodesics of bounded length that do not meet.

Archimedean step: T2 absGauss_geodesics
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

/-- **The absolute Gauss integral of two shortest geodesics.** -/
theorem absGauss_geodesics (hG : IsMetric G) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ (c c' : ℝ → M) (x y x' y' : M), Shortest G c x y → Shortest G c' x' y' →
        (curveLength G c).toReal ≤ D → (curveLength G c').toReal ≤ D → Apart c c' →
          ∀ a' b' : ℝ, 0 ≤ a' → a' < b' → b' ≤ 1 →
            (∀ t ∈ Icc (0 : ℝ) 1, piece c' a' b' t ∈ chartCBall k R) →
              absGauss k R c (piece c' a' b') ≤ C := by
  obtain ⟨C, N, hC, hN, hpair⟩ := exists_pair_bound hG hk hx R D
  refine ⟨N * (N * C), ENNReal.mul_ne_top (ENNReal.natCast_ne_top N) (ENNReal.mul_ne_top
    (ENNReal.natCast_ne_top N) hC), fun c c' x y x' y' h h' hD hD' hap a' b' h0' hab' h1' hin' =>
        ?_⟩
  have hba : 0 < b' - a' := sub_pos.2 hab'
  have hin2 : ∀ t ∈ Icc a' b', c' t ∈ chartCBall k R := fun t ht => by
    have := hin' ((t - a') / (b' - a')) ⟨div_nonneg (sub_nonneg.2 ht.1) hba.le, by
      rw [div_le_one hba]; linarith [ht.2]⟩
    rwa [piece, div_mul_cancel₀ _ hba.ne', add_sub_cancel] at this
  -- the second curve, by its own time
  let F : ℝ → ℝ → ℝ≥0∞ := fun s t => ‖gauss (k (c s)) (k (c' t)) (deriv (fun t => k (c t)) s)
    (deriv (fun t => k (c' t)) t)‖ₑ
  have e1 : ∀ a b, a < b → ∀ s, gaussL k (piece c' a b) (c s) (deriv (fun t => k (c t)) s) =
      ∫⁻ t in Icc a b, F s t := fun a b hab s => gaussL_piece hab _ _
  have hcc := continuousOn_of_piecewise h.path.2.2
  have hcc' := continuousOn_of_piecewise h'.path.2.2
  have hm := measurableSet_inBall k R hcc
  have hmeas : ∀ j : Fin N, AEMeasurable (fun s => ∫⁻ t in Icc a' b' ∩
      Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), F s t) (volume.restrict (inBall k R c)) := fun j => by
    rw [Icc_inter_Icc]
    rcases lt_or_ge (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N)) with hlt | hge
    · simp_rw [← e1 _ _ hlt]
      have hsub : ∀ t ∈ Icc (0 : ℝ) 1, a' ⊔ (j : ℝ) / N + t * (b' ⊓ (((j : ℝ) + 1) / N) -
          a' ⊔ (j : ℝ) / N) ∈ Icc a' b' := fun t ht => by
        have := piece_mem hlt.le ht
        exact ⟨le_sup_left.trans this.1, this.2.trans inf_le_left⟩
      refine aemeasurable_gaussL R hcc (hcc'.comp (by fun_prop) fun t ht =>
        Icc_subset_Icc h0' h1' (hsub t ht)) fun t ht => (hin2 _ (hsub t ht)).1
    · have h5 : (volume : Measure ℝ) (Icc (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N))) = 0 := by
        rw [Real.volume_Icc, ENNReal.ofReal_eq_zero]; linarith
      simp only [Measure.restrict_eq_zero.2 h5, lintegral_zero_measure]
      exact aemeasurable_const
  have hsplit : ∀ s, ∫⁻ t in Icc a' b', F s t ≤ ∑ j : Fin N, ∫⁻ t in Icc a' b' ∩
      Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), F s t := fun s => by
    have h2 := lintegral_pieces_le hN ((Icc a' b').indicator (F s))
    have h3 : ∫⁻ t in Icc a' b', F s t = ∫⁻ t in Icc (0 : ℝ) 1, (Icc a' b').indicator (F s) t := by
      rw [lintegral_indicator measurableSet_Icc, Measure.restrict_restrict measurableSet_Icc,
        inter_eq_left.2 (Icc_subset_Icc h0' h1')]
    rw [h3]
    refine h2.trans (le_of_eq (Finset.sum_congr rfl fun j _ => ?_))
    rw [lintegral_indicator measurableSet_Icc, Measure.restrict_restrict measurableSet_Icc]
  have e2 : absGauss k R c (piece c' a' b') ≤ ∑ j : Fin N, ∑ i : Fin N,
      ∫⁻ s in Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N), (chartBall k R).indicator (fun x =>
        ∫⁻ t in Icc a' b' ∩ Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), ‖gauss (k x) (k (c' t))
          (deriv (fun t => k (c t)) s) (deriv (fun t => k (c' t)) t)‖ₑ) (c s) := by
    rw [absGauss_eq R hcc]
    simp_rw [e1 _ _ hab']
    refine (lintegral_mono hsplit).trans ?_
    rw [lintegral_finset_sum' _ fun j _ => hmeas j]
    refine Finset.sum_le_sum fun j _ => le_trans ?_ (lintegral_pieces_le hN _)
    rw [← lintegral_indicator hm, ← lintegral_indicator measurableSet_Icc]
    refine lintegral_mono fun s => ?_
    by_cases hs : s ∈ inBall k R c
    · rw [indicator_of_mem hs, indicator_of_mem hs.1,
        indicator_of_mem (show c s ∈ chartBall k R from hs.2)]
    · rw [indicator_of_notMem hs]; exact zero_le _
  refine e2.trans ?_
  have e3 : ∀ j i : Fin N, ∫⁻ s in Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N),
      (chartBall k R).indicator (fun x => ∫⁻ t in Icc a' b' ∩
        Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), ‖gauss (k x) (k (c' t))
          (deriv (fun t => k (c t)) s) (deriv (fun t => k (c' t)) t)‖ₑ) (c s) ≤ C := fun j i => by
    obtain ⟨p0, p1, p2, p3⟩ := piece_bounds hN i
    obtain ⟨q0, q1, q2, q3⟩ := piece_bounds hN j
    rw [Icc_inter_Icc]
    rcases lt_or_ge (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N)) with hlt | hge
    · exact hpair c c' x y x' y' h h' hD hD' hap _ _ _ _ p0 p1 p2 p3.le (le_sup_of_le_left h0') hlt
        (inf_le_of_left_le h1') (by
          have h5 : (j : ℝ) / N ≤ a' ⊔ (j : ℝ) / N := le_sup_right
          have h6 : b' ⊓ (((j : ℝ) + 1) / N) ≤ ((j : ℝ) + 1) / N := inf_le_right
          linarith) fun t ht => hin2 t ⟨le_sup_left.trans ht.1, ht.2.trans inf_le_left⟩
    · have h5 : (volume : Measure ℝ) (Icc (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N))) = 0 := by
        rw [Real.volume_Icc, ENNReal.ofReal_eq_zero]; linarith
      simp only [Measure.restrict_eq_zero.2 h5, lintegral_zero_measure, indicator_zero,
        lintegral_zero]
      exact zero_le _
  calc _ ≤ ∑ _j : Fin N, ∑ _i : Fin N, C :=
        Finset.sum_le_sum fun j _ => Finset.sum_le_sum fun i _ => e3 j i
    _ = _ := by simp

end

end MathlibExt.KhesinClosed
