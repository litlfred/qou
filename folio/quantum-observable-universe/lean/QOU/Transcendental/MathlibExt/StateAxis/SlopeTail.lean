import QOU.Transcendental.MathlibExt.StateAxis.HasDerivUpper

/-!
# The two exponents far out on a diagonal

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 slope_tail
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

/-- **Linear decay along a diagonal.** The line `z₁ + s(−1 + i)`, `s ≥ 0`, has `Re z + Im z` constant, so the slope of `upper`
is a constant plus a bounded function of `e^{πiz}`, which only decreases in size. The same for `lower` along
`z₁ + s(1 − i)`. -/
theorem slope_tail (A : ℕ) (m : ℝ) {z₁ : ℂ} {κ : ℝ} :
    (0 < z₁.im → (∀ E : ℂ, ‖E‖ ≤ Real.exp (-(Real.pi * z₁.im)) →
        A * Real.pi / 2 * (z₁.re + z₁.im) - Real.pi * m + 3 / 2 * ((1 + I) * log (1 + E)).re ≤ -κ) →
      ∀ s : ℝ, 0 ≤ s → upper A m (z₁ + s * (-1 + I)) ≤ upper A m z₁ - κ * s) ∧
    (z₁.im < 0 → (∀ E : ℂ, ‖E‖ ≤ Real.exp (Real.pi * z₁.im) →
        κ ≤ -(A * Real.pi / 2 * (z₁.re + z₁.im)) - Real.pi * m + 3 / 2 * ((1 + I) * log (1 + E)).re) →
      ∀ s : ℝ, 0 ≤ s → lower A m (z₁ + s * (1 - I)) ≤ lower A m z₁ - κ * s) := by
  have pi := Real.pi_pos
  -- a function with derivative at most `-κ`
  have gen : ∀ {f f' : ℝ → ℝ}, (∀ s, 0 ≤ s → HasDerivAt f (f' s) s ∧ f' s ≤ -κ) → ∀ s, 0 ≤ s → f s ≤ f 0 - κ * s := by
    intro f f' h s hs
    have := (convex_Icc (0 : ℝ) s).image_sub_le_mul_sub_of_deriv_le (f := f) (C := -κ)
      (fun x hx => (h x hx.1).1.continuousAt.continuousWithinAt)
      (fun x hx => (h x (interior_subset hx).1).1.differentiableAt.differentiableWithinAt)
      (fun x hx => by rw [(h x (interior_subset hx).1).1.deriv]; exact (h x (interior_subset hx).1).2)
      0 ⟨le_rfl, hs⟩ s ⟨hs, le_rfl⟩ hs
    linarith
  constructor
  · intro h0 hE s hs
    have g := gen (f := fun s : ℝ => upper A m (z₁ + s * (-1 + I))) (fun s hs => by
      have im : (z₁ + s * (-1 + I)).im = z₁.im + s := by simp
      have re : (z₁ + s * (-1 + I)).re = z₁.re - s := by simp; ring
      refine ⟨(hasDerivAt_upper A m (z₀ := z₁) (V := -1 + I)).1 (by rw [im]; linarith), ?_⟩
      refine le_trans (le_of_eq ?_) (hE (exp (Real.pi * I * (z₁ + s * (-1 + I)))) ?_)
      · rw [upperDer]
        generalize hz : z₁ + s * (-1 + I) = z at *
        generalize log (1 + exp (Real.pi * I * z)) = L
        rw [show (-1 + I) * (-(3 / 2 * I * L) - A * Real.pi / 2 * z + Real.pi * m) = ((3 / 2 : ℝ) : ℂ) * ((1 + I) * L) +
          ((A * Real.pi / 2 : ℝ) : ℂ) * ((1 - I) * z) + ((Real.pi * m : ℝ) : ℂ) * (-1 + I) by
            push_cast; linear_combination (-(3 / 2) * L) * I_sq, add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul,
          show ((1 - I) * z).re = z₁.re + z₁.im by simp [sub_mul, re, im]; ring]
        simp; ring
      · rw [norm_exp, show (Real.pi * I * (z₁ + s * (-1 + I)) : ℂ) = ((Real.pi : ℝ) : ℂ) * (I * (z₁ + s * (-1 + I))) by ring,
          re_ofReal_mul, I_mul_re, im]
        exact Real.exp_le_exp.2 (by nlinarith)) s hs
    simpa using g
  · intro h0 hE s hs
    have g := gen (f := fun s : ℝ => lower A m (z₁ + s * (1 - I))) (fun s hs => by
      have im : (z₁ + s * (1 - I)).im = z₁.im - s := by simp; ring
      have re : (z₁ + s * (1 - I)).re = z₁.re + s := by simp
      refine ⟨(hasDerivAt_upper A m (z₀ := z₁) (V := 1 - I)).2 (by rw [im]; linarith), ?_⟩
      refine le_trans (le_of_eq ?_) (neg_le_neg (hE (exp (-(Real.pi * I * (z₁ + s * (1 - I))))) ?_))
      · rw [lowerDer]
        generalize hz : z₁ + s * (1 - I) = z at *
        generalize log (1 + exp (-(Real.pi * I * z))) = L
        rw [show (1 - I) * (-(3 / 2 * I * L) + A * Real.pi / 2 * z + Real.pi * m) = ((-(3 / 2) : ℝ) : ℂ) * ((1 + I) * L) +
          ((A * Real.pi / 2 : ℝ) : ℂ) * ((1 - I) * z) + ((Real.pi * m : ℝ) : ℂ) * (1 - I) by
            push_cast; linear_combination ((3 / 2) * L) * I_sq, add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul,
          show ((1 - I) * z).re = z₁.re + z₁.im by simp [sub_mul, re, im]; ring]
        simp; ring
      · rw [norm_exp, show (-(Real.pi * I * (z₁ + s * (1 - I))) : ℂ) = ((-Real.pi : ℝ) : ℂ) * (I * (z₁ + s * (1 - I))) by
          push_cast; ring, re_ofReal_mul, I_mul_re, im]
        exact Real.exp_le_exp.2 (by nlinarith)) s hs
    simpa using g

end Complex.StateAxis
