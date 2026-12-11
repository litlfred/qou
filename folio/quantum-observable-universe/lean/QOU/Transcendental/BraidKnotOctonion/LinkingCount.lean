-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant

set_option autoImplicit false

/-!
# Computing the linking number at a degenerate cone point

`lk_eq_lkCone` reads `lk P Q` off the cone count at a cone point `o` for which every term
`iota (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))` has its five orientations nonzero
(`ConeGen`). That fails for most explicit links: any three collinear vertices, or four coplanar
ones, kill an orientation, and braid closures drawn on a grid are full of both.

Most of those terms are harmless because the edge and the cone triangle are far apart. This
file lets each term be *either* generic *or* disjoint (`ConeStable`): a disjoint pair stays
disjoint under small perturbation (`iota_eventually_zero_of_disjoint`), so it contributes `0`
both at the configuration and at every nearby generic one.

## What is a THEOREM here

* `iota_eventually_zero_of_disjoint` — a segment and a triangle that miss each other keep
  missing each other, so their crossing number stays `0`, near the given points.
* `lk_eq_lkCone_of_stable` — `lk P Q = lkCone o P Q` when every term is `ConeStable`.
* `coneStable_of_sep` — a sufficient test for the disjoint case: an affine functional that is
  strictly smaller on the edge than on the triangle.
-/

namespace QOU.MathlibExt.PL

open Finset Polygon Metric Set Filter Topology

local notation "E3" => Fin 3 → ℝ

/-- A cone term is *stable*: either its five orientations are nonzero, or the edge misses the
cone triangle. -/
def ConeStable (p q a b c : E3) : Prop :=
  ConeGen p q a b c ∨ Disjoint (segment ℝ p q) (convexHull ℝ {a, b, c})

lemma isCompact_hull3 (a b c : E3) : IsCompact (convexHull ℝ {a, b, c}) :=
  ((Set.toFinite _).isCompact_convexHull ℝ)

/-- **A disjoint segment and triangle stay disjoint nearby**, so their crossing number is
eventually `0`. -/
theorem iota_eventually_zero_of_disjoint {X : Type*} [TopologicalSpace X]
    {p q a b c : X → E3} {t₀ : X} (hp : ContinuousAt p t₀) (hq : ContinuousAt q t₀)
    (ha : ContinuousAt a t₀) (hb : ContinuousAt b t₀) (hc : ContinuousAt c t₀)
    (h : Disjoint (segment ℝ (p t₀) (q t₀)) (convexHull ℝ {a t₀, b t₀, c t₀})) :
    ∀ᶠ t in 𝓝 t₀, iota (p t) (q t) (a t) (b t) (c t) = 0 := by
  obtain ⟨δ, hδ, hd⟩ := h.exists_thickenings (isCompact_segment' _ _)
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
  apply iota_eq_zero_of_disjoint
  have key := disjoint_hulls_of_near (convex_segment _ _) (convex_convexHull ℝ _) hd
    (s := {p t, q t}) (t := {a t, b t, c t}) (pair_sub h1 h2) (triple_sub h3 h4 h5)
  rwa [convexHull_pair] at key

variable (P Q : Polygon ℝ E3)

/-- The cone count is locally constant where every term is stable. -/
lemma lkConeV_eventually_of_stable {c : Idx P.n Q.n → E3}
    (hc : ∀ j i, ConeStable (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
      (c (some (.inl i))) (c (some (.inl (P.next i))))) :
    ∀ᶠ c' in 𝓝 c, lkConeV P Q c' = lkConeV P Q c := by
  have h : ∀ j i, ∀ᶠ c' in 𝓝 c,
      iota (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
        (c' (some (.inl i))) (c' (some (.inl (P.next i)))) =
      iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
        (c (some (.inl i))) (c (some (.inl (P.next i)))) := by
    intro j i
    rcases hc j i with ⟨h1, h2, h3, h4, h5⟩ | hd
    · exact iota_eventually_eq_of_continuousAt (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt h1 h2 h3 h4 h5
    · rw [iota_eq_zero_of_disjoint hd]
      exact iota_eventually_zero_of_disjoint (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt
        (continuous_apply _).continuousAt (continuous_apply _).continuousAt hd
  filter_upwards [Filter.eventually_all.2 fun j => Filter.eventually_all.2 (h j)] with c' hc'
  rw [lkConeV_eq, lkConeV_eq]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => hc' j i

/-- **`lk` is the cone count at any cone point where every term is generic or disjoint.** -/
theorem lk_eq_lkCone_of_stable (h : Disjoint P.carrier Q.carrier) (o : E3)
    (hc : ∀ j i, ConeStable (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))) :
    lk P Q = lkCone o P Q := by
  obtain ⟨ε, hε, hs⟩ := lk_spec P Q h
  obtain ⟨t, ⟨ht1, ht2⟩, ht⟩ := mem_closure_iff_nhds.1
    (dense_generalPosition (baseConf P Q o)) _
    ((lkConeV_eventually_of_stable P Q (c := baseConf P Q o) hc).and
      ((isOpen_near P Q ε).mem_nhds (baseConf_near P Q o hε)))
  rw [hs t ht ht2, ht1]
  rfl

/-- **A separation test for the disjoint case.** If an affine function `ℓ x + d` is negative
at both ends of the edge and positive at the three corners of the triangle, they are
disjoint. -/
theorem disjoint_of_sep (ℓ : E3 →ₗ[ℝ] ℝ) (d : ℝ) {p q a b c : E3}
    (hp : ℓ p < d) (hq : ℓ q < d) (ha : d < ℓ a) (hb : d < ℓ b) (hc : d < ℓ c) :
    Disjoint (segment ℝ p q) (convexHull ℝ {a, b, c}) := by
  have lo : segment ℝ p q ⊆ {x | ℓ x < d} :=
    (convex_halfSpace_lt ℓ.isLinear d).segment_subset hp hq
  have hi : convexHull ℝ {a, b, c} ⊆ {x | d < ℓ x} :=
    convexHull_min (triple_sub ha hb hc) (convex_halfSpace_gt ℓ.isLinear d)
  refine Set.disjoint_left.2 fun x h1 h2 => ?_
  have e1 : ℓ x < d := lo h1
  have e2 : d < ℓ x := hi h2
  linarith

/-- The same test with the inequalities reversed. -/
theorem disjoint_of_sep' (ℓ : E3 →ₗ[ℝ] ℝ) (d : ℝ) {p q a b c : E3}
    (hp : d < ℓ p) (hq : d < ℓ q) (ha : ℓ a < d) (hb : ℓ b < d) (hc : ℓ c < d) :
    Disjoint (segment ℝ p q) (convexHull ℝ {a, b, c}) := by
  have := disjoint_of_sep (-ℓ) (-d) (by simpa using hp) (by simpa using hq)
    (by simpa using ha) (by simpa using hb) (by simpa using hc)
  exact this

end QOU.MathlibExt.PL
