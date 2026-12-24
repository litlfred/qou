import QOU.Transcendental.BraidKnotOctonion.RivinConcavity

/-!
# `RivinConcavity`, step 2 of 10: `cot_quadratic_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.RivinConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cot_quadratic_pos
-/

namespace QOU.Knot.Rivin

open Real

/-- **Rivin concavity for one ideal tetrahedron** — the Hessian of
`Λ(α)+Λ(β)+Λ(γ)` is negative definite on the tangent space of the constraint.

Given positive angles summing to `π` and a tangent vector `u + v + w = 0` that
is not zero,

    `cot α·u² + cot β·v² + cot γ·w²  >  0`.

Note the hypothesis is `¬(u = 0 ∧ v = 0)`, which under `u + v + w = 0` is
exactly `(u, v, w) ≠ 0`.

No case analysis on which angle is obtuse: the sum-of-squares identity absorbs
it. -/
theorem cot_quadratic_pos {α β γ u v w : ℝ}
    (hα : 0 < α) (hβ : 0 < β) (hγ : 0 < γ) (hsum : α + β + γ = π)
    (htan : u + v + w = 0) (hne : ¬(u = 0 ∧ v = 0)) :
    0 < cotQuadratic α β γ u v w := by
  -- the three sines are positive
  have hsa : 0 < Real.sin α := sin_pos_of_sum_pi hα hβ hγ hsum
  have hsb : 0 < Real.sin β := sin_pos_of_sum_pi hβ hα hγ (by linarith)
  have hsg : 0 < Real.sin γ := sin_pos_of_sum_pi hγ hα hβ (by linarith)
  -- expand `sin γ` and `cos γ` through `γ = π − (α + β)`
  have hγeq : γ = π - (α + β) := by linarith
  have hsgx : Real.sin γ = Real.sin α * Real.cos β + Real.cos α * Real.sin β := by
    rw [hγeq, Real.sin_pi_sub, Real.sin_add]
  have hcgx : Real.cos γ = Real.sin α * Real.sin β - Real.cos α * Real.cos β := by
    rw [hγeq, Real.cos_pi_sub, Real.cos_add]; ring
  have hw : w = -(u + v) := by linarith
  -- the identity
  have hid : cotQuadratic α β γ u v w
      * (Real.sin α * Real.sin β * Real.sin γ)
      = (Real.cos α * Real.sin β * u - Real.sin α * Real.cos β * v) ^ 2
        + (Real.sin α * Real.sin β) ^ 2 * (u + v) ^ 2 := by
    unfold cotQuadratic
    rw [hw, hsgx, hcgx]
    exact sos_identity _ _ _ _ _ _ hsa.ne' hsb.ne' (by rw [← hsgx]; exact hsg.ne')
  -- the numerator is strictly positive
  have hnum : 0 < (Real.cos α * Real.sin β * u - Real.sin α * Real.cos β * v) ^ 2
      + (Real.sin α * Real.sin β) ^ 2 * (u + v) ^ 2 := by
    rcases eq_or_lt_of_le (by positivity :
        (0:ℝ) ≤ (Real.cos α * Real.sin β * u - Real.sin α * Real.cos β * v) ^ 2
          + (Real.sin α * Real.sin β) ^ 2 * (u + v) ^ 2) with h | h
    · -- if it vanished, both squares vanish and `(u, v) = 0`
      exfalso
      have h1 : (Real.cos α * Real.sin β * u - Real.sin α * Real.cos β * v) ^ 2 = 0 := by
        nlinarith [sq_nonneg (Real.cos α * Real.sin β * u - Real.sin α * Real.cos β * v),
          sq_nonneg (u + v), mul_pos hsa hsb, sq_nonneg (Real.sin α * Real.sin β)]
      have h2 : (Real.sin α * Real.sin β) ^ 2 * (u + v) ^ 2 = 0 := by
        nlinarith [sq_nonneg (Real.cos α * Real.sin β * u - Real.sin α * Real.cos β * v),
          sq_nonneg (u + v), sq_nonneg (Real.sin α * Real.sin β)]
      have huv : u + v = 0 := by
        have hab : (Real.sin α * Real.sin β) ^ 2 ≠ 0 := by positivity
        have := mul_eq_zero.mp h2
        rcases this with h' | h'
        · exact absurd h' hab
        · exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h'
      have hv : v = -u := by linarith
      have h1' : Real.cos α * Real.sin β * u - Real.sin α * Real.cos β * v = 0 :=
        pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h1
      rw [hv] at h1'
      -- `u · sin γ = 0`
      have : u * Real.sin γ = 0 := by rw [hsgx]; linarith [h1']
      have hu : u = 0 := by
        rcases mul_eq_zero.mp this with h' | h'
        · exact h'
        · exact absurd h' hsg.ne'
      exact hne ⟨hu, by rw [hv, hu]; ring⟩
    · exact h
  -- divide
  have hden : 0 < Real.sin α * Real.sin β * Real.sin γ := by positivity
  nlinarith [hid, hnum, hden]

end QOU.Knot.Rivin
