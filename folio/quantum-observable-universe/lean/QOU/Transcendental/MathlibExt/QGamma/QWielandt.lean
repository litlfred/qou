import QOU.Transcendental.MathlibExt.QGamma.ExistsBoundQGammaInv

/-!
# `QGamma`, step 11 of 16: `q_wielandt`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 q_wielandt
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

/-- **The `q`-Wielandt theorem.** For `0 < q < 1`, a function holomorphic on `0 < re s` with
`f 1 = 1` and `f (s+1) = [s]_q f s`, bounded on the strip `1 ≤ re s < 2`, is `Γ_q`. -/
theorem q_wielandt (h0 : 0 < q) (h1 : q < 1) {f : ℂ → ℂ}
    (hd : DifferentiableOn ℂ f {s | 0 < s.re}) (hf1 : f 1 = 1)
    (hfe : ∀ s : ℂ, 0 < s.re → f (s + 1) = (1 - (q : ℂ) ^ s) / (1 - q) * f s) {M : ℝ}
    (hb : ∀ s : ℂ, 1 ≤ s.re → s.re < 2 → ‖f s‖ ≤ M) {s : ℂ} (hs : 0 < s.re) :
    f s = qGamma q s := by
  obtain ⟨C, hC⟩ := exists_bound_qGammaInv h0 h1
  have key := eq_const_of_periodic (h := fun s => f s * qGammaInv q s)
    (hd.mul (differentiable_qGammaInv h0 h1).differentiableOn)
    (fun s hs => by
      (try simp only)
      rw [hfe s hs, qGammaInv_shift h0 h1 s]; ring)
    (M := M * C)
    (fun s h2 h3 => by
      rw [norm_mul]
      exact mul_le_mul (hb s h2 h3) (hC s h2) (norm_nonneg _)
        ((norm_nonneg _).trans (hb s h2 h3))) hs
  simp only [hf1, qGammaInv_one h0 h1, mul_one] at key
  have h4 := qGamma_mul_inv h0 h1 hs
  linear_combination qGamma q s * key - f s * h4

end MathlibExt.QGamma
