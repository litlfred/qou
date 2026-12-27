import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.DGCseg

/-!
# The absolute Gauss integral over the parts of two curves in a chart

`dG k R a b` is the integral of `|gauss|` over the parts of the curves `a` and `b` in the ball of
radius `R` of the chart `k`. It is symmetric (`dG_symm`), it adds up over joined curves, and it
bounds the integrals with the pieces of a curve (`absGauss_piece_le`). It is bounded by the kernel
`1/r²` (`dG_le_dbl`), for a segment by the swing around its start (`dG_cseg`), and for two shortest
geodesics by a constant (`dG_geodesics`).

Archimedean step: T1 Tonelli's theorem for two curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **Two shortest geodesics.** -/
theorem dG_geodesics {G : Metric2 I M} (hG : IsMetric G) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ (c c' : ℝ → M) (x y x' y' : M), Shortest G c x y → Shortest G c' x' y' →
        (curveLength G c).toReal ≤ D → (curveLength G c').toReal ≤ D → Apart c c' →
          dG k R c c' ≤ C := by
  obtain ⟨C, N₁, hC, hN₁, hpair⟩ := exists_pair_bound hG hk hx (R + 1) D
  obtain ⟨η, hη, hstay⟩ := exists_stay hG hk hx R D
  obtain ⟨N₂, hN₂, hN₂η, -⟩ := exists_number (δ := 1) one_pos hη 0
  let N := N₁ * N₂
  have hN : 0 < N := Nat.mul_pos hN₁ hN₂
  have hNr : (0 : ℝ) < N := Nat.cast_pos.2 hN
  have n1 : (1 : ℝ) / N ≤ 1 / N₁ := one_div_le_one_div_of_le (Nat.cast_pos.2 hN₁)
    (Nat.cast_le.2 (Nat.le_mul_of_pos_right _ hN₂))
  have n2 : (1 : ℝ) / N ≤ 1 / N₂ := one_div_le_one_div_of_le (Nat.cast_pos.2 hN₂)
    (Nat.cast_le.2 (Nat.le_mul_of_pos_left _ hN₁))
  refine ⟨N * (N * C), by finiteness, fun c c' x y x' y' h h' hD hD' hap => ?_⟩
  have hcc := continuousOn_of_piecewise h.path.2.2
  have hcc' := continuousOn_of_piecewise h'.path.2.2
  obtain ⟨F, hF, hFe⟩ := exists_measurable_gD (k := k) (R := R) hcc hcc'
  let J : Fin N → Set ℝ := fun i => Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N)
  have hJ : ∀ i, J i ⊆ Icc 0 1 := fun i => by
    obtain ⟨p0, -, p2, -⟩ := piece_bounds hN i
    exact Icc_subset_Icc p0 p2
  have e1 : dG k R c c' = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, F (s, t) :=
    setLIntegral_congr_fun measurableSet_Icc fun s hs =>
      setLIntegral_congr_fun measurableSet_Icc fun t ht => (hFe s hs t ht).symm
  have e2 : dG k R c c' ≤ ∑ i, ∑ j, ∫⁻ s in J i, ∫⁻ t in J j, F (s, t) := by
    rw [e1]
    refine (lintegral_pieces_le hN _).trans (Finset.sum_le_sum fun i _ => ?_)
    refine (lintegral_mono fun s => lintegral_pieces_le hN fun t => F (s, t)).trans (le_of_eq ?_)
    exact lintegral_finset_sum _ fun j _ => hF.lintegral_prod_right'
  refine e2.trans ((Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
    (?_ : _ ≤ C)).trans (by simp))
  obtain ⟨p0, p1, p2, p3⟩ := piece_bounds hN i
  obtain ⟨q0, q1, q2, q3⟩ := piece_bounds hN j
  by_cases hmeet : ∃ t ∈ J j, c' t ∈ chartBall k R
  swap
  · push Not at hmeet
    have h0 : ∀ s ∈ J i, ∫⁻ t in J j, F (s, t) = 0 := fun s hs => by
      rw [setLIntegral_congr_fun (g := fun _ => 0) measurableSet_Icc fun t ht => by
        beta_reduce; rw [hFe s (hJ i hs) t (hJ j ht), gD_right (hmeet t ht)]]
      simp
    rw [setLIntegral_congr_fun measurableSet_Icc h0]; simp
  obtain ⟨t₀, ht₀, hct₀⟩ := hmeet
  have hin : ∀ t ∈ J j, c' t ∈ chartCBall k (R + 1) := fun t ht =>
    hstay c' x' y' h' hD' t₀ (hJ j ht₀) t (hJ j ht) (by
      refine le_trans ?_ (n2.trans hN₂η)
      rw [abs_le]; constructor <;> linarith [ht₀.1, ht₀.2, ht.1, ht.2])
        ⟨hct₀.1, le_of_lt (show nrm (k (c' t₀)) < R from hct₀.2)⟩
  refine le_trans ?_ (hpair c c' x y x' y' h h' hD hD' hap _ _ _ _ p0 p1 p2 (p3.le.trans n1) q0 q1
    q2 (q3.le.trans n1) hin)
  refine setLIntegral_mono' measurableSet_Icc fun s hs => ?_
  by_cases hx : c s ∈ chartBall k R
  · have hx' : c s ∈ chartBall k (R + 1) :=
      ⟨hx.1, (show nrm (k (c s)) < R from hx.2).trans (lt_add_one R)⟩
    rw [indicator_of_mem hx']
    refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
    rw [hFe s (hJ i hs) t (hJ j ht)]
    by_cases hy : c' t ∈ chartBall k R
    · rw [gD_of_mem hx hy]
    · rw [gD_right hy]; exact zero_le _
  · rw [setLIntegral_congr_fun (g := fun _ => 0) measurableSet_Icc fun t ht => by
      beta_reduce; rw [hFe s (hJ i hs) t (hJ j ht), gD_left hx]]
    simp

end

end

end MathlibExt.KhesinClosed
