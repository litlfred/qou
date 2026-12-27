import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.MaxCoord
import QOU.Transcendental.MathlibExt.CuspSmearing.Horo
import Mathlib.Analysis.Convex.PathConnected

/-!
# Each ideal vertex of a tetrahedron goes to one cusp

Let `M` be glued from ideal tetrahedra, and let `Y → M` be a map such that the points of `Y` over the outside
of a compact set lie in disjoint horoballs. Let `s` lift a tetrahedron to `Y`. Then `s` takes the end of the
tetrahedron at the vertex `v` into the horoballs of one cusp `c v`, to any depth.

**Why.** The largest barycentric coordinate is at most some `1 - e` on the compact set. The points with
`x v > 1 - e` form a convex set, so its image is connected and lies in one horoball.

Archimedean step: T3 exists_end
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set QOU.Core.IdealGluingCombinatorics MathlibExt.CuspChains

/-- **The end of a lifted tetrahedron at an ideal vertex goes deep into the horoballs of one cusp.** -/
theorem exists_end {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y] [MulAction Γ Y] {β : S → Y → ℝ}
    (H : Horo Γ β) {n : ℕ} {G : Gluing n} (hG : G.WellFormed) {p : Y → GluedSimplices G}
    {K : ℝ → Set (GluedSimplices G)} (hK : ∀ r, IsCompact (K r)) (hpK : ∀ r y, p y ∉ K r → ∃ c, β c y < -r)
    {i : Fin n} {s : IdealSimplex → Y} (hs : Continuous s) (hps : ∀ x, p (s x) = Quot.mk _ (i, x)) :
    ∃ c : Fin 4 → S, ∀ r : ℝ, ∃ e > 0, ∀ v (x : IdealSimplex), 1 - e < x.1 v → β (c v) (s x) < -r := by
  obtain ⟨f, hf, hf1⟩ := exists_maxCoord hG
  have hcont : ∀ c, Continuous fun x => β c (s x) := fun c =>
    (LipschitzWith.of_le_add fun y y' => H.lip c y y').continuous.comp hs
  -- off the compact set `K r` there is some horoball of depth `r`
  have h1 : ∀ r, ∃ e > 0, e < 1 ∧ ∀ v (x : IdealSimplex), 1 - e < x.1 v → ∃ c, β c (s x) < -r := fun r => by
    obtain ⟨m, hm1, hm⟩ : ∃ m < 1, ∀ y ∈ K r, f y ≤ m := by
      rcases (K r).eq_empty_or_nonempty with h | h
      · exact ⟨0, one_pos, fun y hy => by simp [h] at hy⟩
      · obtain ⟨y, -, hy⟩ := (hK r).exists_isMaxOn h f.continuous.continuousOn
        exact ⟨f y, hf1 y, hy⟩
    refine ⟨min (1 - m) (1 / 2), lt_min (sub_pos.2 hm1) (by norm_num),
      (min_le_right _ _).trans_lt (by norm_num), fun v x hx => hpK r _ fun hK => ?_⟩
    rw [hps] at hK
    have := hm _ hK
    have := hf (i, x) v
    have := min_le_left (1 - m) (1 / 2 : ℝ)
    simp only at *
    linarith
  -- the end at `v` is connected and not empty
  have hle : ∀ x ∈ stdSimplex ℝ (Fin 4), ∀ m, x m ≤ 1 := fun x hx m => by
    rw [← hx.2]; exact Finset.single_le_sum (fun j _ => hx.1 j) (Finset.mem_univ m)
  have hconn : ∀ v (e : ℝ), IsPreconnected {x : IdealSimplex | 1 - e < x.1 v} := fun v e => by
    refine Topology.IsInducing.subtypeVal.isPreconnected_image.1 (Convex.isPreconnected ?_)
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ a b ha hb hab
    refine ⟨⟨a • x.1 + b • y.1, convex_stdSimplex ℝ (Fin 4) x.2.1 y.2.1 ha hb hab, fun m hm => ?_⟩, ?_, rfl⟩
    · have h3 : x.1 m < 1 := lt_of_le_of_ne (hle _ x.2.1 m) (x.2.2 m)
      have h4 : y.1 m < 1 := lt_of_le_of_ne (hle _ y.2.1 m) (y.2.2 m)
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hm
      rcases ha.eq_or_lt with h | h
      · subst h; rw [zero_add] at hab; subst hab; linarith
      · nlinarith
    · exact (convex_Ioi (1 - e)) hx hy ha hb hab
  have hne : ∀ v (e : ℝ), 0 < e → ∃ x : IdealSimplex, 1 - e < x.1 v := fun v e he => by
    let t : ℝ := min (e / 2) (1 / 2)
    have ht0 : 0 < t := lt_min (by linarith) (by norm_num)
    have ht1 : t ≤ 1 / 2 := min_le_right _ _
    have ht2 : t ≤ e / 2 := min_le_left _ _
    obtain ⟨w, hw⟩ := exists_ne v
    let x : Fin 4 → ℝ := (1 - t) • Pi.single v 1 + t • Pi.single w 1
    have hv : x v = 1 - t := by simp [x, hw.symm]
    have hw' : x w = t := by simp [x, hw]
    have hx : x ∈ stdSimplex ℝ (Fin 4) := convex_stdSimplex ℝ (Fin 4) (single_mem_stdSimplex ℝ v)
      (single_mem_stdSimplex ℝ w) (by linarith) ht0.le (by ring)
    refine ⟨⟨x, hx, fun m hm => ?_⟩, by show 1 - e < x v; rw [hv]; linarith⟩
    by_cases h1 : m = v
    · subst h1; linarith
    by_cases h2 : m = w
    · subst h2; linarith
    · simp [x, h1, h2] at hm
  choose e he0 _ he using h1
  choose x₀ hx₀ using fun v => hne v (e 0) (he0 0)
  choose c hc using fun v => he 0 v _ (hx₀ v)
  -- the horoball at `v` does not depend on the point
  have h2 : ∀ v (x : IdealSimplex), 1 - e 0 < x.1 v → β (c v) (s x) < 0 := fun v => by
    let U : Set IdealSimplex := {x | β (c v) (s x) < 0}
    let V : Set IdealSimplex := ⋃ d ∈ {d | d ≠ c v}, {x | β d (s x) < 0}
    have hsub := (hconn v (e 0)).subset_left_of_subset_union (u := U) (v := V)
      (isOpen_lt (hcont _) continuous_const)
      (isOpen_biUnion fun d _ => isOpen_lt (hcont d) continuous_const)
      (Set.disjoint_left.2 fun x hx hx' => by
        obtain ⟨d, hd, h⟩ := mem_iUnion₂.1 hx'
        exact hd (H.disj _ _ _ h hx))
      (fun x hx => by
        obtain ⟨d, hd⟩ := he 0 v x hx
        rw [neg_zero] at hd
        by_cases h : d = c v
        · exact Or.inl (show β (c v) (s x) < 0 from h ▸ hd)
        · exact Or.inr (mem_iUnion₂.2 ⟨d, h, hd⟩))
      ⟨x₀ v, hx₀ v, by have := hc v; rwa [neg_zero] at this⟩
    exact hsub
  refine ⟨c, fun r => ⟨min (e 0) (e (max r 0)), lt_min (he0 _) (he0 _), fun v x hx => ?_⟩⟩
  obtain ⟨d, hd⟩ := he (max r 0) v x (by have := min_le_right (e 0) (e (max r 0)); linarith)
  have h3 := h2 v x (by have := min_le_left (e 0) (e (max r 0)); linarith)
  have h4 : d = c v := H.disj _ _ _ (by have := le_max_right r 0; linarith) h3
  subst h4
  have := le_max_left r 0
  linarith

end QOU.HyperbolicVolume.TopologicalGluing
