/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Apex
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation

set_option autoImplicit false

/-!
# A plane that separates a point from a convex set, and meets the axis

A compact convex set that misses `p` is separated from `p` by a linear functional, and the functional
can be tilted so that it changes along the axis.

Archimedean step: T3 separate_axis

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology

variable {p : Fin 3 → ℝ} {K : Set (Fin 3 → ℝ)}

/-- **A compact convex set is separated from a point outside by a functional that changes along the
axis.** -/
theorem separate_axis (hK : Convex ℝ K) (hc : IsCompact K) (hp : p ∉ K) :
    ∃ (g : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (r' : ℝ), g p < r' ∧ (∀ z ∈ K, r' < g z) ∧ g (axisPt 1) ≠ 0 := by
  obtain ⟨f, r, hf, hr⟩ := geometric_hahn_banach_point_closed hK hc.isClosed hp
  -- tilt the functional so that it changes along the axis
  obtain ⟨C, hC⟩ := hc.isBounded.exists_norm_le
  by_cases h0 : f (axisPt 1) = 0
  · set e : (Fin 3 → ℝ) →L[ℝ] ℝ := ContinuousLinearMap.proj 2
    set δ := (r - f p) / (2 * (|C| + |p 2| + 1)) with hδ
    have hq : 0 < 2 * (|C| + |p 2| + 1) := by positivity
    have hδ0 : 0 < δ := div_pos (by linarith) hq
    have hδe : δ * (|C| + |p 2| + 1) = (r - f p) / 2 := by
      rw [hδ, div_mul_eq_mul_div, div_eq_div_iff hq.ne' two_ne_zero]; ring
    refine ⟨(f + δ • e : (Fin 3 → ℝ) →L[ℝ] ℝ), r - δ * |C|, ?_, fun z hz => ?_, ?_⟩
    · show f p + δ * p 2 < _
      nlinarith [le_abs_self (p 2), abs_nonneg C, abs_nonneg (p 2)]
    · show _ < f z + δ * z 2
      have h1 : |z 2| ≤ |C| := ((norm_le_pi_norm z 2).trans (hC z hz)).trans (le_abs_self C)
      nlinarith [neg_abs_le (z 2), hr z hz]
    · show f (axisPt 1) + δ * (axisPt 1) 2 ≠ 0
      rw [h0]; simp [axisPt, hδ0.ne']
  · exact ⟨(f : (Fin 3 → ℝ) →L[ℝ] ℝ), r, hf, hr, h0⟩

end QOU.MathlibExt.PL
