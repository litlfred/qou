/-
Adapted from Mathlib `Mathlib/Analysis/Real/Pi/Irrational.lean`
(Copyright (c) 2022 Bhavik Mehta, Apache 2.0); the proofs there are private.
-/
import QOU.Transcendental.Analysis.PiSqIrrational.EvalIdentity
import QOU.Transcendental.Analysis.PiSqIrrational.IPos
import QOU.Transcendental.Analysis.PiSqIrrational.ILe
import Mathlib.Topology.Algebra.Order.Floor

/-!
# `π²` is irrational (Legendre 1794)

Cartwright's integrals `I n θ = ∫_{-1}^{1} (1 − x²)ⁿ cos(xθ) dx` satisfy
`I n θ · θ^{2n+1} = n! · (S n(θ²)·sin θ + θ·C n(θ²)·cos θ)` with integer polynomials `S n`, `C n`
of degree at most `n`. At `θ = π/2` the cosine term vanishes, and `S n(π²/4)` is a polynomial in
`π²`. If `π² = a/b`, then `(4b)ⁿ·S n(a/(4b))` is an integer, equal to `(π/2)·aⁿ/n!·I n (π/2)`,
which is positive and tends to `0`: a contradiction.

The steps are split one per module under `PiSqIrrational/`. Used by `QOU.Nuclear.SpacingVolumeRulesExcluded` (bean `qou-djv9`) to discharge its hypothesis that
`π²` is not a ratio of integers.

Archimedean step: T3 irrational_pi_sq
-/

noncomputable section

open intervalIntegral MeasureTheory.MeasureSpace Set Polynomial Real
open scoped Nat

namespace QOU.Transcendental.PiSqIrrational

variable {n : ℕ} {θ : ℝ}

/-- `π²` is irrational (Legendre 1794). -/
theorem irrational_pi_sq : Irrational (π ^ 2) := by
  rw [Irrational]
  rintro ⟨q, hq⟩
  set a : ℤ := q.num
  set b : ℕ := q.den
  have hb : 0 < b := q.pos
  have hab : π ^ 2 = a / b := by rw [← hq]; exact_mod_cast (Rat.num_div_den q).symm
  have ha : (0 : ℝ) < a := by
    have : 0 < (a : ℝ) / b := hab ▸ by positivity
    rwa [lt_div_iff₀ (by positivity), zero_mul] at this
  set θ : ℝ := π / 2
  have hθ : 0 < θ := pi_div_two_pos
  have hθ2 : θ ^ 2 = a / (4 * b : ℤ) := by
    simp only [θ, div_pow, hab]; push_cast; field_simp; ring
  have j : ∀ᶠ n : ℕ in Filter.atTop, θ * ((a : ℝ) ^ n / n !) * 2 < 1 := by
    have := ((FloorSemiring.tendsto_pow_div_factorial_atTop (a : ℝ)).const_mul (θ * 2))
    rw [mul_zero] at this
    filter_upwards [this.eventually_lt_const (show (0 : ℝ) < 1 by norm_num)] with n hn
    linarith [show θ * ((a : ℝ) ^ n / n !) * 2 = θ * 2 * ((a : ℝ) ^ n / n !) by ring]
  obtain ⟨n, hn⟩ := j.exists
  have hx : ((4 * b : ℤ) : ℝ) * θ ^ 2 = a := by
    rw [hθ2]; field_simp
  obtain ⟨z, hz⟩ := QOU.Arithmetic.CartwrightPolynomials.is_integer a (4 * b)
    (QOU.Arithmetic.CartwrightPolynomials.sinPolySq_natDegree_le n) hx
  have e := sinPolySq_add_cosPolySq_eval θ n
  rw [cos_pi_div_two, sin_pi_div_two, mul_zero, mul_one, add_zero] at e
  have key : θ * ((a : ℝ) ^ n / n !) * I n θ = z := by
    rw [← hz]
    have h4b : ((4 * b : ℤ) : ℝ) ^ n * θ ^ (2 * n) = (a : ℝ) ^ n := by
      rw [pow_mul, ← mul_pow, hx]
    have hfac : (n ! : ℝ) ≠ 0 := by positivity
    field_simp
    calc θ * (a : ℝ) ^ n * I n θ
        = θ * (((4 * b : ℤ) : ℝ) ^ n * θ ^ (2 * n)) * I n θ := by rw [h4b]
      _ = ((4 * b : ℤ) : ℝ) ^ n * (I n θ * θ ^ (2 * n + 1)) := by ring
      _ = _ := by rw [e]; ring
  have hpos : (0 : ℝ) < z := by
    rw [← key]; have := I_pos (n := n); positivity
  have hlt : (z : ℝ) < 1 := by
    rw [← key]
    calc θ * ((a : ℝ) ^ n / n !) * I n θ ≤ θ * ((a : ℝ) ^ n / n !) * 2 :=
          mul_le_mul_of_nonneg_left (I_le n) (by positivity)
      _ < 1 := hn
  norm_cast at hpos hlt
  omega

end QOU.Transcendental.PiSqIrrational
