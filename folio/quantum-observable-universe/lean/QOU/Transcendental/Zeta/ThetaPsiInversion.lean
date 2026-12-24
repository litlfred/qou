import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable
import QOU.Transcendental.Zeta.ThetaPoissonCut

/-!
# The inversion law of the theta tail `ψ`

For `t > 0` let `ψ(t) = Σ_{n ≥ 1} exp(−π n² t)`. Then
`ψ(1/t) = √t ψ(t) + (√t − 1)/2`. It is the Poisson cut (`ThetaPoissonCut`) read on the one-sided
tail: `θ = 1 + 2ψ`. This is the input that folds the Mellin integral of `ψ` over `(0, 1)` onto
`(1, ∞)` in Riemann's proof, and so continues `Γ_ℝ(s) ζ(s)` to the strip.

Literature: Riemann (1859); Edwards §1.6. Archimedean step: T3 `psi_inversion`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.ThetaPsiInversion

/-- **Inversion law of the theta tail.** -/
theorem psi_inversion {t : ℝ} (ht : 0 < t) :
    ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * (1 / t))) =
      Real.sqrt t * ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * t))
        + (Real.sqrt t - 1) / 2 := by
  -- one-sided summability from the two-sided series
  have hsumℤ : ∀ {b : ℝ}, 0 < b →
      Summable (fun n : ℤ => Real.exp (-Real.pi * b * (n : ℝ) ^ 2)) := by
    intro b hb
    have h := (summable_jacobiTheta₂_term_iff 0 (Complex.I * b)).2 (by simpa using hb)
    have h2 := summable_norm_iff.2 h
    have h3 : (fun n : ℤ => ‖jacobiTheta₂_term n 0 (Complex.I * b)‖) =
        fun n : ℤ => Real.exp (-Real.pi * b * (n : ℝ) ^ 2) := by
      funext n
      rw [norm_jacobiTheta₂_term]; simp; ring_nf
    rwa [h3] at h2
  -- θ(b) = 1 + 2 ψ(b)
  have hθ : ∀ {b : ℝ}, 0 < b →
      ∑' n : ℤ, Real.exp (-Real.pi * b * (n : ℝ) ^ 2) =
        1 + 2 * ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * b)) := by
    intro b hb
    have hs := hsumℤ hb
    set f : ℤ → ℝ := fun n => Real.exp (-Real.pi * b * (n : ℝ) ^ 2) with hf
    have hf1 : Summable (fun n : ℕ => f n) := hs.comp_injective Nat.cast_injective
    have hf2 : Summable (fun n : ℕ => f (-((n : ℤ) + 1))) :=
      hs.comp_injective (i := fun n : ℕ => -((n : ℤ) + 1)) (fun x y h => by
        have h' : -((x : ℤ) + 1) = -((y : ℤ) + 1) := h
        omega)
    have hT := tsum_of_nat_of_neg_add_one hf1 hf2
    have e1 : ∀ n : ℕ, f (-((n : ℤ) + 1)) = Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * b)) := by
      intro n; simp only [hf]; push_cast; ring_nf
    have e2 : ∀ n : ℕ, f ((n + 1 : ℕ) : ℤ) = Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * b)) := by
      intro n; simp only [hf]; push_cast; ring_nf
    have hz : (∑' n : ℕ, f n) = 1 + ∑' n : ℕ, Real.exp (-(Real.pi * (((n : ℝ) + 1) ^ 2) * b)) := by
      rw [hf1.tsum_eq_zero_add]
      simp only [hf]; simp
      exact tsum_congr fun n => by push_cast; ring_nf
    rw [hT, hz]
    simp_rw [e1]
    ring
  have key := Real.tsum_exp_neg_mul_int_sq ht
  rw [hθ ht, show (-Real.pi / t) = -Real.pi * (1 / t) by ring, hθ (one_div_pos.2 ht)] at key
  have hsq : 0 < Real.sqrt t := Real.sqrt_pos.2 ht
  have hr : t ^ (1 / 2 : ℝ) = Real.sqrt t := (Real.sqrt_eq_rpow t).symm
  rw [hr] at key
  field_simp at key
  simp only [mul_one_div]
  nlinarith [key]

end QOU.Transcendental.Zeta.ThetaPsiInversion
