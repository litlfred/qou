import QOU.Core.PolygonMoves.Sound
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove

/-!
# A free triangle gives a homeomorphism of space

Let the triangle `a, b, c` be free: the other edges of a link meet it only in `a` and `b`. Then there is a homeomorphism of space that fixes all
other edges and carries the edge from `a` to `b` onto the two edges from `a` to `c` and from `c` to `b`.

**Why.** The check on integers (`Free`) gives the hypotheses of `deltaPushProvider_ball`, the push across a triangle.

Archimedean step: T3 `exists_push`
-/

set_option autoImplicit false

namespace QOU.Core.PolygonMoves

open Set QOU.MathlibExt.PL

/-- **The push across a free triangle.** -/
theorem exists_push {a' a b b' c : Pt} {R : List Edge} (h : Free a' a b b' c R) :
    ∃ e : (Fin 3 → ℝ) ≃ₜ (Fin 3 → ℝ),
      (∀ x ∈ segment ℝ (pt ℝ a') (pt ℝ a) ∪ segment ℝ (pt ℝ b) (pt ℝ b') ∪ carrier ℝ R, e x = x) ∧
      e '' segment ℝ (pt ℝ a) (pt ℝ b) = segment ℝ (pt ℝ a) (pt ℝ c) ∪ segment ℝ (pt ℝ c) (pt ℝ b) := by
  obtain ⟨hN, ⟨n, -, hn⟩, ⟨n', -, hn'⟩, hR⟩ := h
  have hswap : convexHull ℝ {pt ℝ b, pt ℝ a, pt ℝ c} = convexHull ℝ {pt ℝ a, pt ℝ b, pt ℝ c} := by rw [Set.insert_comm]
  have hcomp : IsCompact (carrier ℝ R) := by
    have : carrier ℝ R = ⋃ s ∈ {s | s ∈ R}, segment ℝ (pt ℝ s.1) (pt ℝ s.2) := by
      ext x; simp only [carrier, mem_setOf_eq, mem_iUnion, exists_prop]
    rw [this]
    exact (List.finite_toSet R).isCompact_biUnion fun s _ => isCompact_segment' _ _
  have hdis : Disjoint (carrier ℝ R) (convexHull ℝ {pt ℝ a, pt ℝ b, pt ℝ c}) := by
    rw [Set.disjoint_left]
    rintro x ⟨s, hs, hx⟩
    obtain ⟨m, -, hm⟩ := hR s hs
    exact Set.disjoint_left.1 (disjoint_of_separates hm) hx
  have hm1 : midpoint ℝ (pt ℝ a) (pt ℝ b) - pt ℝ a = (1 / 2 : ℝ) • (pt ℝ b - pt ℝ a) := by
    simp only [midpoint_eq_smul_add, invOf_eq_inv]; module
  have hm2 : midpoint ℝ (pt ℝ b) (pt ℝ a) - pt ℝ b = (1 / 2 : ℝ) • (pt ℝ a - pt ℝ b) := by
    simp only [midpoint_eq_smul_add, invOf_eq_inv]; module
  obtain ⟨K, H, hA, hB, hRK, -, -, -, hfix, hl, hr, -⟩ := deltaPushProvider_ball (pt ℝ a) (pt ℝ b) (pt ℝ c)
    (pt ℝ a' - pt ℝ a) (pt ℝ b' - pt ℝ b) (carrier ℝ R)
    (fun θ _ h0 => by
      rw [hm1, smul_smul] at h0
      obtain ⟨h1, h2⟩ := eq_zero_of_normal hN h0
      rw [h2] at h1; norm_num at h1)
    (fun θ _ h0 => by
      have h0 : ((1 - θ) * (1 / 2) * (-1) - θ) • (pt ℝ b - pt ℝ a) + θ • (pt ℝ c - pt ℝ a) = 0 := by
        rw [← h0, hm2]; module
      obtain ⟨h1, h2⟩ := eq_zero_of_normal hN h0
      rw [h2] at h1; norm_num at h1)
    (fun t ht _ => not_mem_of_leaves hn ht) (fun t ht _ => hswap ▸ not_mem_of_leaves hn' ht) hcomp hdis
  have haK : pt ℝ a ∉ interior K := not_mem_interior_of_ray hA
  have hbK : pt ℝ b ∉ interior K := not_mem_interior_of_ray hB
  refine ⟨H 1, ?_, ?_⟩
  · rintro x ((hx | hx) | hx) <;> refine hfix x ?_
    · rw [segment_symm] at hx
      obtain ⟨t, h0, -, rfl⟩ := mem_segment_iff.1 hx
      rcases h0.eq_or_lt with rfl | h0
      · rwa [zero_smul, add_zero]
      · exact fun h => hA t h0 (interior_subset h)
    · obtain ⟨t, h0, -, rfl⟩ := mem_segment_iff.1 hx
      rcases h0.eq_or_lt with rfl | h0
      · rwa [zero_smul, add_zero]
      · exact fun h => hB t h0 (interior_subset h)
    · exact fun h => Set.disjoint_left.1 hRK hx (interior_subset h)
  · rw [segment_eq_image, segment_eq_image, segment_eq_image]
    ext y
    constructor
    · rintro ⟨_, ⟨u, ⟨h0, h1⟩, rfl⟩, rfl⟩
      rcases le_total u (1 / 2) with h | h
      · exact Or.inl ⟨2 * u, ⟨by linarith, by linarith⟩, (hl u h0 h).symm⟩
      · refine Or.inr ⟨2 * u - 1, ⟨by linarith, by linarith⟩, ?_⟩
        show _ = H 1 ((1 - u) • pt ℝ a + u • pt ℝ b)
        rw [hr u h h1]
        show (1 - (2 * u - 1)) • pt ℝ c + _ = _
        rw [show 1 - (2 * u - 1) = 2 - 2 * u by ring]
    · rintro (⟨u, ⟨h0, h1⟩, rfl⟩ | ⟨u, ⟨h0, h1⟩, rfl⟩)
      · refine ⟨_, ⟨u / 2, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
        show H 1 ((1 - u / 2) • pt ℝ a + (u / 2) • pt ℝ b) = _
        rw [hl (u / 2) (by linarith) (by linarith), show 2 * (u / 2) = u by ring]
      · refine ⟨_, ⟨(u + 1) / 2, ⟨by linarith, by linarith⟩, rfl⟩, ?_⟩
        show H 1 ((1 - (u + 1) / 2) • pt ℝ a + ((u + 1) / 2) • pt ℝ b) = _
        rw [hr ((u + 1) / 2) (by linarith) (by linarith), show 2 - 2 * ((u + 1) / 2) = 1 - u by ring,
          show 2 * ((u + 1) / 2) - 1 = u by ring]

end QOU.Core.PolygonMoves
