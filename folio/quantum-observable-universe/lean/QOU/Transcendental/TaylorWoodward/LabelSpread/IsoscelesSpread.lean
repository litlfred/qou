/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.SpreadParity

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `isosceles_spread`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- **From isosceles labels to all labels.** -/
theorem isosceles_spread (H : IsPhase Φ) (g₀₀ : ∀ p, IsoPt p → Good Φ (St 0 0) p) (p : EdgeSpace) (hp : IsoPt p) :
    Good Φ univ p := by
  have g₁₁ : ∀ p, IsoPt p → Good Φ (St 1 1) p := fun p hp => St.up H hp.1 (g₀₀ p hp)
  have g₂₂ : ∀ p, IsoPt p → Good Φ (St 2 2) p := fun p hp => St.up H hp.1 (g₁₁ p hp)
  have g₃₃ : ∀ p, IsoPt p → Good Φ (St 3 3) p := fun p hp => St.up H hp.1 (g₂₂ p hp)
  have g₂₀ : ∀ p, IsoPt p → Good Φ (St 2 0) p := fun p hp => St.down H hp.1 (g₁₁ p hp)
  have g₃₁ : ∀ p, IsoPt p → Good Φ (St 3 1) p := fun p hp => St.down H hp.1 (g₂₂ p hp)
  refine (spread_parity H 0 0 g₀₀ g₂₀ (St.flip H g₂₀) g₂₂ p hp).cases (spread_parity H 1 1 g₁₁ g₃₁ (St.flip H g₃₁) g₃₃ p hp) ?_
  rintro ⟨x, f, a, b, c, d⟩ - ⟨h1, h2, h3, h4⟩
  simp only [mem_setOf_eq, Nat.even_iff] at *
  omega

end Lab

end

end QOU.TaylorWoodward
