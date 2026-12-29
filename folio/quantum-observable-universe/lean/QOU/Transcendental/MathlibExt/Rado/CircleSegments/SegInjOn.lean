/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.SegMeet

/-!
# Cutting a round circle into arcs at marked points: `seg_injOn`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `seg_injOn`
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

/-- With at least two marks, each segment is injective. -/
theorem seg_injOn (h2 : 2 ≤ n) {k : ℕ} (hk : k < n) :
    InjOn (fun s => turn c ρ (ang T k s)) (Icc 0 1) := by
  intro s hs s' hs' h
  obtain ⟨m, hm⟩ := (turn_eq_iff hρ.ne').1 h
  have h1 := ang_mem hT hk hs
  have h1' := ang_mem hT hk hs'
  -- the segment spans less than a whole turn
  have hlen : T (k + 1) - T k < 1 := by
    rcases Nat.lt_or_ge 0 k with hk0 | hk0
    · have := lt_of_mono hT hk0 hk.le
      have := le_of_mono hT (by omega : k + 1 ≤ n) le_rfl
      linarith
    · obtain rfl : k = 0 := by omega
      have := lt_of_mono hT (by omega : 1 < n) le_rfl
      linarith
  have hm1 : (m : ℝ) < 1 := by linarith
  have hm2 : (-1 : ℝ) < m := by linarith
  have hm0 : m = 0 := by
    have a : -1 < m := by exact_mod_cast hm2
    have b : m < 1 := by exact_mod_cast hm1
    omega
  subst hm0
  exact ang_inj hT hk (by simpa using hm)

end

end Arcs

end MathlibExt.Rado
