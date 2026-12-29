/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.SegInjOn

/-!
# Cutting a round circle into arcs at marked points

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (circle segments).

A round circle `{c + ρ e^{2π i u}}` is cut at the turns `T 0 < T 1 < … < T n = T 0 + 1`. Segment
`k < n` is the arc from turn `T k` to turn `T (k + 1)`, run at constant speed over `[0, 1]`. The
segments cover the circle, each is an arc when `n ≥ 2`, two of them meet only at ends, and a point
whose turn is congruent to a mark meets every segment only at an end.

No axiom, no `sorry`.

The earlier results, one per module, are in `CircleSegments/`.

Archimedean step: T3 `exists_seg`
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

variable {T : ℕ → ℝ} {n : ℕ}

section

variable (hT : ∀ k < n, T k < T (k + 1))

include hT

variable (hn : T n = T 0 + 1)

include hn

variable {c : ℂ} {ρ : ℝ} (hρ : 0 < ρ)

include hρ

/-- The segments cover the circle. -/
theorem exists_seg (h1 : 1 ≤ n) {z : ℂ} (hz : z ∈ Metric.sphere c ρ) :
    ∃ k < n, ∃ s ∈ Icc (0 : ℝ) 1, turn c ρ (ang T k s) = z := by
  obtain ⟨u, hu, rfl⟩ := exists_turn c ρ (T 0) hz
  set k := Nat.findGreatest (fun k => T k ≤ u) (n - 1)
  have hk : k < n := by have := Nat.findGreatest_le (P := fun k => T k ≤ u) (n - 1); omega
  have hTk : T k ≤ u := Nat.findGreatest_spec (P := fun k => T k ≤ u) (Nat.zero_le _) hu.1
  have hTk1 : u < T (k + 1) := by
    by_contra hc
    push_neg at hc
    rcases Nat.lt_or_ge (k + 1) n with h | h
    · have := Nat.le_findGreatest (P := fun k => T k ≤ u) (m := k + 1) (n := n - 1) (by omega) hc
      omega
    · have e : k + 1 = n := by omega
      rw [e, hn] at hc
      linarith [hu.2]
  have hpos := hT k hk
  refine ⟨k, hk, (u - T k) / (T (k + 1) - T k), ⟨?_, ?_⟩, ?_⟩
  · exact div_nonneg (by linarith) (by linarith)
  · rw [div_le_one (by linarith)]; linarith
  · congr 1
    simp only [ang]
    rw [div_mul_cancel₀ _ (by linarith : T (k + 1) - T k ≠ 0)]
    ring

end

end Arcs

end MathlibExt.Rado
