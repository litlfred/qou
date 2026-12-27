import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothApproximation
import QOU.Transcendental.MathlibExt.KhesinClosed.DiscIndependence
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# Every closed curve bounds a disc: `ring_eq_ring`

One step towards `exists_isDisc`; see `DiscExists.lean`.

Archimedean step: T1 ring_eq_ring
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

/-- Points in polar coordinates agree only in the obvious cases. -/
lemma ring_eq_ring {r r' s s' : ℝ} (hr : 0 ≤ r) (hr' : 0 ≤ r') (hs : s ∈ Icc (0 : ℝ) 1)
    (hs' : s' ∈ Icc (0 : ℝ) 1) (h : ring 0 r s = ring 0 r' s') :
    r = r' ∧ (r = 0 ∨ s = s' ∨ (s = 0 ∧ s' = 1) ∨ (s = 1 ∧ s' = 0)) := by
  have h1 : r = r' := by
    rw [← norm_ring_sub (z := 0) hr s, h, norm_ring_sub hr']
  refine ⟨h1, ?_⟩
  subst h1
  by_cases h0 : r = 0
  · exact Or.inl h0
  right
  have h2 : (Circle.exp (2 * Real.pi * s) : ℂ) = Circle.exp (2 * Real.pi * s') := by
    simp only [ring, zero_add] at h
    exact mul_left_cancel₀ (Complex.ofReal_ne_zero.2 h0) h
  obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 (Circle.ext h2)
  have h3 : s = s' + m := by
    have := Real.pi_pos
    have h4 : 2 * Real.pi * s = 2 * Real.pi * (s' + m) := by linarith
    exact mul_left_cancel₀ (by positivity) h4
  have h5 : (-2 : ℝ) < m ∧ (m : ℝ) < 2 := ⟨by linarith [hs.1, hs'.2], by linarith [hs.2, hs'.1]⟩
  have h6 : -2 < m ∧ m < 2 := ⟨by exact_mod_cast h5.1, by exact_mod_cast h5.2⟩
  have h7 : m = -1 ∨ m = 0 ∨ m = 1 := by omega
  rcases h7 with rfl | rfl | rfl
  · push_cast at h3
    exact Or.inr (Or.inl ⟨by linarith [hs.1, hs'.2], by linarith [hs.1, hs'.2]⟩)
  · exact Or.inl (by simpa using h3)
  · push_cast at h3
    exact Or.inr (Or.inr ⟨by linarith [hs.2, hs'.1], by linarith [hs.2, hs'.1]⟩)

end MathlibExt.KhesinClosed
