/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopDerivLower
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoopDerivClose
import Mathlib.Analysis.NormedSpace.HahnBanach.Extension
import Mathlib.Analysis.Calculus.Deriv.MeanValue

/-!
# A regular closed curve is monotone along a functional on short windows

`IsRegularLoop.exists_window`: there is `δ ∈ (0, 1]` such that for every time `a` some linear
functional increases strictly along `γ` on `[a, a + δ]`. Take `m` a lower bound for `‖γ'‖` and
`δ` such that `γ'` moves less than `m/2` over `δ`; a functional of norm one equal to `‖γ' a‖` at
`γ' a` (Hahn–Banach) then has derivative above `m/2` along `γ` on the window.

Archimedean step: T3 IsRegularLoop.exists_window

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace IsRegularLoop

variable {γ : ℝ → E}

/-- **A regular closed curve is monotone along a functional on short windows.** -/
theorem exists_window (hγ : IsRegularLoop γ) : ∃ δ, 0 < δ ∧ δ ≤ 1 ∧
    ∀ a, ∃ f : E →ₗ[ℝ] ℝ, StrictMonoOn (fun s => f (γ s)) (Icc a (a + δ)) := by
  obtain ⟨m, hm, hmx⟩ := hγ.exists_deriv_lower
  obtain ⟨δ, hδ, hδ1, hclose⟩ := hγ.exists_deriv_close (half_pos hm)
  refine ⟨δ, hδ, hδ1, fun a => ?_⟩
  obtain ⟨g, hg1, hga⟩ := exists_dual_vector ℝ (deriv γ a) (hγ.deriv_ne_zero a)
  refine ⟨(g : E →ₗ[ℝ] ℝ), ?_⟩
  have hd : ∀ x, HasDerivAt (fun s => g (γ s)) (g (deriv γ x)) x := fun x =>
    g.hasFDerivAt.comp_hasDerivAt x (hγ.differentiable x).hasDerivAt
  refine strictMonoOn_of_hasDerivWithinAt_pos (convex_Icc _ _)
    (fun x _ => (hd x).continuousAt.continuousWithinAt) (fun x _ => (hd x).hasDerivWithinAt)
    (fun x hx => ?_)
  have hx' := interior_subset hx
  have hc := hclose a x (by rw [abs_le]; constructor <;> linarith [hx'.1, hx'.2])
  have hle : |g (deriv γ x - deriv γ a)| ≤ ‖deriv γ x - deriv γ a‖ := by
    have := g.le_opNorm (deriv γ x - deriv γ a)
    rwa [hg1, one_mul, Real.norm_eq_abs] at this
  rw [map_sub] at hle
  have hga' : g (deriv γ a) = ‖deriv γ a‖ := by simpa using hga
  have := hmx a
  show 0 < g (deriv γ x)
  linarith [(abs_le.mp hle).1]

end IsRegularLoop

end QOU.MathlibExt.PL
