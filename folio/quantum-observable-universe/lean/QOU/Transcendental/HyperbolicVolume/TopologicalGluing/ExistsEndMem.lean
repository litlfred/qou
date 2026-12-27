import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.MaxCoord
import Mathlib.Analysis.Convex.PathConnected

/-!
# Each ideal vertex of a tetrahedron goes to one cusp neighbourhood

Let `M` be glued from ideal tetrahedra, and let `Y → M` be a map such that the points of `Y` over the outside of a compact set
lie in disjoint open sets `B c`. Let `s` lift a tetrahedron to `Y`. Then `s` takes the end of the tetrahedron at the vertex
`v` into one set `B (c v)`.

**Why.** The largest barycentric coordinate is at most some `1 - e` on the compact set. The points with `x v > 1 - e` form a
convex set, so its image is connected and lies in one of the sets.

Archimedean step: T3 exists_end_mem
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set QOU.Core.IdealGluingCombinatorics

/-- **The end of a lifted tetrahedron at an ideal vertex lies in one of the disjoint open sets.** The end is not empty. -/
theorem exists_end_mem {S Y : Type*} [TopologicalSpace Y] {B : S → Set Y} (hB : ∀ c, IsOpen (B c))
    (hd : ∀ {c c' y}, y ∈ B c → y ∈ B c' → c = c') {n : ℕ} {G : Gluing n} (hG : G.WellFormed) {p : Y → GluedSimplices G}
    {K : Set (GluedSimplices G)} (hK : IsCompact K) (hpK : ∀ y, p y ∉ K → ∃ c, y ∈ B c)
    {i : Fin n} {s : IdealSimplex → Y} (hs : Continuous s) (hps : ∀ x, p (s x) = Quot.mk _ (i, x)) :
    ∃ c : Fin 4 → S, ∃ e > 0, ∀ v, (∀ x : IdealSimplex, 1 - e < x.1 v → s x ∈ B (c v)) ∧
      ∀ e' > 0, ∃ x : IdealSimplex, 1 - e' < x.1 v := by
  obtain ⟨f, hf, hf1, -⟩ := exists_maxCoord hG
  obtain ⟨e, he, h1⟩ : ∃ e > 0, ∀ v (x : IdealSimplex), 1 - e < x.1 v → ∃ c, s x ∈ B c := by
    obtain ⟨m, hm1, hm⟩ : ∃ m < 1, ∀ y ∈ K, f y ≤ m := by
      rcases K.eq_empty_or_nonempty with h | h
      · exact ⟨0, one_pos, fun y hy => by simp [h] at hy⟩
      · obtain ⟨y, -, hy⟩ := hK.exists_isMaxOn h f.continuous.continuousOn
        exact ⟨f y, hf1 y, hy⟩
    refine ⟨1 - m, sub_pos.2 hm1, fun v x hx => hpK _ fun hK => ?_⟩
    rw [hps] at hK
    have := hm _ hK
    have := hf (i, x) v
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
    let x : Fin 4 → ℝ := (1 - t) • (Pi.single v 1 : Fin 4 → ℝ) + t • (Pi.single w 1 : Fin 4 → ℝ)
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
  choose x₀ hx₀ using fun v => hne v e he
  choose c hc using fun v => h1 v _ (hx₀ v)
  refine ⟨c, e, he, fun v => ⟨fun x hx => ?_, fun e' he' => hne v e' he'⟩⟩
  exact (hconn v e).subset_left_of_subset_union (u := s ⁻¹' B (c v)) (v := ⋃ d ∈ {d | d ≠ c v}, s ⁻¹' B d)
    ((hB _).preimage hs) (isOpen_biUnion fun d _ => (hB d).preimage hs)
    (Set.disjoint_left.2 fun x hx hx' => by
      obtain ⟨d, hne, h⟩ := mem_iUnion₂.1 hx'
      exact hne (hd h hx))
    (fun x hx => by
      obtain ⟨d, hdx⟩ := h1 v x hx
      by_cases h : d = c v
      · exact .inl (h ▸ hdx)
      · exact .inr (mem_iUnion₂.2 ⟨d, h, hdx⟩))
    ⟨x₀ v, hx₀ v, hc v⟩ hx

end QOU.HyperbolicVolume.TopologicalGluing
