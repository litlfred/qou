/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatPhase.Faces4Cont

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `Signs.nhds`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

/-- the signs do not change near a flat tetrahedron -/
theorem Signs.nhds (F : Faces4 y₀) (S : Signs y₀ p q r) : ∀ᶠ y in 𝓝 y₀, gram y = 0 → Signs y p q r := by
  obtain ⟨c1, c2, c3, -, -, -⟩ := F.cont
  have half : ∀ {f : EdgeSpace → ℝ} {v : ℝ}, ContinuousAt f y₀ → f y₀ = v → ∀ᶠ y in 𝓝 y₀, |f y - v| < 1 := fun {f v} hf hv => by
    have := (hf.sub_const (f y₀)).abs
    have h := this.eventually (gt_mem_nhds (by simp : |f y₀ - f y₀| < 1))
    rwa [hv] at h
  filter_upwards [isOpen_faces4.mem_nhds F, half c1 S.c01, half c2 S.c02, half c3 S.c12] with y hF h1 h2 h3 g
  obtain ⟨p', q', r', T⟩ := flat_signs hF g
  have key : ∀ {u v : ℝ}, (u = 1 ∨ u = -1) → (v = 1 ∨ v = -1) → |u - v| < 1 → u = v := fun hu hv h => by
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl <;> first | rfl | (exfalso; norm_num [abs_of_pos, abs_of_neg] at h)
  rw [T.c01] at h1; rw [T.c02] at h2; rw [T.c12] at h3
  obtain rfl := key T.hp S.hp h1
  obtain rfl := key T.hq S.hq h2
  obtain rfl := key T.hr S.hr h3
  exact T

end EdgeSpace

end

end QOU.TaylorWoodward
