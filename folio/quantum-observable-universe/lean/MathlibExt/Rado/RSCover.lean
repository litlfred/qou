/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import MathlibExt.Rado.ChartDisc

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
-/

namespace MathlibExt.Rado

open Set Metric Topology Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- A surface modelled on `ℂ` has three distinct points. -/
theorem exists_three_points [Nonempty X] : ∃ a : Fin 3 → X, Function.Injective a := by
  obtain ⟨x⟩ := ‹Nonempty X›
  set φ := chartAt ℂ x
  obtain ⟨ε, hε, hball⟩ := isOpen_iff.1 φ.open_target _ (mem_chart_target ℂ x)
  let z : Fin 3 → ℂ := fun k => φ x + ((k : ℕ) * (ε / 3) : ℝ)
  have hz : ∀ k, z k ∈ φ.target := by
    intro k
    apply hball
    have hk : (k : ℕ) ≤ 2 := Nat.lt_succ_iff.1 k.isLt
    have hk' : ((k : ℕ) : ℝ) ≤ 2 := by exact_mod_cast hk
    have h0 : 0 ≤ ((k : ℕ) : ℝ) * (ε / 3) := by positivity
    rw [mem_ball, dist_eq_norm]
    change ‖φ x + (((k : ℕ) * (ε / 3) : ℝ) : ℂ) - φ x‖ < ε
    rw [add_sub_cancel_left, Complex.norm_real, Real.norm_of_nonneg h0]
    nlinarith
  refine ⟨fun k => φ.symm (z k), fun k l hkl => ?_⟩
  have := φ.symm.injOn (hz k) (hz l) hkl
  simp only [z, add_right_inj, Complex.ofReal_inj] at this
  have h3 : ε / 3 ≠ 0 := by positivity
  have := mul_right_cancel₀ h3 this
  exact Fin.ext (by exact_mod_cast this)

/-- A chart radius at `x` whose closed double lies in the chart's target and avoids the chart
images of the given finitely many other points. -/
theorem exists_small_radius (x : X) (A : Finset X) :
    ∃ r : ℝ, 0 < r ∧ closedBall (chartAt ℂ x x) (2 * r) ⊆ (chartAt ℂ x).target ∧
      ∀ a ∈ A, a ≠ x → a ∈ (chartAt ℂ x).source →
        2 * r < dist (chartAt ℂ x x) (chartAt ℂ x a) := by
  set φ := chartAt ℂ x
  obtain ⟨ε, hε, hball⟩ := isOpen_iff.1 φ.open_target _ (mem_chart_target ℂ x)
  classical
  set B := A.filter fun a => a ≠ x ∧ a ∈ φ.source
  have hpos : ∀ a ∈ B, 0 < dist (φ x) (φ a) := by
    intro a ha
    rw [Finset.mem_filter] at ha
    refine dist_pos.2 fun h => ha.2.1 ?_
    exact (φ.injOn ha.2.2 (mem_chart_source ℂ x) h.symm)
  obtain ⟨δ, hδ, hδB⟩ : ∃ δ > 0, ∀ a ∈ B, δ ≤ dist (φ x) (φ a) := by
    rcases B.eq_empty_or_nonempty with hB | hB
    · exact ⟨1, one_pos, by simp [hB]⟩
    · obtain ⟨a₀, ha₀, hmin⟩ := B.exists_min_image (fun a => dist (φ x) (φ a)) hB
      exact ⟨_, hpos a₀ ha₀, hmin⟩
  refine ⟨min (ε / 3) (δ / 3), by positivity, ?_, ?_⟩
  · refine (closedBall_subset_ball ?_).trans hball
    have := min_le_left (ε / 3) (δ / 3); linarith
  · intro a ha hax has
    have := hδB a (Finset.mem_filter.2 ⟨ha, hax, has⟩)
    have := min_le_right (ε / 3) (δ / 3); linarith

/-- **Generic radii, chosen one at a time.** For finitely many chart centres with room `2 rₖ`,
there are radii `ρₖ ∈ (rₖ, 2 rₖ)` whose chart circles pairwise meet in finitely many points. -/
theorem exists_generic_radii [T2Space X] [IsManifold 𝓘(ℂ) 1 X] :
    ∀ (n : ℕ) (x : Fin n → X) (c : Fin n → ℂ) (r : Fin n → ℝ), (∀ k, 0 < r k) →
      (∀ k, closedBall (c k) (2 * r k) ⊆ (chartAt ℂ (x k)).target) →
      ∃ ρ : Fin n → ℝ, (∀ k, ρ k ∈ Ioo (r k) (2 * r k)) ∧
        ∀ k l, k ≠ l → (chartCircle (x k) (c k) (ρ k) ∩ chartCircle (x l) (c l) (ρ l)).Finite
  | 0, _, _, _, _, _ => ⟨fun k => k.elim0, fun k => k.elim0, fun k => k.elim0⟩
  | n + 1, x, c, r, hr, hb => by
    obtain ⟨ρ, hρ, hfin⟩ := exists_generic_radii n (fun k => x k.castSucc) (fun k => c k.castSucc)
      (fun k => r k.castSucc) (fun k => hr _) (fun k => hb _)
    have hρ0 : ∀ k, 0 ≤ ρ k := fun k => (hr _).le.trans (hρ k).1.le
    have hsph : ∀ k, sphere (c k.castSucc) (ρ k) ⊆ (chartAt ℂ (x k.castSucc)).target :=
      fun k => sphere_subset_closedBall.trans
        ((closedBall_subset_closedBall (hρ k).2.le).trans (hb _))
    obtain ⟨ρn, hρn, hfinn⟩ := exists_generic_chartCircle (fun k : Fin n => x k.castSucc)
      (fun k => c k.castSucc) ρ hρ0 hsph (x (Fin.last n)) (c (Fin.last n)) (hr _).le
      (by linarith [hr (Fin.last n)]) (hb _)
    refine ⟨Fin.snoc ρ ρn, fun k => ?_, fun k l hkl => ?_⟩
    · induction k using Fin.lastCases with
      | last => simpa using hρn
      | cast k => simpa using hρ k
    · induction k using Fin.lastCases with
      | last =>
        induction l using Fin.lastCases with
        | last => exact absurd rfl hkl
        | cast l => simpa using hfinn l
      | cast k =>
        induction l using Fin.lastCases with
        | last => simpa [inter_comm] using hfinn k
        | cast l =>
          simpa using hfin k l (fun h => hkl (by rw [h]))

/-- Of three distinct points, one differs from two given points. -/
theorem exists_ne_ne {a : Fin 3 → X} (ha : Function.Injective a) (u v : X) :
    ∃ j, a j ≠ u ∧ a j ≠ v := by
  classical
  by_contra! h
  obtain ⟨j, j', hjj, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt (fun j => decide (a j = u))
    (by simp)
  apply hjj
  apply ha
  by_cases hj : a j = u
  · have hj' : a j' = u := by simpa [hj] using heq.symm
    rw [hj, hj']
  · have hj' : a j' ≠ u := by simpa [hj] using heq.symm
    rw [h j hj, h j' hj']

/-- **A minimal covering subfamily.** If finitely many closed chart discs cover, some subfamily
covers and each of its open discs has a point outside every other closed disc of the
subfamily. -/
theorem exists_minimal_subcover [T2Space X] {n : ℕ} (d : Fin n → ChartDisc X)
    (hcov : ⋃ k, (d k).E = univ) :
    ∃ s : Finset (Fin n), (⋃ k ∈ s, (d k).E = univ) ∧
      ∀ k ∈ s, ∃ p ∈ (d k).D, ∀ l ∈ s, l ≠ k → p ∉ (d l).E := by
  classical
  set P : Finset (Finset (Fin n)) := Finset.univ.filter fun s => ⋃ k ∈ s, (d k).E = univ
  have hP : P.Nonempty := ⟨Finset.univ, by simpa [P] using hcov⟩
  obtain ⟨s, hs, hmin⟩ := P.exists_min_image Finset.card hP
  have hs' : ⋃ k ∈ s, (d k).E = univ := (Finset.mem_filter.1 hs).2
  refine ⟨s, hs', fun k hk => ?_⟩
  by_contra! hno
  -- then `s.erase k` still covers
  have hcl : IsClosed (⋃ l ∈ s.erase k, (d l).E) :=
    isClosed_biUnion_finset fun l _ => (d l).isClosed_E
  have hD : (d k).D ⊆ ⋃ l ∈ s.erase k, (d l).E := by
    intro p hp
    obtain ⟨l, hl, hlk, hpl⟩ := hno p hp
    exact mem_biUnion (Finset.mem_erase.2 ⟨hlk, hl⟩) hpl
  have hE : (d k).E ⊆ ⋃ l ∈ s.erase k, (d l).E := by
    rw [ChartDisc.E_eq_D_union_γ]
    exact union_subset hD ((d k).γ_subset_closure_D.trans (closure_minimal hD hcl))
  have hcov' : ⋃ l ∈ s.erase k, (d l).E = univ := by
    refine eq_univ_of_forall fun y => ?_
    have hy : y ∈ ⋃ l ∈ s, (d l).E := hs' ▸ mem_univ y
    obtain ⟨l, hl, hyl⟩ := mem_iUnion₂.1 hy
    by_cases hlk : l = k
    · exact hE (hlk ▸ hyl)
    · exact mem_biUnion (Finset.mem_erase.2 ⟨hlk, hl⟩) hyl
  have := hmin (s.erase k) (Finset.mem_filter.2 ⟨Finset.mem_univ _, hcov'⟩)
  rw [Finset.card_erase_of_mem hk] at this
  have : 0 < s.card := Finset.card_pos.2 ⟨k, hk⟩
  omega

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
  classical
  obtain ⟨a, ha⟩ := exists_three_points (X := X)
  set A : Finset X := Finset.univ.image a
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
    have := hra (xs k) (a j) (Finset.mem_image_of_mem _ (Finset.mem_univ j)) hne hsrc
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
