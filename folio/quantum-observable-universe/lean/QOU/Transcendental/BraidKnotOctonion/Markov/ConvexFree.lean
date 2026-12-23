/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Apex
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation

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
  obtain ⟨f, r, hf, hr⟩ := geometric_hahn_banach_point_closed hK hc.isClosed hp
  -- tilt the functional so that it changes along the axis
  obtain ⟨C, hC⟩ := hc.isBounded.exists_norm_le
  obtain ⟨g, r', hg, hr', hne⟩ : ∃ (g : (Fin 3 → ℝ) →L[ℝ] ℝ) (r' : ℝ), g p < r' ∧
      (∀ z ∈ K, r' < g z) ∧ g (axisPt 1) ≠ 0 := by
    by_cases h0 : f (axisPt 1) = 0
    · set e : (Fin 3 → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj 2
      set δ := (r - f p) / (2 * (|C| + |p 2| + 1)) with hδ
      have hq : 0 < 2 * (|C| + |p 2| + 1) := by positivity
      have hδ0 : 0 < δ := div_pos (by linarith) hq
      have hδe : δ * (|C| + |p 2| + 1) = (r - f p) / 2 := by
        rw [hδ, div_mul_eq_mul_div, div_eq_div_iff hq.ne' two_ne_zero]; ring
      refine ⟨f + δ • e, r - δ * |C|, ?_, fun z hz => ?_, ?_⟩
      · show f p + δ * p 2 < _
        nlinarith [le_abs_self (p 2), abs_nonneg C, abs_nonneg (p 2)]
      · show _ < f z + δ * z 2
        have h1 : |z 2| ≤ |C| := ((norm_le_pi_norm z 2).trans (hC z hz)).trans (le_abs_self C)
        nlinarith [neg_abs_le (z 2), hr z hz]
      · show f (axisPt 1) + δ * (axisPt 1) 2 ≠ 0
        rw [h0]; simp [axisPt, hδ0.ne']
    · exact ⟨f, r, hf, hr, h0⟩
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
