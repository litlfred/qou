/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.ContinuousAng

/-!
# Cutting a round circle into arcs at marked points: `seg_meet`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `seg_meet`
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

/-- Two segments meet only at ends. -/
theorem seg_meet {k k' : ℕ} (hk : k < n) (hk' : k' < n) {s s' : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (hs' : s' ∈ Icc (0 : ℝ) 1) (h : turn c ρ (ang T k s) = turn c ρ (ang T k' s')) :
    (k = k' ∧ s = s') ∨ ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1)) := by
  obtain ⟨m, hm⟩ := (turn_eq_iff hρ.ne').1 h
  have r := ang_range hT hn hk hs
  have r' := ang_range hT hn hk' hs'
  have h1 := ang_mem hT hk hs
  have h1' := ang_mem hT hk' hs'
  have hm1 : (m : ℝ) ≤ 1 := by linarith
  have hm2 : (-1 : ℝ) ≤ m := by linarith
  have hml : -1 ≤ m := by exact_mod_cast hm2
  have hmr : m ≤ 1 := by exact_mod_cast hm1
  rcases (by omega : m = -1 ∨ m = 0 ∨ m = 1) with rfl | rfl | rfl
  · -- the first is at the start, the second at the end
    push_cast at hm
    have e1 : ang T k s = T 0 := by linarith
    have e2 : ang T k' s' = T n := by linarith
    refine Or.inr ⟨ends_of_congr hT hn hk hs (Nat.zero_le n) (m := 0) (by simp [e1]),
      ends_of_congr hT hn hk' hs' le_rfl (m := 0) (by simp [e2])⟩
  · simp only [Int.cast_zero, add_zero] at hm
    rcases lt_trichotomy k k' with hlt | rfl | hlt
    · have a1 : T (k + 1) ≤ T k' := le_of_mono hT hlt hk'.le
      have e1 : ang T k s = T (k + 1) := by linarith
      have e2 : ang T k' s' = T k' := by linarith
      exact Or.inr ⟨Or.inr (ang_eq_right hT hk e1), Or.inl (ang_eq_left hT hk' e2)⟩
    · exact Or.inl ⟨rfl, ang_inj hT hk hm⟩
    · have a1 : T (k' + 1) ≤ T k := le_of_mono hT hlt hk.le
      have e1 : ang T k s = T k := by linarith
      have e2 : ang T k' s' = T (k' + 1) := by linarith
      exact Or.inr ⟨Or.inl (ang_eq_left hT hk e1), Or.inr (ang_eq_right hT hk' e2)⟩
  · push_cast at hm
    have e1 : ang T k s = T n := by linarith
    have e2 : ang T k' s' = T 0 := by linarith
    refine Or.inr ⟨ends_of_congr hT hn hk hs le_rfl (m := 0) (by simp [e1]),
      ends_of_congr hT hn hk' hs' (Nat.zero_le n) (m := 0) (by simp [e2])⟩

end

end Arcs

end MathlibExt.Rado
