import QOU.Core.YoungBoundaryExcess
import Mathlib.Analysis.Calculus.Deriv.Abs

/-!
# The derivative of a tent

Archimedean step: T1 hasDerivAt_tent

-- Ref: [biane2001] eq. (1.1) (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

theorem hasDerivAt_tent {t : ℝ} (h1 : t ≠ -1) (h0 : t ≠ 0) (h2 : t ≠ 1) : HasDerivAt tent (tentSlope t) t := by
  have key : ∀ (f : ℝ → ℝ) (f' a b : ℝ), a < t → t < b → (∀ s, a < s → s < b → tent s = f s) → HasDerivAt f f' t →
      HasDerivAt tent f' t := fun f f' a b ha hb h hf =>
    hf.congr_of_eventuallyEq (Filter.eventually_of_mem (Ioo_mem_nhds ha hb) fun s hs => h s hs.1 hs.2)
  rcases lt_trichotomy t (-1) with h | h | h
  · rw [show tentSlope t = 0 by simp [tentSlope, Set.indicator, not_lt.2 h.le, not_lt.2 (h.le.trans (by norm_num : (-1 : ℝ) ≤ 0))]]
    exact key (fun _ => 0) 0 (t - 1) (-1) (by linarith) h
      (fun s _ hs => max_eq_left (by rw [abs_of_neg (by linarith)]; linarith)) (hasDerivAt_const _ _)
  · exact absurd h h1
  rcases lt_trichotomy t 0 with h' | h' | h'
  · rw [show tentSlope t = 1 by simp [tentSlope, Set.indicator, h, h'.le, not_lt.2 h'.le]]
    refine key (fun s => 1 + s) 1 (-1) 0 h h'
      (fun s hs hs' => ?_) ((hasDerivAt_id t).const_add 1)
    unfold tent
    rw [abs_of_neg hs', max_eq_right (by linarith)]; ring
  · exact absurd h' h0
  rcases lt_trichotomy t 1 with h'' | h'' | h''
  · rw [show tentSlope t = -1 by simp [tentSlope, Set.indicator, h', h''.le, not_le.2 h']]
    refine key (fun s => 1 - s) (-1) 0 1 h' h''
      (fun s hs hs' => ?_) ((hasDerivAt_id t).const_sub 1)
    unfold tent
    rw [abs_of_pos hs, max_eq_right (by linarith)]
  · exact absurd h'' h2
  · rw [show tentSlope t = 0 by simp [tentSlope, Set.indicator, not_le.2 h', not_le.2 h'']]
    exact key (fun _ => 0) 0 1 (t + 1) h'' (by linarith)
      (fun s hs _ => max_eq_left (by rw [abs_of_pos (by linarith)]; linarith)) (hasDerivAt_const _ _)

end QOU.Observations.BianeConcentration
