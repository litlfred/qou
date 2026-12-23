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
torus). So `|α_i|² ≤ q`, and the pairing `α_i α_{σ i} = q` forces equality.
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
  have hs1 : (1 : ℝ) ≤ Nat.card k := by exact_mod_cast Nat.card_pos (α := k)
  rw [curveRH_iff_normSq (ne_zero_of_pairing hσ) hα]
  refine normSq_eq_of_pairing hq α σ (by simpa using hσ) fun i => ?_
  rw [Complex.normSq_eq_norm_sq, ← norm_pow]
  refine norm_le_of_powerSum_re_le hq (fun i => α i ^ 2) hm (fun ρ hρ => ?_) i
  simp only [← pow_mul]
  obtain ⟨τ, hτ1, hτ⟩ : ∃ τ : ℝ, 1 < τ ∧ τ * τ ≤ ρ := by
    set t := (ρ - 1) / (ρ + 2)
    have hd : 0 < ρ + 2 := by linarith
    have ht0 : 0 < t := div_pos (by linarith) hd
    have ht1 : t < 1 := (div_lt_one hd).2 (by linarith)
    have ht3 : 3 * t ≤ ρ - 1 := by
      rw [mul_div_assoc', div_le_iff₀ hd]; nlinarith
    exact ⟨1 + t, by linarith, by nlinarith⟩
  filter_upwards [eventually_const_le_pow C hτ1, eventually_ge_atTop r₀,
    eventually_const_le_pow 2 hτ1, eventually_const_le_pow (constDeg k F : ℝ) hτ1,
    eventually_gt_atTop 0] with r hC hr₀ h2 h3 hr
  rw [show 2 * (m * r) = 2 * m * r by ring]
  have hB0 : (0 : ℝ) ≤ (Nat.card k : ℝ) ^ (m * r) := by positivity
  have hτ0 : (0 : ℝ) ≤ τ ^ r := by positivity
  have h1 : (constDeg k F : ℝ) * (Nat.card k : ℝ) ^ (2 * m * r) -
      τ ^ r * (Nat.card k : ℝ) ^ (m * r) ≤ placeCount k F (2 * m * r) := by
    have := h r hr₀
    have := mul_le_mul_of_nonneg_right hC hB0
    linarith
  have hpow : (1 : ℝ) ≤ (Nat.card k : ℝ) ^ (m * r) := one_le_pow₀ hs1
  have hρr : τ ^ r * τ ^ r ≤ ρ ^ r := by
    rw [← mul_pow]; exact pow_le_pow_left₀ (by positivity) hτ r
  have hsplit : (Nat.card k : ℝ) ^ (2 * m * r) =
      (Nat.card k : ℝ) ^ (m * r) * (Nat.card k : ℝ) ^ (m * r) := by
    rw [← pow_add]; ring_nf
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
  rw [hre]
  have hN0 : (0 : ℝ) ≤ placeCount k F (2 * m * r) := Nat.cast_nonneg _
  set A := τ ^ r
  set B := (Nat.card k : ℝ) ^ (m * r)
  have hAB : 0 ≤ A * B := by positivity
  have hρB : A * A * B ≤ ρ ^ r * B := mul_le_mul_of_nonneg_right hρr hB0
  split_ifs
  · have h4 : (constDeg k F : ℝ) ≤ A * B := h3.trans (le_mul_of_one_le_right (by linarith) hpow)
    have h5 : 2 * (A * B) ≤ A * A * B := by nlinarith
    rw [hsplit] at h1 ⊢
    nlinarith
  · nlinarith

end RiemannRoch
