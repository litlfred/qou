import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing.ShortestDerivZero
import MathlibExt.CurvePieces.Times

/-!
# A shortest geodesic turns around a point by a bounded angle

`swing_geodesic`: the integral `swing` is bounded uniformly for all shortest geodesics of bounded
length and all points of a ball of a chart. The geodesic is cut into pieces that are short.

Archimedean step: T2 swing_geodesic
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

/-- **A shortest geodesic turns around a point by a bounded angle.** -/
theorem swing_geodesic (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {x₀ : M} (hx : InChart I k x₀) (r D : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ q : R3,
        (∀ s ∈ Icc (0 : ℝ) 1, c s ≠ k.symm q) → swing k r c q ≤ C := by
  obtain ⟨δ, K, κ, hδ, hK, hκ, hsep⟩ := exists_geo_sep (contDiff_chartMetric hG hk hx)
    (chartMetric_symm hG) (chartMetric_pos hG hk) (r + 2)
  obtain ⟨C, hC, hang⟩ := exists_angle_le hκ (zero_le_one.trans hK) δ
  obtain ⟨η, hη, hstay⟩ := exists_stay hG hk hx (r + 1) D
  obtain ⟨N, hN, hN1, hN2⟩ := exists_number hδ hη D
  refine ⟨N * (ENNReal.ofReal K * C), ENNReal.mul_ne_top (ENNReal.natCast_ne_top N)
    (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hC), fun c x y h hD q hq => ?_⟩
  set L := (curveLength G c).toReal with hLdef
  refine (lintegral_pieces_le hN _).trans ?_
  refine (Finset.sum_le_card_nsmul _ _ (ENNReal.ofReal K * C) fun i _ => ?_).trans
    (by rw [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul])
  obtain ⟨h0, hab, h1, hlen⟩ := piece_bounds hN i
  set a := (i : ℝ) / N
  set b := ((i : ℝ) + 1) / N
  have hsub : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc h0 h1
  by_cases hmeet : ∃ s ∈ Icc a b, c s ∈ chartCBall k (r + 1)
  swap
  · push Not at hmeet
    rw [setLIntegral_congr_fun (g := fun _ => 0) measurableSet_Icc fun s hs =>
      indicator_of_notMem (hmeet s hs) _]
    simp
  obtain ⟨s₀, hs₀, hcs₀⟩ := hmeet
  have hin : ∀ t ∈ Icc a b, c t ∈ k.source ∧ ‖k (c t)‖ ≤ r + 2 := fun t ht => by
    have h2 := hstay c x y h hD s₀ (hsub hs₀) t (hsub ht) (by
      refine le_trans ?_ hN1
      rw [← hlen, abs_le]
      constructor <;> linarith [hs₀.1, hs₀.2, ht.1, ht.2]) hcs₀
    refine ⟨h2.1, (norm_le_nrm _).trans ((show nrm (k (c t)) ≤ r + 1 + 1 from h2.2).trans ?_)⟩
    linarith
  have hstep : ∫⁻ s in Icc a b, (chartCBall k (r + 1)).indicator (fun x =>
      turnJ (k x - q) (deriv (fun t => k (c t)) s)) (c s) ≤
        ∫⁻ s in Icc a b, turnJ (k (c s) - q) (deriv (fun t => k (c t)) s) :=
    lintegral_mono fun s => indicator_le_self' (fun _ _ => zero_le _) _
  refine hstep.trans ?_
  rcases (ENNReal.toReal_nonneg (a := curveLength G c)).eq_or_lt with hL | hL
  · have h2 := h.deriv_zero hG hk h0 h1 (fun t ht => (hin t ht).1) hL.symm
    rw [lintegral_congr_ae (g := fun _ => 0) ((ae_restrict_iff' measurableSet_Icc).2
      (h2.mono fun t ht hm => by rw [ht hm, turnJ_zero]))]
    simp
  obtain ⟨u, u', u'', hu, hu1, hu2⟩ := h.unitGeo hG hk hx h0 hab h1 hin hL
  rw [← hLdef] at hu hu1 hu2 hL
  have hΛ : L * (b - a) ≤ δ := by rw [hlen]; exact hN2 L hD
  obtain ⟨hT, hse⟩ := hsep _ u u' u'' hΛ hu
  have h3 := hang _ u u' u'' hΛ hT hse q fun σ hσ he => by
    have hσ' : a + L⁻¹ * σ ∈ Icc a b := by
      have h4 : 0 ≤ L⁻¹ * σ := mul_nonneg (inv_pos.2 hL).le hσ.1
      have h5 : L⁻¹ * σ ≤ b - a := by rw [inv_mul_le_iff₀ hL]; exact hσ.2
      exact ⟨by linarith, by linarith⟩
    have h6 := hu1 _ hσ'
    rw [add_sub_cancel_left, ← mul_assoc, mul_inv_cancel₀ hL.ne', one_mul, he] at h6
    exact hq _ (hsub hσ') (by rw [← h6, k.left_inv (hin _ hσ').1])
  calc ∫⁻ s in Icc a b, turnJ (k (c s) - q) (deriv (fun t => k (c t)) s)
      = ∫⁻ s in Icc a b, ENNReal.ofReal L * turnJ (u (L * (s - a)) - q) (u' (L * (s - a))) := by
        refine lintegral_congr_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
        filter_upwards [hu2] with s h2 hs
        rw [h2 hs, hu1 s hs, turnJ_smul hL.le]
    _ = ∫⁻ σ in Icc 0 (L * (b - a)), turnJ (u σ - q) (u' σ) :=
        lintegral_scale_time hL a b fun σ => turnJ (u σ - q) (u' σ)
    _ ≤ ∫⁻ σ in Icc 0 (L * (b - a)), ENNReal.ofReal K *
          (ENNReal.ofReal (‖(u σ - q) ⨯₃ u' σ‖ / ‖u σ - q‖ ^ 2) +
            ENNReal.ofReal (√‖u σ - q‖)⁻¹) := by
        refine setLIntegral_mono' measurableSet_Icc fun σ hσ => ?_
        rw [turnJ, mul_add]
        refine add_le_add ?_ ?_
        · exact le_mul_of_one_le_left (zero_le _) (by
            rw [← ENNReal.ofReal_one]; exact ENNReal.ofReal_le_ofReal hK)
        · exact mul_le_mul_right' (ENNReal.ofReal_le_ofReal (hT.bu σ hσ)) _
    _ ≤ _ := by
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        exact mul_le_mul_left' h3 _

end

end MathlibExt.KhesinClosed
