import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.StarMulOfIsRoot

/-!
# sq im ne zero

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `sq_im_ne_zero`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Jones

variable {r : ℕ}

theorem sq_im_ne_zero (hr : 3 ≤ r) {q : ℂ} (hq : IsRoot r q) : (q ^ 2).im ≠ 0 := by
  obtain ⟨s, hs, h⟩ := hq
  have h3 : (3 : ℝ) ≤ r := by exact_mod_cast hr
  have h1 : 0 < Real.sin (2 * Real.pi / r) := by
    refine Real.sin_pos_of_pos_of_lt_pi (div_pos (by linarith [Real.pi_pos]) (by linarith)) ?_
    rw [div_lt_iff₀ (by linarith)]; nlinarith [Real.pi_pos]
  rw [h, Complex.exp_ofReal_mul_I_im]
  rcases hs with rfl | rfl
  · rw [one_mul]; exact h1.ne'
  · rw [neg_one_mul, Real.sin_neg]; exact (neg_neg_of_pos h1).ne

end Jones

end QOU.PathTower
