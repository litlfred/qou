import QOU.MathlibExt.CurveRH.Statement
import QOU.Transcendental.WeilRH.PowerSumsRe

/-!
# The archimedean step: a lower bound on point counts gives the Riemann hypothesis

`curveRH_of_lower_bound`: if `N_{2 m r} ≥ e q ^ (2 m r) - C q ^ (m r)` for one `m > 0`, one
constant `C` and all large `r`, then `CurveRH k F`. No upper bound on `N` is needed.

Statement and conclusion are about integers and `|z|²`; the proof is the one archimedean step of
the Riemann hypothesis for curves. With `N_{2 m r} = [e ∣ 2 m r] e (1 + q ^ (2 m r)) - ∑ α_i ^ (2 m r)`
the hypothesis bounds the real parts of the power sums of `α_i ^ (2 m)` by `C q ^ (m r)`, and
power sums of finitely many complex numbers whose real parts grow subexponentially slower than
`ρ ^ r` have all moduli at most `1` (`norm_le_of_powerSum_re_le`, a compactness argument on the
torus). So `|α_i| ≤ √q`, and the pairing `α_i α_{σ i} = q` forces equality.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial Filter

namespace RiemannRoch

variable {k : Type*} [Field k] [Finite k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

/-- **A lower bound on the point counts gives the Riemann hypothesis.** -/
theorem curveRH_of_lower_bound {m : ℕ} (hm : m ≠ 0) (C : ℝ) (r₀ : ℕ)
    (h : ∀ r, r₀ ≤ r → (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (2 * m * r) -
      C * (Nat.card k : ℝ) ^ (m * r) ≤ placeCount k F (2 * m * r)) : CurveRH k F := by
  obtain ⟨α, hα, hN, σ, hσ⟩ := exists_recipRoots k F ℂ (card_ne_zero_complex k)
    (IsAlgClosed.splits _)
  have hq : (0 : ℝ) < Nat.card k := by exact_mod_cast Nat.card_pos
  have hs : 0 < √(Nat.card k : ℝ) := Real.sqrt_pos.2 hq
  have hs1 : 1 ≤ √(Nat.card k : ℝ) := by
    rw [Real.one_le_sqrt]; exact_mod_cast Nat.card_pos (α := k)
  have hsm : ∀ r, √(Nat.card k : ℝ) ^ (2 * m * r) = (Nat.card k : ℝ) ^ (m * r) := fun r => by
    rw [mul_assoc, pow_mul, Real.sq_sqrt hq.le]
  rw [curveRH_iff_normSq (ne_zero_of_pairing hσ) hα]
  have hnorm : ∀ i, ‖α i‖ = √(Nat.card k : ℝ) := by
    refine norm_eq_sqrt_of_pairing hq α σ (by simpa using hσ) ?_
    refine norm_le_of_powerSum_re_le hs α (Nat.mul_ne_zero two_ne_zero hm) fun ρ hρ => ?_
    have hρ' : 1 < √ρ := by rw [Real.lt_sqrt zero_le_one]; simpa using hρ
    filter_upwards [eventually_const_le_pow C hρ', eventually_ge_atTop r₀,
      eventually_const_le_pow 2 hρ', eventually_const_le_pow (constDeg k F : ℝ) hρ',
      eventually_gt_atTop 0] with r hC hr₀ h2 h3 hr
    have hB0 : (0 : ℝ) ≤ √(Nat.card k : ℝ) ^ (2 * m * r) := by positivity
    have h1 : (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (2 * m * r) -
        √ρ ^ r * √(Nat.card k : ℝ) ^ (2 * m * r) ≤ placeCount k F (2 * m * r) := by
      have := h r hr₀
      rw [← hsm r] at this
      have := mul_le_mul_of_nonneg_right hC hB0
      linarith
    have hpow : (1 : ℝ) ≤ √(Nat.card k : ℝ) ^ (2 * m * r) := one_le_pow₀ hs1
    have hsq : ρ ^ r = √ρ ^ r * √ρ ^ r := by
      rw [← mul_pow, Real.mul_self_sqrt (by linarith)]
    have hre : (∑ i, α i ^ (2 * m * r)).re =
        (if constDeg k F ∣ 2 * m * r then
          (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (2 * m * r)) else 0)
          - placeCount k F (2 * m * r) := by
      have := congrArg Complex.re (hN (2 * m * r) (by positivity))
      have e : ((if constDeg k F ∣ 2 * m * r then
          (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ (2 * m * r)) else 0)).re =
          if constDeg k F ∣ 2 * m * r then
            (constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (2 * m * r)) else 0 := by
        split_ifs
        · rw [show (constDeg k F : ℂ) * (1 + (Nat.card k : ℂ) ^ (2 * m * r)) =
            (((constDeg k F : ℝ) * (1 + (Nat.card k : ℝ) ^ (2 * m * r)) : ℝ) : ℂ) by
              push_cast; rfl, Complex.ofReal_re]
        · rfl
      rw [Complex.sub_re, e, Complex.natCast_re] at this
      linarith
    rw [hre, hsq]
    have hN0 : (0 : ℝ) ≤ placeCount k F (2 * m * r) := Nat.cast_nonneg _
    set A := √ρ ^ r
    set B := √(Nat.card k : ℝ) ^ (2 * m * r)
    have hAB : 0 ≤ A * B := by positivity
    split_ifs
    · have h4 : (constDeg k F : ℝ) ≤ A * B := h3.trans (le_mul_of_one_le_right (by linarith) hpow)
      nlinarith
    · nlinarith
  intro i
  rw [Complex.normSq_eq_norm_sq, hnorm i, Real.sq_sqrt hq.le]

end RiemannRoch
