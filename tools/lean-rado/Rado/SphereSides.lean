/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.PolarCoord

/-!
# The two sides of a circle near one of its points

Bean `qou-eutb`: towards the Euler number of a closed surface from Radó's triangulation.

Near a point `z` of the circle `‖w - c‖ = ρ`, every neighbourhood holds a smaller open one whose
part off the circle is two preconnected pieces, one inside the circle and one outside, each with
`z` in its closure. The pieces are polar boxes `ρ - δ < r < ρ`, `ρ < r < ρ + δ`, `|θ| < δ`
around `z`.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Filter Topology

namespace SphereSides

/-- Polar coordinates around `c`, turned so that angle `0` points along `u`. -/
noncomputable def P (c u : ℂ) (p : ℝ × ℝ) : ℂ := c + u * Complex.polarCoord.symm p

theorem continuous_P (c u : ℂ) : Continuous (P c u) := by
  unfold P
  simp only [Complex.polarCoord_symm_apply]
  fun_prop

theorem norm_P_sub {c u : ℂ} (hu : ‖u‖ = 1) (p : ℝ × ℝ) : ‖P c u p - c‖ = |p.1| := by
  rw [P, add_sub_cancel_left, norm_mul, hu, one_mul, Complex.norm_polarCoord_symm]

theorem P_zero (c u : ℂ) (r : ℝ) : P c u (r, 0) = c + u * r := by
  simp [P]

/-- The image of a polar box is open. -/
theorem isOpen_image_P {c u : ℂ} (hu : u ≠ 0) {a b e : ℝ} (ha : 0 ≤ a) (he : e ≤ Real.pi) :
    IsOpen (P c u '' (Ioo a b ×ˢ Ioo (-e) e)) := by
  have hsub : Ioo a b ×ˢ Ioo (-e) e ⊆ Complex.polarCoord.target := by
    rw [Complex.polarCoord_target]
    exact prod_mono (fun r hr => lt_of_le_of_lt ha hr.1)
      (Ioo_subset_Ioo (neg_le_neg he) he)
  have h1 := Complex.polarCoord.isOpen_image_symm_of_subset_target
    (isOpen_Ioo.prod isOpen_Ioo) hsub
  have h2 : P c u '' (Ioo a b ×ˢ Ioo (-e) e) =
      (fun w => c + u * w) '' (Complex.polarCoord.symm '' (Ioo a b ×ˢ Ioo (-e) e)) := by
    rw [image_image]; rfl
  rw [h2]
  exact ((Homeomorph.mulLeft₀ u hu).trans (Homeomorph.addLeft c)).isOpenMap _ h1

theorem mem_closure_image_P {c u : ℂ} {a b e r : ℝ} (hab : a < b) (he : 0 < e)
    (hr : r = a ∨ r = b) : P c u (r, 0) ∈ closure (P c u '' (Ioo a b ×ˢ Ioo (-e) e)) := by
  refine image_closure_subset_closure_image (continuous_P c u) ⟨(r, 0), ?_, rfl⟩
  rw [closure_prod_eq, closure_Ioo hab.ne, closure_Ioo (by linarith)]
  refine ⟨?_, ⟨by linarith, he.le⟩⟩
  rcases hr with rfl | rfl
  · exact ⟨le_rfl, hab.le⟩
  · exact ⟨hab.le, le_rfl⟩

end SphereSides

open SphereSides

/-- **The two sides of a circle.** -/
theorem exists_sphere_sides {c z : ℂ} {ρ : ℝ} (hρ : 0 < ρ) (hz : z ∈ sphere c ρ)
    {V : Set ℂ} (hV : V ∈ 𝓝 z) :
    ∃ A A₁ A₂ : Set ℂ, IsOpen A ∧ z ∈ A ∧ A ⊆ V ∧ A \ sphere c ρ ⊆ A₁ ∪ A₂ ∧
      A₁ ⊆ A ∩ ball c ρ ∧ A₂ ⊆ A \ closedBall c ρ ∧
      IsPreconnected A₁ ∧ IsPreconnected A₂ ∧ z ∈ closure A₁ ∧ z ∈ closure A₂ := by
  rw [mem_sphere, dist_eq_norm] at hz
  set u : ℂ := (z - c) / ρ with hu_def
  have hρ' : (ρ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hρ.ne'
  have hu : ‖u‖ = 1 := by
    rw [hu_def, norm_div, hz, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hρ, div_self hρ.ne']
  have hu0 : u ≠ 0 := by rw [← norm_ne_zero_iff, hu]; exact one_ne_zero
  have hPz : P c u (ρ, 0) = z := by
    rw [P_zero, hu_def, div_mul_cancel₀ _ hρ', add_sub_cancel]
  -- a polar box inside `V`
  have hpre : P c u ⁻¹' V ∈ 𝓝 ((ρ, 0) : ℝ × ℝ) :=
    (continuous_P c u).continuousAt.preimage_mem_nhds (hPz ▸ hV)
  obtain ⟨r, hr, hball⟩ := Metric.mem_nhds_iff.1 hpre
  set δ : ℝ := min r (min (ρ / 2) 1) with hδ
  have hδpos : 0 < δ := lt_min hr (lt_min (by linarith) one_pos)
  have hδr : δ ≤ r := min_le_left _ _
  have hδρ : δ ≤ ρ / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hδπ : δ ≤ Real.pi := (min_le_right _ _).trans ((min_le_right _ _).trans
    (by linarith [Real.two_le_pi]))
  have hbox : Ioo (ρ - δ) (ρ + δ) ×ˢ Ioo (-δ) δ ⊆ P c u ⁻¹' V := by
    rintro ⟨s, t⟩ ⟨hs, ht⟩
    apply hball
    rw [← ball_prod_same]
    refine ⟨?_, ?_⟩
    · rw [Real.ball_eq_Ioo]; exact Ioo_subset_Ioo (by linarith) (by linarith) hs
    · rw [Real.ball_eq_Ioo, zero_sub, zero_add]
      exact Ioo_subset_Ioo (by linarith) (by linarith) ht
  have hnorm : ∀ p ∈ Ioo (ρ - δ) (ρ + δ) ×ˢ Ioo (-δ) δ, ‖P c u p - c‖ = p.1 := by
    rintro p ⟨hp, -⟩
    rw [norm_P_sub hu, abs_of_pos (by linarith [hp.1])]
  refine ⟨P c u '' (Ioo (ρ - δ) (ρ + δ) ×ˢ Ioo (-δ) δ),
    P c u '' (Ioo (ρ - δ) ρ ×ˢ Ioo (-δ) δ), P c u '' (Ioo ρ (ρ + δ) ×ˢ Ioo (-δ) δ),
    isOpen_image_P hu0 (by linarith) hδπ, ⟨(ρ, 0), ⟨⟨by linarith, by linarith⟩,
      ⟨by linarith, hδpos⟩⟩, hPz⟩, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩; exact hbox hp
  · rintro _ ⟨⟨p, hp, rfl⟩, hw⟩
    rw [mem_sphere, dist_eq_norm, hnorm p hp] at hw
    rcases lt_or_gt_of_ne hw with h | h
    · exact Or.inl ⟨p, ⟨⟨hp.1.1, h⟩, hp.2⟩, rfl⟩
    · exact Or.inr ⟨p, ⟨⟨h, hp.1.2⟩, hp.2⟩, rfl⟩
  · rintro _ ⟨p, hp, rfl⟩
    have hp' : p ∈ Ioo (ρ - δ) (ρ + δ) ×ˢ Ioo (-δ) δ := ⟨⟨hp.1.1, by linarith [hp.1.2]⟩, hp.2⟩
    refine ⟨⟨p, hp', rfl⟩, ?_⟩
    rw [mem_ball, dist_eq_norm, hnorm p hp']; exact hp.1.2
  · rintro _ ⟨p, hp, rfl⟩
    have hp' : p ∈ Ioo (ρ - δ) (ρ + δ) ×ˢ Ioo (-δ) δ := ⟨⟨by linarith [hp.1.1], hp.1.2⟩, hp.2⟩
    refine ⟨⟨p, hp', rfl⟩, ?_⟩
    rw [mem_closedBall, dist_eq_norm, hnorm p hp', not_le]; exact hp.1.1
  · exact (isPreconnected_Ioo.prod isPreconnected_Ioo).image _ (continuous_P c u).continuousOn
  · exact (isPreconnected_Ioo.prod isPreconnected_Ioo).image _ (continuous_P c u).continuousOn
  · rw [← hPz]; exact mem_closure_image_P (by linarith) hδpos (Or.inr rfl)
  · rw [← hPz]; exact mem_closure_image_P (by linarith) hδpos (Or.inl rfl)

end MathlibExt.Rado
