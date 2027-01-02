/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.RSCover.ExistsMinimalSubcover

/-!
# A good cover of a compact Riemann surface by chart discs

Bean `qou-0nr6`, issue #16026: Radó's theorem for compact Riemann surfaces, step S2.

`exists_goodCover` gives finitely many chart discs whose closed discs cover the surface, such
that

* two different boundary circles meet in finitely many points, and
* no boundary circle lies inside a different closed disc.

The construction:

1. Fix three distinct points `a₀, a₁, a₂`. Around each point take a chart disc so small that
   its closed double contains no `aⱼ` other than its own centre. Finitely many of these, of
   radii `r`, cover the surface.
2. Enlarge the radii one at a time to a generic `ρ ∈ (r, 2r)`
   (`exists_generic_chartCircle`), so that each new circle meets the earlier ones finitely.
3. Keep a subfamily of least size whose closed discs still cover. Minimality gives every open
   disc a point outside the other closed discs. Each closed disc contains at most one `aⱼ`, so
   two closed discs always miss one of them. Then `ChartDisc.not_γ_subset_E` applies.

No axiom, no `sorry`.

The earlier results, one per module, are in `RSCover/`.

Archimedean step: T3 `exists_goodCover`
-/

namespace MathlibExt.Rado

open Set Metric Topology Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **A good cover of a compact Riemann surface.** Finitely many chart discs whose closed discs
cover the surface, whose boundary circles pairwise meet in finitely many points, with no
boundary circle inside another closed disc, and with each open disc reaching outside all the
other closed discs. -/
theorem exists_goodCover [CompactSpace X] [ConnectedSpace X] [T2Space X]
    [IsManifold 𝓘(ℂ) 1 X] :
    ∃ (ι : Type) (_ : Fintype ι) (d : ι → ChartDisc X), (⋃ i, (d i).E = univ) ∧
      (∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) ∧
      (∀ i j, i ≠ j → ¬ (d i).γ ⊆ (d j).E) ∧
      (∀ i, ∃ p ∈ (d i).D, ∀ j, j ≠ i → p ∉ (d j).E) := by
  obtain ⟨a, ha⟩ := exists_three_points (X := X)
  set A : Finset X := Finset.univ.map ⟨a, ha⟩
  choose r hr hrb hra using fun x : X => exists_small_radius x A
  -- the small open discs cover
  set S : X → Set X := fun x => (chartAt ℂ x).symm '' ball (chartAt ℂ x x) (r x)
  have hSopen : ∀ x, IsOpen (S x) := by
    intro x
    have hsub : ball (chartAt ℂ x x) (r x) ⊆ (chartAt ℂ x).target :=
      ball_subset_closedBall.trans
        ((closedBall_subset_closedBall (by linarith [hr x])).trans (hrb x))
    rw [show S x = (chartAt ℂ x).source ∩ chartAt ℂ x ⁻¹' ball (chartAt ℂ x x) (r x) from
      (chartAt ℂ x).symm_image_eq_source_inter_preimage hsub]
    exact (chartAt ℂ x).isOpen_inter_preimage isOpen_ball
  have hSx : ∀ x, x ∈ S x := fun x =>
    ⟨chartAt ℂ x x, mem_ball_self (hr x), (chartAt ℂ x).left_inv (mem_chart_source ℂ x)⟩
  obtain ⟨t, ht⟩ := CompactSpace.elim_nhds_subcover S fun x => (hSopen x).mem_nhds (hSx x)
  set e := t.equivFin
  set xs : Fin t.card → X := fun k => (e.symm k).1
  obtain ⟨ρ, hρ, hfin⟩ := exists_generic_radii t.card xs (fun k => chartAt ℂ (xs k) (xs k))
    (fun k => r (xs k)) (fun k => hr _) (fun k => hrb _)
  let d : Fin t.card → ChartDisc X := fun k =>
    { x := xs k, c := chartAt ℂ (xs k) (xs k), ρ := ρ k, b := 2 * r (xs k)
      ρ_pos := (hr _).trans (hρ k).1, ρ_lt_b := (hρ k).2, closedBall_subset := hrb _ }
  have hcov : ⋃ k, (d k).E = univ := by
    refine eq_univ_of_forall fun y => ?_
    have hy : y ∈ ⋃ x ∈ t, S x := ht ▸ mem_univ y
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 hy
    refine mem_iUnion.2 ⟨e ⟨x, hx⟩, ?_⟩
    obtain ⟨w, hw, rfl⟩ := hyx
    refine ⟨w, ?_, ?_⟩
    · have : xs (e ⟨x, hx⟩) = x := by simp [xs]
      show w ∈ closedBall (chartAt ℂ (xs (e ⟨x, hx⟩)) (xs (e ⟨x, hx⟩))) (ρ (e ⟨x, hx⟩))
      rw [this]
      have := (hρ (e ⟨x, hx⟩)).1
      simp only [xs, Equiv.symm_apply_apply] at this
      exact ball_subset_closedBall (ball_subset_ball this.le hw)
    · show (chartAt ℂ (xs (e ⟨x, hx⟩))).symm w = _
      have : xs (e ⟨x, hx⟩) = x := by simp [xs]
      rw [this]
  -- a marked point in a closed disc is its centre point
  have hmark : ∀ k j, a j ∈ (d k).E → a j = xs k := by
    intro k j haj
    by_contra hne
    obtain ⟨w, hw, hwa⟩ := haj
    have hwt : w ∈ (chartAt ℂ (xs k)).target :=
      hrb _ (closedBall_subset_closedBall (hρ k).2.le hw)
    have hsrc : a j ∈ (chartAt ℂ (xs k)).source := hwa ▸ (chartAt ℂ (xs k)).map_target hwt
    have hφ : chartAt ℂ (xs k) (a j) = w := hwa ▸ (chartAt ℂ (xs k)).right_inv hwt
    have := hra (xs k) (a j) (Finset.mem_map_of_mem ⟨a, ha⟩ (Finset.mem_univ j)) hne hsrc
    rw [hφ, dist_comm] at this
    have hw' : dist w (chartAt ℂ (xs k) (xs k)) ≤ ρ k := hw
    linarith [(hρ k).2]
  obtain ⟨s, hs, hp⟩ := exists_minimal_subcover d hcov
  refine ⟨s, inferInstance, fun i => d i.1, ?_, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun y => ?_
    obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.1 (hs ▸ mem_univ y)
    exact mem_iUnion.2 ⟨⟨k, hk⟩, hyk⟩
  · intro i j hij
    exact hfin i.1 j.1 (fun h => hij (Subtype.ext h))
  · intro i j hij
    obtain ⟨p, hpD, hpo⟩ := hp i.1 i.2
    obtain ⟨l, hl1, hl2⟩ := exists_ne_ne ha (xs i.1) (xs j.1)
    exact ChartDisc.not_γ_subset_E (d j.1) (d i.1) hpD (hpo j.1 j.2 fun h => hij (Subtype.ext h.symm))
      (fun h => hl1 (hmark _ _ h)) (fun h => hl2 (hmark _ _ h))
  · intro i
    obtain ⟨p, hpD, hpo⟩ := hp i.1 i.2
    exact ⟨p, hpD, fun j hj => hpo j.1 j.2 fun h => hj (Subtype.ext h)⟩

end MathlibExt.Rado
