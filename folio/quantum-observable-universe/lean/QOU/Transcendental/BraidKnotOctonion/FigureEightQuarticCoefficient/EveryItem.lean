import QOU.Transcendental.BraidKnotOctonion.FigureEightQuarticCoefficient.ImV₄₁quartic
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas

/-!
# The Taylor coefficients of the complex volume of the figure-eight knot

If `𝔙' = −v / 2` near `0`, the Taylor coefficients of `𝔙` are those of `v`, shifted by one place and
divided by `−2 n`. With the values of the coefficients of `v` for the figure-eight knot this gives
the truncation of `𝔙` at order four.

Archimedean step: T3 `quartic_every_item`.
-/

namespace QOU.Knot.FigureEightQuarticCoefficient

open QOU.Knot.FigureEightComplexVolume QOU.Knot.FigureEightVolume Filter Topology

/-- **Every item of the page on the quartic truncation.** Write `c f n` for the `n`-th Taylor
coefficient of `f` at `0`. Let `𝔙` be a primitive of `−v / 2` near `0`. Then the coefficient of `𝔙` at
`2 k` is `−(c v (2 k − 1)) / (4 k)` for `k ≥ 1`, in particular `−τ / 4` and `−v₃ / 8` at `2` and `4`;
and if the even coefficients of `v` vanish, the odd coefficients of `𝔙` vanish. For
`τ = −i √3` and `v₃ = −i √3 / 3` the two values are `i √3 / 4` and `i √3 / 24`. The truncation
`Vol + a₂ u² + a₄ u⁴` is even, with the stated imaginary part. -/
theorem quartic_every_item :
    (∀ V v : ℂ → ℂ, (∀ᶠ u in 𝓝 0, HasDerivAt V (-(1 / 2) * v u) u) →
      let c : (ℂ → ℂ) → ℕ → ℂ := fun f n => iteratedDeriv n f 0 / n.factorial
      c V 0 = V 0 ∧ (∀ k : ℕ, 1 ≤ k → c V (2 * k) = -c v (2 * k - 1) / (4 * k)) ∧
      c V 2 = -c v 1 / 4 ∧ c V 4 = -c v 3 / 8 ∧
      ((∀ k, c v (2 * k) = 0) → ∀ k, c V (2 * k + 1) = 0)) ∧
    (tau = -(Complex.I * Real.sqrt 3) ∧ v₃ = -(Complex.I * Real.sqrt 3 / 3)) ∧
    (a₂ = -tau / 4 ∧ a₂ = Complex.I * Real.sqrt 3 / 4) ∧
    (a₄ = -v₃ / 8 ∧ a₄ = Complex.I * Real.sqrt 3 / 24) ∧
    ∀ u : ℂ, V₄₁quartic u = VOL_4_1 + a₂ * u ^ 2 + a₄ * u ^ 4 ∧
      V₄₁quartic (-u) = V₄₁quartic u ∧
      (V₄₁quartic u).im = Real.sqrt 3 / 4 * (u.re ^ 2 - u.im ^ 2) + Real.sqrt 3 / 24 * (u ^ 4).re := by
  have hτ : tau = -(Complex.I * Real.sqrt 3) := by
    unfold tau; apply Complex.ext <;> simp
  have h3 : v₃ = -(Complex.I * Real.sqrt 3 / 3) := by
    unfold v₃; apply Complex.ext <;> simp
  refine ⟨fun V v h => ?_, ⟨hτ, h3⟩, ⟨a₂_eq_neg_tau_div_four, ?_⟩, ⟨a₄_eq_neg_v₃_div_eight, ?_⟩,
    fun u => ⟨rfl, V₄₁quartic_even u, ?_⟩⟩
  · intro c
    have hd : deriv V =ᶠ[𝓝 0] fun u => -(1 / 2) * v u := h.mono fun u hu => hu.deriv
    have hc : ∀ (n : ℕ) (f : ℂ → ℂ), iteratedDeriv n (fun z => -(1 / 2) * f z) =
        fun z => -(1 / 2) * iteratedDeriv n f z := by
      intro n f
      induction n with
      | zero => simp only [iteratedDeriv_zero]
      | succ n ih =>
        rw [iteratedDeriv_succ, ih, iteratedDeriv_succ]
        exact funext fun z => deriv_const_mul_field _
    have step : ∀ n : ℕ, c V (n + 1) = -c v n / (2 * (n + 1)) := by
      intro n
      have e : iteratedDeriv (n + 1) V 0 = -(1 / 2) * iteratedDeriv n v 0 := by
        rw [iteratedDeriv_succ', hd.iteratedDeriv_eq n, hc]
      have hf : ((n.factorial : ℕ) : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr n.factorial_ne_zero
      have hn : ((n : ℂ) + 1) ≠ 0 := by exact_mod_cast n.succ_ne_zero
      change iteratedDeriv (n + 1) V 0 / ((n + 1).factorial : ℕ) =
        -(iteratedDeriv n v 0 / (n.factorial : ℕ)) / (2 * (n + 1))
      rw [e, Nat.factorial_succ, div_eq_div_iff (by push_cast; exact mul_ne_zero hn hf)
        (mul_ne_zero two_ne_zero hn)]
      push_cast
      linear_combination ((n : ℂ) + 1) * iteratedDeriv n v 0 * (mul_inv_cancel₀ hf)
    refine ⟨by simp [c], fun k hk => ?_, ?_, ?_, fun h0 k => ?_⟩
    · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      have := step (2 * j + 1)
      rw [show 2 * (j + 1) = 2 * j + 1 + 1 by ring, this, show 2 * j + 1 + 1 - 1 = 2 * j + 1 by omega]
      push_cast; congr 1; ring
    · rw [step 1]; norm_num
    · rw [step 3]; norm_num
    · rw [step, h0]; simp
  · rw [a₂_eq_neg_tau_div_four, hτ]; ring
  · rw [a₄_eq_neg_v₃_div_eight, h3]; ring
  · exact imV₄₁quartic u

end QOU.Knot.FigureEightQuarticCoefficient
