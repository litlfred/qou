/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.LevelClosure
import Mathlib.Topology.UnitInterval

set_option autoImplicit false

/-!
# Straight-line families of closed braids move continuously

In the straight-line family `LevelClosure.mixP t P₀ P₁` (with levels and heights
`LevelClosure.mixF t`), every coordinate of every edge end is affine in `t`, so the edges move
continuously in `t ∈ [0, 1]`: the hypothesis of `EdgeSystem.deltaEquiv_of_family`.

## What is a THEOREM here

* `LevelClosure.mix_continuous` — the starts and ends of the edges are continuous in `t`.

Archimedean step: T3 mix_continuous
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace LevelClosure

open GeomBraid (closureRect)

/-- **The edges of a straight-line family move continuously.** -/
theorem mix_continuous {n K : ℕ} (x : Fin (K + 1) → ℝ) (P₀ P₁ : Fin n → Fin (K + 1) → ℝ × ℝ)
    (lam₀ lam₁ ζ₀ ζ₁ : Fin n → ℝ) (i : (Fin n × Fin K) ⊕ (Fin n × Fin 5)) :
    Continuous (fun t : unitInterval =>
      lS x (mixP t.1 P₀ P₁) (mixF t.1 lam₀ lam₁) (mixF t.1 ζ₀ ζ₁) i) ∧
    Continuous (fun t : unitInterval =>
      lT x (mixP t.1 P₀ P₁) (mixF t.1 lam₀ lam₁) (mixF t.1 ζ₀ ζ₁) i) := by
  rcases i with ⟨p, k⟩ | ⟨r, j⟩
  · constructor <;> refine continuous_pi fun c => ?_ <;> fin_cases c <;>
      simp [lS, lT, mixP] <;> fun_prop
  · obtain ⟨jv, hj⟩ := j
    constructor <;> refine continuous_pi fun c => ?_ <;>
      interval_cases jv <;> fin_cases c <;> simp [lS, lT, mixF, closureRect] <;> fun_prop

end LevelClosure

end QOU.MathlibExt.PL
