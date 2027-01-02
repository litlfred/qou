/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Throw
import QOU.Transcendental.BraidKnotOctonion.Markov.SeparateAxis

set_option autoImplicit false

/-!
# Throwing an edge that ends in a corner of a polytope

Let `K` be the convex hull of a finite set `V`, and let the edge `[p, y]` leave `K` at the corner
`p`. Some plane through `p` has `K` on one side and the edge on the other, and both touch it only in
`p`. It can be tilted a little, so it is not parallel to the axis. Then all high points of the
axis, or all deep ones, lie on the side of the edge, and the triangles by which the edge is thrown
across the axis there meet `K` only in `p` (`corner_free`).

So an edge that meets `K` at most in one corner, and there only with its end, can be thrown
without touching `K` (`leaves_hull`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {V : Set (Fin 3 → ℝ)} {a b p y : Fin 3 → ℝ}

/-- The point opposite to `y` on the other side of the corner `p` is not needed to make `p`. -/
lemma corner_not_mem (hV : p ∈ V) (hp : p ∉ convexHull ℝ (V \ {p})) (hy : y ≠ p)
    (h : convexHull ℝ V ∩ segment ℝ p y ⊆ {p}) :
    p ∉ convexHull ℝ (insert ((2 : ℝ) • p - y) (V \ {p})) := by
  intro hm
  have h2 : (2 : ℝ) • p - y ≠ p := fun e => hy (by
    have : (2 : ℝ) • p - y - p = 0 := sub_eq_zero.2 e
    rw [← sub_eq_zero, ← neg_eq_zero, ← this]; module)
  rcases (V \ {p}).eq_empty_or_nonempty with h0 | h0
  · rw [h0, insert_empty_eq, convexHull_singleton] at hm
    exact h2 hm.symm
  rw [convexHull_insert h0, mem_convexJoin] at hm
  obtain ⟨_, rfl, k, hk, α, β, hα, hβ, hαβ, e⟩ := hm
  have hkV : k ∈ convexHull ℝ V := convexHull_mono diff_subset hk
  obtain rfl : β = 1 - α := by linarith
  -- `(1 - α) (k - p) = α (y - p)`
  have e' : (1 - α) • (k - p) = α • (y - p) := by
    rw [← sub_eq_zero] at e ⊢
    rw [← e]; module
  have hkp : k ≠ p := fun h => hp (h ▸ hk)
  have hα0 : α ≠ 0 := by
    rintro rfl
    rw [sub_zero, one_smul, zero_smul] at e'
    exact hkp (sub_eq_zero.1 e')
  have hα1 : 1 - α ≠ 0 := by
    intro h1
    rw [h1, zero_smul] at e'
    rcases eq_zero_or_eq_zero_of_smul_eq_zero e'.symm with h | h
    · exact hα0 h
    · exact hy (sub_eq_zero.1 h)
  have hα' : 0 < α := lt_of_le_of_ne hα (Ne.symm hα0)
  have hα1' : 0 < 1 - α := lt_of_le_of_ne hβ (Ne.symm hα1)
  rcases le_total α (1 - α) with hle | hle
  · -- `k` lies on the edge
    refine hkp (h ⟨hkV, 1 - α / (1 - α), α / (1 - α), ?_, (div_pos hα' hα1').le, by ring, ?_⟩)
    · rw [sub_nonneg, div_le_one hα1']; exact hle
    · have : k - p = (α / (1 - α)) • (y - p) := by
        rw [div_eq_inv_mul, mul_smul, ← e', smul_smul, inv_mul_cancel₀ hα1, one_smul]
      rw [← sub_eq_zero, sub_eq_iff_eq_add.1 this]; module
  · -- `y` lies between `p` and `k`
    refine hy (h ⟨?_, right_mem_segment ℝ p y⟩)
    refine (convex_convexHull ℝ V).segment_subset (subset_convexHull ℝ V hV) hkV
      ⟨1 - (1 - α) / α, (1 - α) / α, ?_, (div_pos hα1' hα').le, by ring, ?_⟩
    · rw [sub_nonneg, div_le_one hα']; exact hle
    · have : y - p = ((1 - α) / α) • (k - p) := by
        rw [div_eq_inv_mul, mul_smul, e', smul_smul, inv_mul_cancel₀ hα0, one_smul]
      rw [← sub_eq_zero, sub_eq_iff_eq_add.1 this]; module

/-- **An edge that leaves a polytope at a corner is thrown without touching the polytope**, across
all high points of the axis or across all deep ones. -/
theorem corner_free (hf : V.Finite) (hV : p ∈ V) (hp : p ∉ convexHull ℝ (V \ {p})) (hy : y ≠ p)
    (h : convexHull ℝ V ∩ segment ℝ p y ⊆ {p}) :
    (∃ M : ℝ, ∀ d, M < d → ∀ s ∈ segment ℝ p y, ∀ t ∈ segment ℝ p y, ∀ m ∈ segment ℝ p y, ∀ η > 0,
      convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ V ⊆ {p}) ∨
    ∃ M : ℝ, ∀ d, d < M → ∀ s ∈ segment ℝ p y, ∀ t ∈ segment ℝ p y, ∀ m ∈ segment ℝ p y, ∀ η > 0,
      convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ V ⊆ {p} := by
  obtain ⟨g, r, hg, hr, hne⟩ := separate_axis (convex_convexHull ℝ _)
    (Set.Finite.isCompact_convexHull (𝕜 := ℝ) (hf.diff.insert _)) (corner_not_mem hV hp hy h)
  have hyp : g y < g p := by
    have := hr _ (subset_convexHull ℝ _ (mem_insert _ _))
    rw [map_sub, map_smul, smul_eq_mul] at this
    linarith
  -- a point of the polytope on the side of the edge is the corner
  have hK : ∀ z ∈ convexHull ℝ V, g z ≤ g p → z = p := by
    intro z hz hzp
    rw [← insert_diff_self_of_mem hV] at hz
    rcases (V \ {p}).eq_empty_or_nonempty with h0 | h0
    · rwa [h0, insert_empty_eq, convexHull_singleton] at hz
    rw [convexHull_insert h0, mem_convexJoin] at hz
    obtain ⟨_, rfl, k, hk, α, β, hα, hβ, hαβ, rfl⟩ := hz
    have hk' := hr k (convexHull_mono (subset_insert _ _) hk)
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at hzp
    obtain rfl : α = 1 - β := by linarith
    have hβ0 : β = 0 := by
      by_contra hβ0
      have : 0 < β := lt_of_le_of_ne hβ (Ne.symm hβ0)
      nlinarith
    rw [hβ0]; module
  have hseg : ∀ s ∈ segment ℝ p y, g y ≤ g s ∧ g s ≤ g p := by
    rintro _ ⟨α, β, hα, hβ, hαβ, rfl⟩
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    obtain rfl : α = 1 - β := by linarith
    constructor <;> nlinarith
  have hax : ∀ d, g (axisPt d) = d * g (axisPt 1) := fun d => by
    rw [show axisPt d = d • axisPt 1 by ext i; fin_cases i <;> simp [axisPt], map_smul, smul_eq_mul]
  have free : ∀ d, g (axisPt d) < g y → ∀ s ∈ segment ℝ p y, ∀ t ∈ segment ℝ p y,
      ∀ m ∈ segment ℝ p y, ∀ η > 0,
      convexHull ℝ {s, t, beyond d m η} ∩ convexHull ℝ V ⊆ {p} := by
    rintro d hd s hs t ht m hm η hη z ⟨hz, hz'⟩
    refine hK z hz' ?_
    obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
    have hq : g (beyond d m η) ≤ g p := by
      unfold beyond
      rw [map_sub, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
      nlinarith [(hseg m hm).1]
    simp only [map_add, map_smul, smul_eq_mul]
    calc α * g s + β * g t + γ * g (beyond d m η) ≤ α * g p + β * g p + γ * g p := by
          gcongr
          · exact (hseg s hs).2
          · exact (hseg t ht).2
      _ = g p := by rw [← add_mul, ← add_mul, h4, one_mul]
  rcases lt_or_gt_of_ne hne with h | h
  · left
    exact ⟨g y / g (axisPt 1), fun d hd => free d (by rw [hax]; rwa [div_lt_iff_of_neg h] at hd)⟩
  · right
    exact ⟨g y / g (axisPt 1), fun d hd => free d (by rw [hax]; rwa [lt_div_iff₀ h] at hd)⟩

/-- **An edge that meets a polytope at most with one end in a corner leaves heights clear.** -/
theorem leaves_hull (hf : V.Finite) (hab : a ≠ b)
    (h : ∀ p ∈ segment ℝ a b, p ∈ convexHull ℝ V → p ∈ V ∧ p ∉ convexHull ℝ (V \ {p}) ∧
      (p = a ∨ p = b) ∧ convexHull ℝ V ∩ segment ℝ a b ⊆ {p}) :
    Leaves (convexHull ℝ V) a b := by
  intro p hp
  have hcomp := Set.Finite.isCompact_convexHull (𝕜 := ℝ) hf
  by_cases hpT : p ∈ convexHull ℝ V
  · obtain ⟨hV, hx, he, hi⟩ := h p hp hpT
    obtain ⟨y, hy, hs⟩ : ∃ y, y ≠ p ∧ segment ℝ p y = segment ℝ a b := by
      rcases he with rfl | rfl
      · exact ⟨b, hab.symm, rfl⟩
      · exact ⟨a, hab, segment_symm ℝ _ _⟩
    have h2 := corner_free hf hV hx hy (by rwa [hs])
    rw [hs] at h2
    rcases h2 with ⟨M, hM⟩ | ⟨M, hM⟩
    · refine ⟨M, M + 1, by linarith, fun d₁ hd => ⟨d₁ - M, by linarith [hd.1],
        fun d s t m η hd' hs ht hm _ _ _ hη _ => ?_⟩⟩
      exact (hM d (by linarith [(abs_lt.1 hd').1]) s hs t ht m hm η hη).trans
        (singleton_subset_iff.2 hp)
    · refine ⟨M - 1, M, by linarith, fun d₁ hd => ⟨M - d₁, by linarith [hd.2],
        fun d s t m η hd' hs ht hm _ _ _ hη _ => ?_⟩⟩
      exact (hM d (by linarith [(abs_lt.1 hd').2]) s hs t ht m hm η hη).trans
        (singleton_subset_iff.2 hp)
  · rcases convex_free (convex_convexHull ℝ _) hcomp hpT with h3 | h3
    · exact leaves_of_top (h3.imp fun _ h3 d hd => clear_of_disjoint hcomp.isClosed (h3 d hd))
    · exact leaves_of_bot (h3.imp fun _ h3 d hd => clear_of_disjoint hcomp.isClosed (h3 d hd))

end QOU.MathlibExt.PL
