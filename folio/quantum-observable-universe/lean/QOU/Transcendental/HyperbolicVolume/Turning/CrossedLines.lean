import QOU.Transcendental.HyperbolicVolume.Turning.HalfPlane

/-!
# The lines that a curve crosses turn as much as the curve

Each angle between a line and the curve is taken from the direction at a right angle to the line, so no angle jumps, and the
differences cancel along a period.

Archimedean step: T3 sum_arg_crossed
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.Turning

/-- **The sides that a curve crosses turn as much as the curve.** Let the direction `u i` cross the line of direction `E i`,
and the direction `u (i + 1)` too, from the left to the right. Along a period the lines and the curve have the same total
turning. -/
theorem sum_arg_crossed {u E : ℕ → ℂ} {N : ℕ} (h : ∀ i, (u i / E i).im < 0) (h' : ∀ i, (u (i + 1) / E i).im < 0)
    (hu : u N = u 0) (hE : E N = E 0) :
    ∑ i ∈ Finset.range N, Complex.arg (E (i + 1) / E i) = ∑ i ∈ Finset.range N, Complex.arg (u (i + 1) / u i) := by
  let g : ℕ → ℕ → ℝ := fun i k => arg (I / E k * u i)
  have hg : ∀ i k, (u i / E k).im < 0 → 0 < (I / E k * u i).re := fun i k hi => by
    rw [show I / E k * u i = I * (u i / E k) by ring, I_mul_re]
    linarith
  have e1 : ∀ i, arg (u (i + 1) / u i) = g (i + 1) i - g i i := fun i =>
    arg_div_of_pos (hg _ _ (h i)) (hg _ _ (h' i))
  have e2 : ∀ i, arg (E (i + 1) / E i) = g (i + 1) i - g (i + 1) (i + 1) := fun i => by
    have hinv : ∀ k, (u (i + 1) / E k).im < 0 →
        0 < (-I / u (i + 1) * E k).re ∧ arg (-I / u (i + 1) * E k) = -g (i + 1) k := fun k hk => by
      have p := hg _ _ hk
      have e : -I / u (i + 1) * E k = (I / E k * u (i + 1))⁻¹ := by
        rw [mul_inv, inv_div, div_mul_eq_mul_div, mul_comm, div_eq_mul_inv, div_eq_mul_inv, inv_I]
      rw [e, inv_re, arg_inv, if_neg]
      · exact ⟨div_pos p (normSq_pos.2 fun h0 => by rw [h0] at p; exact lt_irrefl _ p), rfl⟩
      · have := (abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (.inl p))).2
        linarith [Real.pi_pos]
    obtain ⟨p, a⟩ := hinv i (h' i)
    obtain ⟨p', a'⟩ := hinv (i + 1) (h (i + 1))
    rw [arg_div_of_pos p p', a, a']
    ring
  have e3 := Finset.sum_range_sub (fun i => g i i) N
  have e4 : g N N = g 0 0 := by simp only [g, hu, hE]
  rw [e4, sub_self, Finset.sum_sub_distrib] at e3
  simp only [e1, e2, Finset.sum_sub_distrib]
  linarith

end QOU.HyperbolicVolume.Turning
