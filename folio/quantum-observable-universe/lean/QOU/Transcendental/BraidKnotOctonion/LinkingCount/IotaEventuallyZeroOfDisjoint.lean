import QOU.Transcendental.BraidKnotOctonion.LinkingCount
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant

/-!
# `LinkingCount`, step 2 of 6: `iota_eventually_zero_of_disjoint`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 iota_eventually_zero_of_disjoint
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

local notation "E3" => Fin 3 → ℝ

open Finset Polygon Metric Set Filter Topology


/-- **A disjoint segment and triangle stay disjoint nearby**, so their crossing number is
eventually `0`. -/
theorem iota_eventually_zero_of_disjoint {X : Type*} [TopologicalSpace X]
    {p q a b c : X → E3} {t₀ : X} (hp : ContinuousAt p t₀) (hq : ContinuousAt q t₀)
    (ha : ContinuousAt a t₀) (hb : ContinuousAt b t₀) (hc : ContinuousAt c t₀)
    (h : Disjoint (segment ℝ (p t₀) (q t₀)) (convexHull ℝ {a t₀, b t₀, c t₀})) :
    ∀ᶠ t in 𝓝 t₀, iota (p t) (q t) (a t) (b t) (c t) = 0 := by
  obtain ⟨δ, hδ, hd⟩ := h.exists_thickenings (isCompact_segment₃ _ _)
    (isCompact_hull3 _ _ _).isClosed
  have near : ∀ {f : X → E3}, ContinuousAt f t₀ → ∀ {S : Set E3}, f t₀ ∈ S →
      ∀ᶠ t in 𝓝 t₀, f t ∈ thickening δ S := fun hf S hS =>
    (hf.eventually (ball_mem_nhds _ hδ)).mono fun t ht =>
      mem_thickening_iff.2 ⟨_, hS, ht⟩
  filter_upwards [near hp (left_mem_segment ℝ _ _), near hq (right_mem_segment ℝ _ _),
    near ha (subset_convexHull ℝ {a t₀, b t₀, c t₀} (Set.mem_insert _ _)),
    near hb (subset_convexHull ℝ {a t₀, b t₀, c t₀} (Set.mem_insert_of_mem _ (Set.mem_insert _ _))),
    near hc (subset_convexHull ℝ {a t₀, b t₀, c t₀}
      (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ rfl)))] with t h1 h2 h3 h4 h5
  refine iota_eq_zero_of_disjoint (fun _ hx => hx.ne'.isUnit) ?_
  have key := disjoint_hulls_of_near (convex_segment _ _) (convex_convexHull ℝ _) hd
    (s := {p t, q t}) (t := {a t, b t, c t}) (pair_sub h1 h2) (triple_sub h3 h4 h5)
  rwa [convexHull_pair] at key


end QOU.MathlibExt.PL
