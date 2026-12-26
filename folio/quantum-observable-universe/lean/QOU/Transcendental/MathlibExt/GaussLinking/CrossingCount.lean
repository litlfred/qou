import QOU.Transcendental.MathlibExt.GaussLinking.CrossingJump

/-!
# Gauss's linking integral is the signed crossing count

Let `N` be a unit vector such that the projection along `N` of two disjoint closed curves has only
transversal crossings, away from the base points. Then Gauss's linking integral is the sum, over
the crossings where `η` passes over `γ` as seen from `N`, of the crossing signs
(`gaussInt_eq_sum_crossings`). A crossing is a pair `(s, t)` with `γ s - η t` on the ray `-ℝ≥0 N`,
and its sign is the sign of `N · (η' × γ')`, the first factor being the velocity of the upper curve.

Archimedean step: T2 Gauss's linking integral as a crossing count
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- A locally constant function on an open interval with a limit at one end has the limit as its
value near that end. -/
lemma eventually_eq_of_limit {P : ℝ → ℝ} {k : ℝ} {F : Filter ℝ} {O : Set ℝ}
    [F.NeBot] (hO : O ∈ F) (hpre : IsPreconnected O)
    (hloc : ∀ t ∈ O, ∀ᶠ u in 𝓝 t, P u = P t) (hlim : Tendsto P F (𝓝 k)) :
    ∀ᶠ t in F, P t = k := by
  haveI : PreconnectedSpace O := Subtype.preconnectedSpace hpre
  have hG : IsLocallyConstant (fun t : O => P t) := by
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun t => ?_
    exact continuousAt_subtype_val.eventually (hloc t t.2)
  obtain ⟨u, hu⟩ := F.nonempty_of_mem hO
  have h1 : ∀ᶠ t in F, P t = P u := by
    filter_upwards [hO] with t ht using hG.apply_eq_of_preconnectedSpace ⟨t, ht⟩ ⟨u, hu⟩
  have h2 : k = P u := tendsto_nhds_unique hlim
    (tendsto_const_nhds.congr' (EventuallyEq.symm h1))
  rwa [h2]

/-- **Gauss's linking integral is the signed count of the crossings of a projection.** The finite
set `X` lists the pairs `(s, t)` for which `η t` lies over `γ s` as seen from `N`. -/
theorem gaussInt_eq_sum_crossings {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ)
    (hη : ClosedCurve b η) (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) {N : E3}
    (hN : N ⬝ᵥ N = 1) {X : Finset (ℝ × ℝ)}
    (hX : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, (∃ c : ℝ, 0 ≤ c ∧ η t = γ s + c • N) ↔ (s, t) ∈ X)
    (hXi : ∀ p ∈ X, p.1 ∈ Ioo 0 a ∧ p.2 ∈ Ioo 0 b)
    (hXd : ∀ p ∈ X, DifferentiableAt ℝ γ p.1 ∧ DifferentiableAt ℝ η p.2)
    (hXt : ∀ p ∈ X, N ⬝ᵥ (deriv η p.2 ⨯₃ deriv γ p.1) ≠ 0) :
    gaussInt a b γ η = ∑ p ∈ X, (SignType.sign (N ⬝ᵥ (deriv η p.2 ⨯₃ deriv γ p.1)) : ℝ) := by
  have hU : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s - η t ∉ U N ↔ (s, t) ∈ X := fun s hs t ht => by
    rw [← hX s hs t ht]
    constructor
    · intro h
      refine ⟨nrm (γ s - η t), nrm_nonneg _, ?_⟩
      have h1 := eq_ray_of_notMem hN h
      generalize nrm (γ s - η t) = c at h1
      rw [sub_eq_iff_eq_add] at h1
      rw [h1]; abel
    · rintro ⟨c, hc, h1⟩ h2
      have h3 : γ s - η t = -(c • N) := by rw [h1]; abel
      rw [h3] at h2
      have h4 : nrm (-(c • N)) = c := by
        have h5 : nrm (-(c • N)) ^ 2 = c ^ 2 := by
          rw [nrm_sq, neg_dotProduct_neg, smul_dotProduct, dotProduct_smul, hN]
          simp only [smul_eq_mul]; ring
        exact (sq_eq_sq₀ (nrm_nonneg _) hc).1 h5
      have h5 : 0 < nrm (-(c • N)) + N ⬝ᵥ (-(c • N)) := h2
      rw [h4, dotProduct_neg, dotProduct_smul, hN, smul_eq_mul] at h5
      linarith
  obtain ⟨hgI, hG⟩ := lineDens_data hγ hη hd
  have hcross : ∀ u v : E3, N ⬝ᵥ (u ⨯₃ v) = -(N ⬝ᵥ (v ⨯₃ u)) := fun u v => by
    rw [← dotProduct_neg, cross_anticomm]
  rcases hγ.nonneg.eq_or_lt with ha | ha
  · -- a constant curve
    have hX0 : X = ∅ := Finset.eq_empty_of_forall_notMem fun p hp => by
      have h1 := (hXi p hp).1
      rw [← ha] at h1
      exact lt_irrefl _ (h1.1.trans h1.2)
    rw [hX0, Finset.sum_empty, hG, ← ha, intervalIntegral.integral_same]
  let S : Finset ℝ := X.image Prod.fst
  let T : ℝ → Finset ℝ := fun s => (X.filter fun p => p.1 = s).image Prod.snd
  have hTm : ∀ s t, t ∈ T s ↔ (s, t) ∈ X := fun s t => by
    simp only [T, Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨p, ⟨h1, h2⟩, h3⟩
      rw [← h2, ← h3]; exact h1
    · intro h
      exact ⟨(s, t), ⟨h, rfl⟩, rfl⟩
  have hSI : ∀ s ∈ S, s ∈ Ioo 0 a := fun s hs => by
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hs
    exact (hXi p hp).1
  let J : ℝ → ℝ := fun s =>
    -(4 * π * ∑ t ∈ T s, (SignType.sign (N ⬝ᵥ (deriv γ s ⨯₃ deriv η t)) : ℝ))
  let P : ℝ → ℝ := fun s => 4 * π * (∫ u in (0 : ℝ)..s, lineDens b γ η u) - cpot N b η (γ s)
  have h0 : (0 : ℝ) ∈ Icc 0 a := ⟨le_rfl, ha.le⟩
  have hII : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 a, IntervalIntegrable (lineDens b γ η) volume s t :=
    fun s hs t ht => hgI.mono_set (by rw [uIcc_of_le ha.le]; exact uIcc_subset_Icc hs ht)
  -- `P` is locally constant where the direction is admissible
  have hPc : ∀ s ∈ Icc 0 a, γ s ∈ V N b η → ∀ᶠ t in 𝓝[Icc 0 a] s, P t = P s := fun s hs hV => by
    filter_upwards [cpot_along hγ hη hd hN hs hV, self_mem_nhdsWithin] with t ht htI
    have h1 := intervalIntegral.integral_add_adjacent_intervals (hII 0 h0 s hs) (hII s hs t htI)
    change 4 * π * _ - _ = 4 * π * _ - _
    rw [← h1]
    linarith [ht.2]
  have hoff : ∀ s ∈ Icc 0 a, s ∉ S → γ s ∈ V N b η := fun s hs hsS t ht => by
    by_contra h
    exact hsS (Finset.mem_image.2 ⟨(s, t), (hU s hs t ht).1 h, rfl⟩)
  have hjump : ∀ s ∈ S, ∃ k : ℝ, (∀ᶠ t in 𝓝[<] s, P t = k) ∧ ∀ᶠ t in 𝓝[>] s, P t = k + J s := by
    intro s hs
    have hsI := hSI s hs
    have hsI' := Ioo_subset_Icc_self hsI
    have hne : (T s).Nonempty := by
      obtain ⟨p, hp, h1⟩ := Finset.mem_image.1 hs
      exact ⟨p.2, (hTm s p.2).2 (by rw [← h1]; exact hp)⟩
    obtain ⟨t₁, ht₁⟩ := hne
    have hcr : ∀ t ∈ T s, N ⬝ᵥ (deriv γ s ⨯₃ deriv η t) ≠ 0 := fun t ht => by
      have h1 : N ⬝ᵥ (deriv η t ⨯₃ deriv γ s) ≠ 0 := hXt (s, t) ((hTm s t).1 ht)
      rw [hcross]
      exact neg_ne_zero.2 h1
    obtain ⟨evV, R, L, hR, hL, hRL⟩ := cpot_jump hγ hη hd hN hsI ⟨t₁, ht₁⟩
      (fun t ht => (hU s hsI' t ht).trans (hTm s t).symm)
      (fun t ht => (hXi (s, t) ((hTm s t).1 ht)).2) (hXd (s, t₁) ((hTm s t₁).1 ht₁)).1
      (fun t ht => (hXd (s, t) ((hTm s t).1 ht)).2) hcr
    have hGc : ContinuousAt (fun t => ∫ u in (0 : ℝ)..t, lineDens b γ η u) s := by
      have h1 := intervalIntegral.continuousOn_primitive_interval' hgI
        (by rw [uIcc_of_le ha.le]; exact h0)
      rw [uIcc_of_le ha.le] at h1
      exact (h1 s hsI').continuousAt (Icc_mem_nhds hsI.1 hsI.2)
    set G := ∫ u in (0 : ℝ)..s, lineDens b γ η u with hGd
    have hPl : ∀ F : Filter ℝ, F ≤ 𝓝 s → ∀ l, Tendsto (fun t => cpot N b η (γ t)) F (𝓝 l) →
        Tendsto P F (𝓝 (4 * π * G - l)) := fun F hF l hl =>
      ((hGc.tendsto.mono_left hF).const_mul (4 * π)).sub hl
    -- one-sided neighbourhoods on which the direction is admissible
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhdsWithin_iff.1
      (Filter.inter_mem evV (mem_nhdsWithin_of_mem_nhds (Ioo_mem_nhds hsI.1 hsI.2)))
    have hlocO : ∀ t, t ≠ s → |t - s| < ε → ∀ᶠ u in 𝓝 t, P u = P t := fun t hts ht => by
      obtain ⟨h1, h2⟩ := hball ⟨ht, hts⟩
      have h3 := hPc t (Ioo_subset_Icc_self h2) h1
      rwa [nhdsWithin_eq_nhds.2 (Icc_mem_nhds h2.1 h2.2)] at h3
    refine ⟨4 * π * G - L, ?_, ?_⟩
    · refine eventually_eq_of_limit (O := Ioo (s - ε) s) (Ioo_mem_nhdsLT (by linarith))
        isPreconnected_Ioo (fun t ht => ?_) (hPl _ nhdsWithin_le_nhds L hL)
      exact hlocO t ht.2.ne (abs_lt.2 ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    · have h1 : 4 * π * G - L + J s = 4 * π * G - R := by
        change _ + -(4 * π * _) = _
        linarith
      rw [h1]
      refine eventually_eq_of_limit (O := Ioo s (s + ε)) (Ioo_mem_nhdsGT (by linarith))
        isPreconnected_Ioo (fun t ht => ?_) (hPl _ nhdsWithin_le_nhds R hR)
      exact hlocO t ht.1.ne' (abs_lt.2 ⟨by linarith [ht.1], by linarith [ht.2]⟩)
  have key := sum_of_jumps ha hSI (fun s hs hsS => hPc s hs (hoff s hs hsS)) hjump
  have hPa : P a = 4 * π * gaussInt a b γ η - cpot N b η (γ 0) := by
    change 4 * π * _ - cpot N b η (γ a) = _
    rw [hG, hγ.closed]
  have hP0 : P 0 = -cpot N b η (γ 0) := by
    change 4 * π * _ - _ = _
    rw [intervalIntegral.integral_same, mul_zero, zero_sub]
  have hsum : ∑ s ∈ S, J s =
      4 * π * ∑ p ∈ X, (SignType.sign (N ⬝ᵥ (deriv η p.2 ⨯₃ deriv γ p.1)) : ℝ) := by
    rw [← Finset.sum_fiberwise_of_maps_to (s := X) (t := S) (g := Prod.fst)
      (fun p hp => Finset.mem_image_of_mem _ hp), Finset.mul_sum]
    refine Finset.sum_congr rfl fun s _ => ?_
    change -(4 * π * ∑ t ∈ (X.filter fun p => p.1 = s).image Prod.snd, _) = _
    rw [Finset.sum_image, ← mul_neg, ← Finset.sum_neg_distrib]
    · congr 1
      refine Finset.sum_congr rfl fun p hp => ?_
      rw [← (Finset.mem_filter.1 hp).2, hcross, Left.sign_neg, SignType.coe_neg, neg_neg]
    · intro p hp q hq h
      exact Prod.ext ((Finset.mem_filter.1 hp).2.trans (Finset.mem_filter.1 hq).2.symm) h
  rw [hPa, hP0, hsum] at key
  have hπ : (4 * π) ≠ 0 := by positivity
  exact mul_left_cancel₀ hπ (by linarith)

end MathlibExt.GaussLinking
