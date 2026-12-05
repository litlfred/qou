import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent
import Mathlib.NumberTheory.ZetaValues
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Analysis.SpecificLimits.Normed

/-!
# `1/(eˣ − 1)` as a partial-fraction sum and as the Bernoulli power series

Bean `qou-l4t2`. First two steps of turning the cited expansion `BlochDefectJetExpansion`
(`QOU.Transcendental.MassTheory.BlochDefectExactJet`) into a theorem. The two-loop Bloch
defect `Δ(x) = Σ_{n ≥ 1}(1 − e^{−nx})/n³` has third derivative `1/(eˣ − 1)`; this file proves
the exact expansion of that third derivative.

* `hasSum_coth`: for `y > 0`, `π coth(πy) − 1/y = Σ_{n ≥ 1} 2y/(y² + n²)`. From Mathlib's
  Mittag-Leffler series for `π cot(πz)` (`cot_series_rep'`) at `z = iy`.
* `hasSum_inv_exp_sub_one`: for `x > 0`, `1/(eˣ − 1) − 1/x + 1/2 = Σ_{n ≥ 1} 2x/(x² + 4π²n²)`.
* `hasSum_bernoulli_inv_exp_sub_one`: for `0 < x < 2π`,
  `1/(eˣ − 1) − 1/x + 1/2 = Σ_{m ≥ 0} B_{2m+2} x^{2m+1}/(2m+2)!`, an exact equality. Proof:
  expand each partial fraction geometrically in `(x/2πn)²`, swap the absolutely convergent
  double sum, and sum over `n` with Euler's `ζ(2k)` (`hasSum_zeta_nat`).

The odd Bernoulli numbers past `B₁` do not appear: that is the inversion parity
(`QOU.Core.BlochDefectJet.jetCoeff_odd_eq_zero`) at the level of `1/(eˣ − 1)`.

-- Ref: [euler1735] L. Euler, De summis serierum reciprocarum (1735).
-- Ref: [dlmf] NIST DLMF §24.2.1, §4.36.3.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace BernoulliInvExpSeries

open Real Complex


theorem mem_integerComplement_of_im (z : ℂ) (h : z.im ≠ 0) : z ∈ integerComplement := by
  rintro ⟨n, hn⟩
  apply h; rw [← hn]; simp

theorem hasSum_coth (y : ℝ) (hy : 0 < y) :
    HasSum (fun n : ℕ => 2 * y / (y ^ 2 + ((n : ℝ) + 1) ^ 2))
      (π * Real.cosh (π * y) / Real.sinh (π * y) - 1 / y) := by
  set z : ℂ := (y : ℂ) * I with hz
  have hzc : z ∈ integerComplement := mem_integerComplement_of_im z (by simp [hz]; exact hy.ne')
  have hs := (Summable_cotTerm hzc).hasSum
  rw [← cot_series_rep' hzc] at hs
  -- each term
  have hterm : ∀ n : ℕ, (1 / (z - ((n : ℂ) + 1)) + 1 / (z + ((n : ℂ) + 1))) =
      -I * ((2 * y / (y ^ 2 + ((n : ℝ) + 1) ^ 2) : ℝ) : ℂ) := by
    intro n
    have h1 : z - ((n : ℂ) + 1) ≠ 0 := by
      intro h; have := congrArg Complex.im h; simp [hz] at this; exact hy.ne' this
    have h2 : z + ((n : ℂ) + 1) ≠ 0 := by
      intro h; have := congrArg Complex.im h; simp [hz] at this; exact hy.ne' this
    have h3 : ((y : ℂ) ^ 2 + ((n : ℂ) + 1) ^ 2) ≠ 0 := by
      have : (0 : ℝ) < y ^ 2 + ((n : ℝ) + 1) ^ 2 := by positivity
      exact_mod_cast this.ne'
    push_cast
    have e : (z - ((n : ℂ) + 1)) * (z + ((n : ℂ) + 1)) = -((y : ℂ) ^ 2 + ((n : ℂ) + 1) ^ 2) := by
      simp only [hz]; ring_nf; rw [I_sq]; ring
    rw [div_add_div _ _ h1 h2, e]
    field_simp
    simp only [hz]; ring_nf
  have hsinh : Real.sinh (π * y) ≠ 0 := by
    have : 0 < Real.sinh (π * y) := Real.sinh_pos_iff.mpr (by positivity)
    exact this.ne'
  have hval : I * ((π : ℂ) * Complex.cot ((π : ℂ) * z) - 1 / z) =
      ((π * Real.cosh (π * y) / Real.sinh (π * y) - 1 / y : ℝ) : ℂ) := by
    have e1 : (π : ℂ) * z = ((π * y : ℝ) : ℂ) * I := by simp only [hz]; push_cast; ring
    rw [e1, Complex.cot_eq_cos_div_sin, Complex.cos_mul_I, Complex.sin_mul_I,
      ← Complex.ofReal_cosh, ← Complex.ofReal_sinh]
    have hs' : ((Real.sinh (π * y) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hsinh
    have hy' : (y : ℂ) ≠ 0 := by exact_mod_cast hy.ne'
    simp only [hz]
    push_cast
    field_simp
  have h2 := hs.mul_left I
  rw [hval] at h2
  rw [← Complex.hasSum_ofReal]
  convert h2 using 1
  funext n
  rw [cotTerm, hterm]
  ring_nf; rw [I_sq]; ring

/-- `cosh(x/2)/sinh(x/2) = (eˣ + 1)/(eˣ − 1)`. -/
theorem coth_half_eq (x : ℝ) (hx : 0 < x) :
    Real.cosh (x / 2) / Real.sinh (x / 2) = (Real.exp x + 1) / (Real.exp x - 1) := by
  have he : Real.exp x = Real.exp (x / 2) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; ring
  have hp : 0 < Real.exp (x / 2) := Real.exp_pos _
  have h1 : 1 < Real.exp (x / 2) := by rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by linarith)
  rw [Real.cosh_eq, Real.sinh_eq, Real.exp_neg, he]
  have hne : Real.exp (x / 2) ^ 2 - 1 ≠ 0 := by nlinarith
  have hne2 : Real.exp (x / 2) - (Real.exp (x / 2))⁻¹ ≠ 0 := by
    have : (Real.exp (x / 2))⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
    linarith
  field_simp

/-- **Partial fractions for `1/(eˣ − 1)`.** For `x > 0`,
`1/(eˣ − 1) = 1/x − 1/2 + Σ_{n ≥ 1} 2x/(x² + 4π²n²)`. -/
theorem hasSum_inv_exp_sub_one (x : ℝ) (hx : 0 < x) :
    HasSum (fun n : ℕ => 2 * x / (x ^ 2 + 4 * π ^ 2 * ((n : ℝ) + 1) ^ 2))
      (1 / (Real.exp x - 1) - 1 / x + 1 / 2) := by
  have hpi : 0 < π := Real.pi_pos
  have h := (hasSum_coth (x / (2 * π)) (by positivity)).mul_left (1 / (2 * π))
  have e1 : π * (x / (2 * π)) = x / 2 := by field_simp
  rw [e1, mul_div_assoc, coth_half_eq x hx] at h
  have hex : 1 < Real.exp x := by rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr hx
  have hne : Real.exp x - 1 ≠ 0 := by linarith
  convert h using 1
  · funext n
    have : 0 < x ^ 2 + 4 * π ^ 2 * ((n : ℝ) + 1) ^ 2 := by positivity
    field_simp
    ring
  · field_simp
    ring

/-- Euler, shifted to `n ≥ 1`: `Σ_{n ≥ 0} 1/(n+1)^{2k} = (−1)^{k+1} 2^{2k−1} π^{2k} B_{2k}/(2k)!`. -/
theorem hasSum_zeta_nat_succ {k : ℕ} (hk : k ≠ 0) :
    HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ (2 * k))
      ((-1) ^ (k + 1) * 2 ^ (2 * k - 1) * π ^ (2 * k) * bernoulli (2 * k) / (2 * k).factorial) := by
  have h := (hasSum_nat_add_iff' 1).mpr (hasSum_zeta_nat hk)
  have hk2 : 2 * k ≠ 0 := by omega
  simp only [Finset.range_one, Finset.sum_singleton, Nat.cast_zero, zero_pow hk2, div_zero,
    sub_zero, Nat.cast_add, Nat.cast_one] at h
  exact h

/-- **The Bernoulli power series of `1/(eˣ − 1)`.** For `0 < x < 2π`,
`1/(eˣ − 1) − 1/x + 1/2 = Σ_{m ≥ 0} B_{2m+2} x^{2m+1}/(2m+2)!`. -/
theorem hasSum_bernoulli_inv_exp_sub_one (x : ℝ) (hx : 0 < x) (hx2 : x < 2 * π) :
    HasSum (fun m : ℕ => (bernoulli (2 * m + 2) : ℝ) / (2 * m + 2).factorial * x ^ (2 * m + 1))
      (1 / (Real.exp x - 1) - 1 / x + 1 / 2) := by
  have hpi : 0 < π := Real.pi_pos
  set r : ℝ := (x / (2 * π)) ^ 2 with hr
  have hr0 : 0 ≤ r := by positivity
  have hr1 : r < 1 := by
    have h2 : x / (2 * π) < 1 := by rw [div_lt_one (by positivity)]; exact hx2
    have h1 : 0 < x / (2 * π) := by positivity
    rw [hr]; nlinarith
  -- the double series
  let f : ℕ × ℕ → ℝ := fun p =>
    (-1) ^ p.2 * (2 * x ^ (2 * p.2 + 1)) / ((2 * π) ^ (2 * p.2 + 2) * ((p.1 : ℝ) + 1) ^ (2 * p.2 + 2))
  -- majorant
  let c : ℝ := 2 * x / (2 * π) ^ 2
  have hmaj : ∀ p : ℕ × ℕ, ‖f p‖ ≤ (c * (1 / ((p.1 : ℝ) + 1) ^ 2)) * r ^ p.2 := by
    rintro ⟨n, m⟩
    simp only [f, c, hr, Real.norm_eq_abs]
    have hn : (1 : ℝ) ≤ (n : ℝ) + 1 := by have := n.cast_nonneg (α := ℝ); linarith
    rw [abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
      abs_of_pos (by positivity : (0 : ℝ) < 2 * x ^ (2 * m + 1)),
      abs_of_pos (by positivity : (0 : ℝ) < (2 * π) ^ (2 * m + 2) * ((n : ℝ) + 1) ^ (2 * m + 2))]
    have hnp : ((n : ℝ) + 1) ^ 2 ≤ ((n : ℝ) + 1) ^ (2 * m + 2) :=
      pow_le_pow_right₀ hn (by omega)
    have eR : 2 * x / (2 * π) ^ 2 * (1 / ((n : ℝ) + 1) ^ 2) * ((x / (2 * π)) ^ 2) ^ m =
        2 * x ^ (2 * m + 1) / ((2 * π) ^ (2 * m + 2) * ((n : ℝ) + 1) ^ 2) := by
      rw [div_pow, div_pow, ← pow_mul, ← pow_mul]
      rw [show 2 * m + 2 = 2 + 2 * m by ring, pow_add, pow_succ]
      field_simp
      ring
    rw [eR]
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    exact mul_le_mul_of_nonneg_left hnp (by positivity)
  have hz2 : Summable (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) := by
    have := (hasSum_zeta_nat_succ (k := 1) one_ne_zero).summable
    simpa using this
  have hsumMaj : Summable (fun p : ℕ × ℕ => (c * (1 / ((p.1 : ℝ) + 1) ^ 2)) * r ^ p.2) :=
    Summable.mul_of_nonneg (f := fun n : ℕ => c * (1 / ((n : ℝ) + 1) ^ 2)) (g := fun m : ℕ => r ^ m)
      (hz2.mul_left c) (summable_geometric_of_lt_one hr0 hr1)
      (fun n => by simp only [c]; positivity) (fun m => by simp only; positivity)
  have hf : Summable f := Summable.of_norm_bounded hsumMaj hmaj
  -- rows: fixed n, geometric in m
  have hrow : ∀ n : ℕ, HasSum (fun m => f (n, m)) (2 * x / (x ^ 2 + 4 * π ^ 2 * ((n : ℝ) + 1) ^ 2)) := by
    intro n
    have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    set ρ : ℝ := (x / (2 * π * ((n : ℝ) + 1))) ^ 2 with hρ
    have hρ0 : 0 ≤ ρ := by positivity
    have hρ1 : ρ < 1 := by
      have hle : x / (2 * π * ((n : ℝ) + 1)) ≤ x / (2 * π) := by
        apply div_le_div_of_nonneg_left hx.le (by positivity)
        have : (1 : ℝ) ≤ (n : ℝ) + 1 := by have := n.cast_nonneg (α := ℝ); linarith
        nlinarith
      have h0 : 0 ≤ x / (2 * π * ((n : ℝ) + 1)) := by positivity
      have : ρ ≤ r := by rw [hρ, hr]; exact pow_le_pow_left₀ h0 hle 2
      linarith
    have hg := (hasSum_geometric_of_abs_lt_one (r := -ρ) (by rw [abs_neg, abs_of_nonneg hρ0]; exact hρ1)).mul_left
      (2 * x / ((2 * π) ^ 2 * ((n : ℝ) + 1) ^ 2))
    convert hg using 1
    · funext m
      have e : (-ρ) ^ m = (-1) ^ m * (x ^ (2 * m) / ((2 * π) ^ (2 * m) * ((n : ℝ) + 1) ^ (2 * m))) := by
        rw [neg_eq_neg_one_mul, mul_pow, hρ, ← pow_mul, div_pow, mul_pow]
      rw [e]
      simp only [f]
      field_simp
      ring
    · rw [sub_neg_eq_add, hρ, div_pow, mul_pow]
      field_simp
      ring
  -- columns: fixed m, Euler's ζ(2m+2)
  have hcol : ∀ m : ℕ, HasSum (fun n => f (n, m))
      ((bernoulli (2 * m + 2) : ℝ) / (2 * m + 2).factorial * x ^ (2 * m + 1)) := by
    intro m
    have hz := (hasSum_zeta_nat_succ (k := m + 1) (by omega)).mul_left
      ((-1) ^ m * (2 * x ^ (2 * m + 1)) / (2 * π) ^ (2 * m + 2))
    have e : 2 * (m + 1) = 2 * m + 2 := by ring
    have e2 : 2 * m + 2 - 1 = 2 * m + 1 := by omega
    rw [e, e2] at hz
    convert hz using 1
    · funext n
      simp only [f]
      field_simp
    · have hF : (0 : ℝ) < (2 * m + 2).factorial := by exact_mod_cast Nat.factorial_pos _
      have hs : (-1 : ℝ) ^ m * (-1) ^ (m + 1 + 1) = 1 := by
        rw [← pow_add, show m + (m + 1 + 1) = 2 * (m + 1) by ring, pow_mul]; norm_num
      have hR : (-1 : ℝ) ^ m * (2 * x ^ (2 * m + 1)) / (2 * π) ^ (2 * m + 2) *
          ((-1) ^ (m + 1 + 1) * 2 ^ (2 * m + 1) * π ^ (2 * m + 2) * (bernoulli (2 * m + 2) : ℝ) /
            ((2 * m + 2).factorial : ℝ)) =
          ((-1) ^ m * (-1) ^ (m + 1 + 1)) * (2 * x ^ (2 * m + 1) * 2 ^ (2 * m + 1) * π ^ (2 * m + 2) *
            (bernoulli (2 * m + 2) : ℝ) / ((2 * π) ^ (2 * m + 2) * ((2 * m + 2).factorial : ℝ))) := by
        field_simp
      rw [hR, hs, one_mul, mul_pow]
      field_simp
      ring
  have hA := hf.hasSum.prod_fiberwise hrow
  have hB : HasSum (fun m => ∑' n, f (n, m)) (∑' p, f p) := by
    have hsw : Summable (f ∘ Prod.swap) := (Equiv.prodComm ℕ ℕ).summable_iff.mpr hf
    have := hsw.hasSum.prod_fiberwise (fun m => (hcol m).summable.hasSum)
    have e : ∑' b, (f ∘ Prod.swap) b = ∑' p, f p := (Equiv.prodComm ℕ ℕ).tsum_eq f
    rw [e] at this
    exact this
  have hB' : HasSum (fun m : ℕ => (bernoulli (2 * m + 2) : ℝ) / (2 * m + 2).factorial * x ^ (2 * m + 1))
      (∑' p, f p) := by
    convert hB using 1; funext m; exact (hcol m).tsum_eq.symm
  rw [(hasSum_inv_exp_sub_one x hx).unique hA] at *
  exact hB'

end BernoulliInvExpSeries
end QOU.Archimedean
