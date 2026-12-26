/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Apex
import QOU.Transcendental.BraidKnotOctonion.Markov.SeparateAxis

set_option autoImplicit false

/-!
# A convex obstacle leaves the high points of the axis free, or the deep ones

A compact convex set that misses `p` is separated from `p` by a plane, and the plane can be chosen so that
it meets the axis.

Archimedean step: T3 convex_free

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

variable {p : Fin 3 → ℝ} {K : Set (Fin 3 → ℝ)}

/-- **A convex obstacle leaves the high points of the axis free, or the deep ones.** -/
theorem convex_free (hK : Convex ℝ K) (hc : IsCompact K) (hp : p ∉ K) :
    (∃ d₀ : ℝ, ∀ d, d₀ < d → Disjoint (segment ℝ p (axisPt d)) K) ∨
      ∃ d₀ : ℝ, ∀ d, d < d₀ → Disjoint (segment ℝ p (axisPt d)) K := by
  obtain ⟨g, r', hg, hr', hne⟩ := separate_axis hK hc hp
  have hax : ∀ d, g (axisPt d) = d * g (axisPt 1) := fun d => by
    rw [show axisPt d = d • axisPt 1 by ext i; fin_cases i <;> simp [axisPt], map_smul, smul_eq_mul]
  have free : ∀ d, g (axisPt d) < r' → Disjoint (segment ℝ p (axisPt d)) K := by
    intro d hd
    rw [Set.disjoint_left]
    rintro z ⟨α, β, h1, h2, h3, rfl⟩ hz
    have h4 := hr' _ hz
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h4
    have : α * g p + β * g (axisPt d) ≤ α * r' + β * r' :=
      add_le_add (mul_le_mul_of_nonneg_left hg.le h1) (mul_le_mul_of_nonneg_left hd.le h2)
    rw [← add_mul, h3, one_mul] at this
    linarith
  rcases lt_or_gt_of_ne hne with h | h
  · left
    exact ⟨r' / g (axisPt 1), fun d hd => free d (by rw [hax]; rwa [div_lt_iff_of_neg h] at hd)⟩
  · right
    exact ⟨r' / g (axisPt 1), fun d hd => free d (by rw [hax]; rwa [lt_div_iff₀ h] at hd)⟩

end QOU.MathlibExt.PL
