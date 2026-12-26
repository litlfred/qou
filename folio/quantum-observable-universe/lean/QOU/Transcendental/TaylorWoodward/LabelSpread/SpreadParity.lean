/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.StFlip

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `spread_parity`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- one parity -/
theorem spread_parity (H : IsPhase Φ) (s t : ℕ) (g : ∀ p, IsoPt p → Good Φ (St s t) p) (g₁ : ∀ p, IsoPt p → Good Φ (St (s + 2) t) p)
    (g₂ : ∀ p, IsoPt p → Good Φ (St s (t + 2)) p) (g₃ : ∀ p, IsoPt p → Good Φ (St (s + 2) (t + 2)) p) (p : EdgeSpace)
    (hp : IsoPt p) : Good Φ {N | Even (N.2.2.1 + N.2.2.2.1 + s) ∧ Even (N.2.2.2.2.1 + N.2.2.2.2.2 + t)} p := by
  have r₁ : ∀ p, IsoPt p → Good Φ {N | Even (N.2.2.1 + N.2.2.2.1 + s) ∧ N.2.2.2.2.1 = N.2.2.2.2.2 + t} p := fun p hp =>
    Good.spread H hp.1 hp.2.1 s (fun _ _ c d => c = d + t) (g p hp) (g₁ p hp)
  have r₂ : ∀ p, IsoPt p → Good Φ {N | Even (N.2.2.1 + N.2.2.2.1 + s) ∧ N.2.2.2.2.1 = N.2.2.2.2.2 + (t + 2)} p := fun p hp =>
    Good.spread H hp.1 hp.2.1 s (fun _ _ c d => c = d + (t + 2)) (g₂ p hp) (g₃ p hp)
  have q₁ := (r₁ _ hp).swap23 H (T := {N | N.2.2.1 = N.2.2.2.1 + t ∧ Even (N.2.2.2.2.1 + N.2.2.2.2.2 + s)}) hp.1
    fun _ h => ⟨h.2, h.1⟩
  have q₂ := (r₂ _ hp).swap23 H (T := {N | N.2.2.1 = N.2.2.2.1 + (t + 2) ∧ Even (N.2.2.2.2.1 + N.2.2.2.2.2 + s)}) hp.1
    fun _ h => ⟨h.2, h.1⟩
  have r := Good.spread H hp.swap.1 hp.swap.2.1 t (fun _ _ c d => Even (c + d + s)) q₁ q₂
  exact r.swap23 H hp.swap.1 fun _ h => ⟨h.2, h.1⟩

end Lab

end

end QOU.TaylorWoodward
