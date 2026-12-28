/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Chart discs on a surface modelled on `ℂ`

Bean `qou-0nr6`, issue #16026: Radó's theorem for compact Riemann surfaces, step S2.

A *chart disc* is the preimage, under a chart to `ℂ`, of a round disc of radius `ρ` whose
concentric disc of a larger radius `b` still lies in the chart's target. It has an open part
`D`, a closed part `E = D ∪ γ` and a boundary circle `γ`. The extra room up to `b` gives the
annulus that shows the complement of `E` is connected when the surface is
(`ChartDisc.isPreconnected_compl_closed`). That fact drives `ChartDisc.not_circle_subset`:
in a cover with enough room, no boundary circle lies inside another closed disc.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

/-- A round disc in the chart at `x`, with room up to radius `b` inside the chart's target. -/
structure ChartDisc where
  /-- The point whose chart is used. -/
  x : X
  /-- The centre, in the chart. -/
  c : ℂ
  /-- The radius. -/
  ρ : ℝ
  /-- The room: the closed disc of radius `b` lies in the chart's target. -/
  b : ℝ
  ρ_pos : 0 < ρ
  ρ_lt_b : ρ < b
  closedBall_subset : closedBall c b ⊆ (chartAt ℂ x).target

namespace ChartDisc

variable {X} (d : ChartDisc X)

/-- The chart. -/
noncomputable abbrev φ : OpenPartialHomeomorph X ℂ := chartAt ℂ d.x

/-- The open disc. -/
def D : Set X := d.φ.symm '' ball d.c d.ρ

/-- The closed disc. -/
def E : Set X := d.φ.symm '' closedBall d.c d.ρ

/-- The boundary circle. -/
def γ : Set X := chartCircle d.x d.c d.ρ

theorem ball_b_subset : ball d.c d.b ⊆ d.φ.target := ball_subset_closedBall.trans d.closedBall_subset

theorem closedBall_subset_target : closedBall d.c d.ρ ⊆ d.φ.target :=
  (closedBall_subset_closedBall d.ρ_lt_b.le).trans d.closedBall_subset

theorem ball_subset_target : ball d.c d.ρ ⊆ d.φ.target :=
  ball_subset_closedBall.trans d.closedBall_subset_target

theorem sphere_subset_target : sphere d.c d.ρ ⊆ d.φ.target :=
  sphere_subset_closedBall.trans d.closedBall_subset_target

theorem D_eq : d.D = d.φ.source ∩ d.φ ⁻¹' ball d.c d.ρ :=
  d.φ.symm_image_eq_source_inter_preimage d.ball_subset_target

theorem isOpen_D : IsOpen d.D := by
  rw [D_eq]; exact d.φ.isOpen_inter_preimage isOpen_ball

theorem isCompact_E : IsCompact d.E :=
  (isCompact_closedBall _ _).image_of_continuousOn
    (d.φ.continuousOn_symm.mono d.closedBall_subset_target)

theorem isClosed_E [T2Space X] : IsClosed d.E := d.isCompact_E.isClosed

theorem isCompact_γ : IsCompact d.γ :=
  (isCompact_sphere _ _).image_of_continuousOn
    (d.φ.continuousOn_symm.mono d.sphere_subset_target)

theorem D_subset_E : d.D ⊆ d.E := image_mono ball_subset_closedBall

theorem γ_subset_E : d.γ ⊆ d.E := image_mono sphere_subset_closedBall

theorem E_eq_D_union_γ : d.E = d.D ∪ d.γ := by
  rw [E, D, γ, chartCircle, ← image_union, ← ball_union_sphere]

theorem disjoint_D_γ : Disjoint d.D d.γ := by
  rw [D, γ, chartCircle]
  refine disjoint_left.2 ?_
  rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, hwz⟩
  have := d.φ.symm.injOn (d.sphere_subset_target hw) (d.ball_subset_target hz) hwz
  subst this
  exact (ne_of_lt (mem_ball.1 hz)) (mem_sphere.1 hw)

theorem center_mem_D : d.φ.symm d.c ∈ d.D := ⟨d.c, mem_ball_self d.ρ_pos, rfl⟩

theorem E_nonempty : d.E.Nonempty := ⟨_, d.D_subset_E d.center_mem_D⟩

/-- The circle lies in the closure of the open disc. -/
theorem γ_subset_closure_D : d.γ ⊆ closure d.D := by
  rintro _ ⟨z, hz, rfl⟩
  have hcont : ContinuousOn d.φ.symm (closure (ball d.c d.ρ)) := by
    rw [closure_ball _ d.ρ_pos.ne']
    exact d.φ.continuousOn_symm.mono d.closedBall_subset_target
  have hz' : z ∈ closure (ball d.c d.ρ) := by
    rw [closure_ball _ d.ρ_pos.ne']; exact sphere_subset_closedBall hz
  exact hcont.image_closure ⟨z, hz', rfl⟩

/-- The open annulus `ρ < ‖z - c‖ < b` is connected: it is the image of a circle times an
interval. -/
theorem isPreconnected_annulus (c : ℂ) {ρ b : ℝ} (hρ : 0 ≤ ρ) :
    IsPreconnected (ball c b \ closedBall c ρ) := by
  have hS : IsConnected (sphere (0 : ℂ) 1) :=
    isConnected_sphere (by rw [Complex.rank_real_complex]; norm_num) 0 zero_le_one
  have hprod := (hS.isPreconnected.prod (isPreconnected_Ioo (a := ρ) (b := b)))
  have himg := hprod.image (fun p : ℂ × ℝ => c + (p.2 : ℂ) * p.1)
    (by fun_prop : Continuous fun p : ℂ × ℝ => c + (p.2 : ℂ) * p.1).continuousOn
  convert himg using 1
  ext z
  simp only [mem_diff, mem_ball, mem_closedBall, not_le, mem_image, mem_prod, mem_sphere_iff_norm,
    sub_zero, mem_Ioo, Prod.exists, dist_eq_norm]
  constructor
  · rintro ⟨hb, hr⟩
    have hne : z - c ≠ 0 := by
      intro h; rw [h, norm_zero] at hr; linarith
    refine ⟨(z - c) / (‖z - c‖ : ℂ), ‖z - c‖, ⟨?_, hr, hb⟩, ?_⟩
    · rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 hne)]
    · field_simp [Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 hne)]
      ring
  · rintro ⟨w, t, ⟨hw, ht1, ht2⟩, rfl⟩
    have ht0 : 0 ≤ t := hρ.trans ht1.le
    have : ‖c + (t : ℂ) * w - c‖ = t := by
      rw [add_sub_cancel_left, norm_mul, hw, mul_one, Complex.norm_real, Real.norm_of_nonneg ht0]
    rw [this]; exact ⟨ht2, ht1⟩

/-- **The complement of a closed chart disc is connected**, when the surface is. A clopen piece
of the complement that misses the surrounding annulus is clopen in the whole surface. -/
theorem isPreconnected_compl_E [T2Space X] [PreconnectedSpace X] : IsPreconnected d.Eᶜ := by
  set A : Set X := d.φ.symm '' (ball d.c d.b \ closedBall d.c d.ρ)
  have hAsub : A ⊆ d.Eᶜ := by
    rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, hwz⟩
    have := d.φ.symm.injOn (d.closedBall_subset_target hw) (d.ball_b_subset hz.1) hwz
    subst this; exact hz.2 hw
  have hA : IsPreconnected A :=
    (isPreconnected_annulus d.c d.ρ_pos.le).image _
      (d.φ.continuousOn_symm.mono (diff_subset.trans d.ball_b_subset))
  -- the neighbourhood of `E` made of `E` and the annulus
  set N : Set X := d.φ.symm '' ball d.c d.b
  have hNopen : IsOpen N := by
    rw [show N = d.φ.source ∩ d.φ ⁻¹' ball d.c d.b from
      d.φ.symm_image_eq_source_inter_preimage d.ball_b_subset]
    exact d.φ.isOpen_inter_preimage isOpen_ball
  have hEN : d.E ⊆ N := image_mono (closedBall_subset_ball d.ρ_lt_b)
  have hN : N ⊆ d.E ∪ A := by
    rintro _ ⟨z, hz, rfl⟩
    by_cases hzr : z ∈ closedBall d.c d.ρ
    · exact Or.inl ⟨z, hzr, rfl⟩
    · exact Or.inr ⟨z, ⟨hz, hzr⟩, rfl⟩
  rw [isPreconnected_iff_subset_of_disjoint]
  intro u v hu hv hcov hdisj
  -- the annulus lies on one side
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → d.Eᶜ ⊆ u ∪ v → d.Eᶜ ∩ (u ∩ v) = ∅ →
      A ⊆ u → d.Eᶜ ⊆ u := by
    intro u v hu hv hcov hdisj hAu
    set W := d.Eᶜ ∩ v
    have hWopen : IsOpen W := d.isClosed_E.isOpen_compl.inter hv
    have hWclosed : IsClosed W := by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      by_cases hyE : y ∈ d.E
      · refine Filter.mem_of_superset (hNopen.mem_nhds (hEN hyE)) ?_
        intro z hzN hzW
        rcases hN hzN with hzE | hzA
        · exact hzW.1 hzE
        · exact (hdisj.subset ⟨hzW.1, hAu hzA, hzW.2⟩ : z ∈ (∅ : Set X))
      · have hyu : y ∈ u := by
          rcases hcov hyE with h | h
          · exact h
          · exact absurd ⟨hyE, h⟩ hy
        refine Filter.mem_of_superset ((d.isClosed_E.isOpen_compl.inter hu).mem_nhds ⟨hyE, hyu⟩) ?_
        rintro z ⟨hzE, hzu⟩ hzW
        exact (hdisj.subset ⟨hzE, hzu, hzW.2⟩ : z ∈ (∅ : Set X))
    rcases isClopen_iff.1 ⟨hWclosed, hWopen⟩ with h | h
    · intro y hy
      rcases hcov hy with h' | h'
      · exact h'
      · exact absurd (show y ∈ W from ⟨hy, h'⟩) (h ▸ notMem_empty y)
    · obtain ⟨e, he⟩ := d.E_nonempty
      exact absurd (show e ∈ W from h ▸ mem_univ e).1 (not_not.2 he)
  have hAdisj : A ∩ (u ∩ v) = ∅ :=
    subset_empty_iff.1 (hdisj ▸ inter_subset_inter_left _ hAsub)
  rcases (isPreconnected_iff_subset_of_disjoint.1 hA) u v hu hv (hAsub.trans hcov) hAdisj
    with hAu | hAv
  · exact Or.inl (key u v hu hv hcov hdisj hAu)
  · exact Or.inr (key v u hv hu (by rw [union_comm]; exact hcov)
      (by rw [inter_comm v]; exact hdisj) hAv)

/-- **No circle inside another closed disc.** If the open disc `d'.D` has a point outside the
closed disc `d.E`, and some point lies outside both closed discs, then the circle of `d'` is not
contained in `d.E`. -/
theorem not_γ_subset_E [T2Space X] [PreconnectedSpace X] (d' : ChartDisc X) {p q : X}
    (hp : p ∈ d'.D) (hpE : p ∉ d.E) (hq : q ∉ d'.E) (hqE : q ∉ d.E) : ¬ d'.γ ⊆ d.E := by
  intro hγ
  have hsub : d.Eᶜ ⊆ d'.D ∪ d'.Eᶜ := by
    intro y hy
    by_cases hyD : y ∈ d'.D
    · exact Or.inl hyD
    · refine Or.inr fun hyE' => ?_
      rw [E_eq_D_union_γ] at hyE'
      rcases hyE' with h | h
      · exact hyD h
      · exact hy (hγ h)
  rcases d.isPreconnected_compl_E.subset_or_subset d'.isOpen_D d'.isClosed_E.isOpen_compl
    (disjoint_compl_right.mono_left d'.D_subset_E) hsub with h | h
  · exact hq (d'.D_subset_E (h hqE))
  · exact h hpE (d'.D_subset_E hp)

end ChartDisc

end MathlibExt.Rado
