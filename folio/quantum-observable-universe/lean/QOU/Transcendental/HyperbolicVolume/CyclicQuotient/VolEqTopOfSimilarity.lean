import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolSlab

/-!
# Quotients of H³ by one Möbius map: `vol_eq_top_of_similarity`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `vol_eq_top_of_similarity`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **Similarities.** Let `k` be a volume-preserving isometry `(z, t) ↦ (m z + c, |m| t)` without fixed points. A
measurable set that meets every orbit of `k` has infinite volume. -/
theorem vol_eq_top_of_similarity {k : H3 ≃ᵢ H3} (hk : ∀ A : Set H3, H3.vol (k '' A) = H3.vol A) {m c : ℂ}
    (hm : m ≠ 0) (hz : ∀ p, (k p).z = m * p.z + c) (ht : ∀ p, (k p).t = ‖m‖ * p.t) (hfix : ∀ p, k p ≠ p)
    {F : Set H3} (hF : MeasurableSet F) (hc : ∀ p, ∃ n : ℤ, (k ^ n) p ∈ F) : H3.vol F = ⊤ := by
  have hm0 : 0 < ‖m‖ := norm_pos_iff.2 hm
  have volPres_zpow : ∀ n : ℤ, ∀ A : Set H3, H3.vol ((k ^ n) '' A) = H3.vol A := by
    intro n
    have h1 : ∀ A : Set H3, H3.vol ((k⁻¹ : H3 ≃ᵢ H3) '' A) = H3.vol A := fun A => by
      rw [← hk ((k⁻¹ : H3 ≃ᵢ H3) '' A), image_image]
      congr 1
      convert image_id A using 2
      exact k.apply_symm_apply _
    induction n with
    | zero => intro A; congr 1; exact image_id A
    | succ n ih => intro A; rw [zpow_add_one, IsometryEquiv.coe_mul, image_comp, ih, hk]
    | pred n ih => intro A; rw [zpow_sub_one, IsometryEquiv.coe_mul, image_comp, ih, h1]
  have measurable_z : Measurable H3.z :=
    measurable_fst.comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable
  have measurable_t : Measurable H3.t :=
    measurable_snd.comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable
  have key : ∀ S : Set H3, MeasurableSet S → H3.vol S = ⊤ →
      (∀ i j : ℤ, i < j → Disjoint ((k ^ i) '' S) ((k ^ j) '' S)) → H3.vol F = ⊤ := by
    intro S hS hS' hd
    rw [← top_le_iff, ← hS']
    refine MathlibExt.FundamentalSet.measure_le_of_disjoint_images (f := fun n : ℤ => ⇑(k ^ n))
      (fun n => (k ^ n).toHomeomorph.measurableEmbedding) volPres_zpow hS hF (fun x _ => hc x) ?_
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact hd i j h
    · exact (hd j i h).symm
  have hsucc : ∀ (n : ℤ) (p : H3), (k ^ (n + 1)) p = k ((k ^ n) p) := fun n p => by
    rw [add_comm, zpow_one_add]; rfl
  have htn : ∀ (n : ℤ) (p : H3), ((k ^ n) p).t = ‖m‖ ^ n * p.t := by
    intro n
    induction n with
    | zero => intro p; simp
    | succ n ih => intro p; rw [hsucc, ht, ih, zpow_add_one₀ hm0.ne']; ring
    | pred n ih =>
      intro p
      have h1 := ht ((k ^ (-(n : ℤ) - 1)) p)
      rw [← hsucc, sub_add_cancel, ih] at h1
      rw [zpow_sub_one₀ hm0.ne', mul_right_comm, h1]; field_simp
  by_cases h1 : ‖m‖ = 1
  · by_cases h2 : m = 1
    · subst h2
      have hc0 : c ≠ 0 := by
        rintro rfl
        exact hfix ⟨0, 1, one_pos⟩ (H3.ext (by rw [hz]; simp) (by rw [ht]; simp))
      have hzn : ∀ (n : ℤ) (p : H3), ((k ^ n) p).z = p.z + n * c := by
        intro n
        induction n with
        | zero => intro p; simp
        | succ n ih => intro p; rw [hsucc, hz, ih]; push_cast; ring
        | pred n ih =>
          intro p
          have h1 := hz ((k ^ (-(n : ℤ) - 1)) p)
          rw [← hsucc, sub_add_cancel, ih] at h1
          push_cast at h1 ⊢
          linear_combination -h1
      have hA : MeasurableSet {z : ℂ | (z / c).re ∈ Ico (0 : ℝ) 1} :=
        measurableSet_Ico.preimage (Complex.measurable_re.comp (measurable_id.div_const c))
      refine key {p | p.z ∈ {z : ℂ | (z / c).re ∈ Ico (0 : ℝ) 1} ∧ p.t ∈ Ico (1 : ℝ) 2}
        ((hA.preimage measurable_z).inter (measurableSet_Ico.preimage measurable_t))
        (vol_slab hA (MathlibExt.FundamentalSet.volume_strip hc0) one_pos one_lt_two) ?_
      intro i j hij
      rw [Set.disjoint_left]
      rintro _ ⟨p, ⟨hp, -⟩, rfl⟩ ⟨q, ⟨hq, -⟩, h3⟩
      have h4 := congrArg (fun x : H3 => (x.z / c).re) h3
      simp only [hzn, add_div, mul_div_cancel_right₀ _ hc0, Complex.add_re, Complex.intCast_re] at h4
      have h5 : (i : ℝ) + 1 ≤ j := by exact_mod_cast hij
      have h6 := hp.1; have h7 := hp.2; have h8 := hq.1; have h9 := hq.2
      linarith
    · refine absurd ?_ (hfix ⟨c / (1 - m), 1, one_pos⟩)
      refine H3.ext ?_ (by rw [ht, h1, one_mul])
      rw [hz]
      have : 1 - m ≠ 0 := sub_ne_zero.2 fun h => h2 h.symm
      field_simp
      ring
  · have hU : volume (univ : Set ℂ) = ⊤ := measure_univ_of_isAddLeftInvariant _
    rcases lt_or_gt_of_ne h1 with h2 | h2
    · refine key {p | p.z ∈ (univ : Set ℂ) ∧ p.t ∈ Ico ‖m‖ 1}
        ((MeasurableSet.univ.preimage measurable_z).inter (measurableSet_Ico.preimage measurable_t))
        (vol_slab MeasurableSet.univ hU hm0 h2) ?_
      intro i j hij
      rw [Set.disjoint_left]
      rintro _ ⟨p, ⟨-, hp⟩, rfl⟩ ⟨q, ⟨-, hq⟩, h3⟩
      have h4 := congrArg H3.t h3
      rw [htn, htn] at h4
      have h5 : ‖m‖ ^ j ≤ ‖m‖ ^ (i + 1) := zpow_le_zpow_right_of_le_one₀ hm0 h2.le hij
      have h6 : 0 < ‖m‖ ^ i := zpow_pos hm0 i
      have h7 : 0 < ‖m‖ ^ j := zpow_pos hm0 j
      rw [zpow_add_one₀ hm0.ne'] at h5
      nlinarith [mul_lt_mul_of_pos_left hq.2 h7, mul_le_mul_of_nonneg_left hp.1 h6.le]
    · refine key {p | p.z ∈ (univ : Set ℂ) ∧ p.t ∈ Ico 1 ‖m‖}
        ((MeasurableSet.univ.preimage measurable_z).inter (measurableSet_Ico.preimage measurable_t))
        (vol_slab MeasurableSet.univ hU one_pos h2) ?_
      intro i j hij
      rw [Set.disjoint_left]
      rintro _ ⟨p, ⟨-, hp⟩, rfl⟩ ⟨q, ⟨-, hq⟩, h3⟩
      have h4 := congrArg H3.t h3
      rw [htn, htn] at h4
      have h5 : ‖m‖ ^ (i + 1) ≤ ‖m‖ ^ j := zpow_le_zpow_right₀ h2.le hij
      have h6 : 0 < ‖m‖ ^ i := zpow_pos hm0 i
      have h7 : 0 < ‖m‖ ^ j := zpow_pos hm0 j
      rw [zpow_add_one₀ hm0.ne'] at h5
      nlinarith [mul_lt_mul_of_pos_left hp.2 h6, mul_le_mul_of_nonneg_left hq.1 h7.le]

end QOU.HyperbolicVolume
