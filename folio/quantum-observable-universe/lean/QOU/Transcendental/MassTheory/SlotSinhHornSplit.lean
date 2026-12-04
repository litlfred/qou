/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Core.QPochhammerHornSplit

/-!
# The slot's horn split at real `q`: `sinh = y · sinhc`

At a root of unity the 4₁ tower factor is `2 sin x = 2x · sinc x` (`KashaevEndpointSplit`,
"Gabriel's horn": a divergent area `log(2x)`, summed to `log k!`, plus a bounded volume
`log sinc`). At real `q = e^s > 1`, `p = q⁻¹ = e^{−s}`, the slot's `q`-Pochhammer has the same
shape with `sinh` in place of `sin`:

    1 − p^{2j} = 2 p^j sinh(sj)                                    (`one_sub_exp_pow_eq`)

    ∏_{j=1}^{n} (1 − p^{2j}) = (2s)ⁿ · p^{n(n+1)/2} · n! · ∏_{j=1}^{n} sinhc(sj)   (`qPochSelf_exp_eq`)

with `sinhc y = sinh y / y ≥ 1` (`one_le_sinhc`). So the slot coefficient is

    e_n = p^{n²} / (p²;p²)_n = [ (p^{(n−1)/2})ⁿ / ((2s)ⁿ n!) ] · 1/∏ sinhc(sj),

area (the divided power `1/n!`) times a bulk in `(0, 1]`. Classically
`log sinhc y = Σ_{k≥1} (−1)^{k+1} ζ(2k) y^{2k} / (k π^{2k})` for `|y| < π` (cited, not formalised
here), so the bulk exponent is a series of even zeta values times the power sums
`Σ_{j≤n} j^{2k}` (Bernoulli polynomials in `n`). Leading term: `−(s²/6)·n(n+1)(2n+1)/6`.

Archimedean step: T2 QOU.Transcendental.SlotSinhHornSplit.qPochSelf_exp_eq

Archimedean (`ℝ`, `Real.exp`, `Real.sinh`); lives under `QOU/Transcendental/`. The ordered-field
statements (sandwich, certified tail) are in `QOU/Core/QPochhammerHornSplit.lean`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.SlotSinhHornSplit

open Real Finset QOU.Core.QPochhammerHornSplit

/-- `sinhc y = sinh y / y`. -/
noncomputable def sinhc (y : ℝ) : ℝ := Real.sinh y / y

theorem one_le_sinhc {y : ℝ} (hy : 0 < y) : 1 ≤ sinhc y := by
  unfold sinhc
  rw [le_div_iff₀ hy, one_mul]
  exact Real.self_le_sinh_iff.mpr hy.le

/-- `1 − e^{−2sj} = 2 e^{−sj} sinh(sj)`. -/
theorem one_sub_exp_pow_eq (s : ℝ) (j : ℕ) :
    1 - (Real.exp (-s) ^ 2) ^ j = 2 * Real.exp (-s) ^ j * Real.sinh (s * j) := by
  have ea : Real.exp (-s) ^ j = Real.exp (-(s * j)) := by
    rw [← Real.exp_nat_mul]; congr 1; ring
  have eb : (Real.exp (-s) ^ 2) ^ j = Real.exp (-(s * j)) ^ 2 := by
    rw [← pow_mul, mul_comm, pow_mul, ea]
  rw [ea, eb, Real.sinh_eq]
  have h1 : Real.exp (s * j) * Real.exp (-(s * j)) = 1 := by
    rw [← Real.exp_add]; simp
  nlinarith [h1]

/-- **The horn split at real `q`.** With `p = e^{−s}`, `s > 0`:
`(p²; p²)_n = (2s)ⁿ · p^{Σ_{j≤n} j} · n! · ∏_{j=1}^{n} sinhc(sj)`. -/
theorem qPochSelf_exp_eq {s : ℝ} (hs : 0 < s) (n : ℕ) :
    qPochSelf (Real.exp (-s) ^ 2) n =
      (2 * s) ^ n * Real.exp (-s) ^ (∑ i ∈ range n, (i + 1)) * (n.factorial : ℝ) *
        ∏ i ∈ range n, sinhc (s * (i + 1 : ℕ)) := by
  unfold qPochSelf
  have hterm : ∀ i ∈ range n, 1 - (Real.exp (-s) ^ 2) ^ (i + 1) =
      (2 * s) * Real.exp (-s) ^ (i + 1) * ((i + 1 : ℕ) : ℝ) * sinhc (s * (i + 1 : ℕ)) := by
    intro i _
    rw [one_sub_exp_pow_eq]
    unfold sinhc
    have hpos : (0 : ℝ) < s * ((i + 1 : ℕ) : ℝ) := mul_pos hs (by positivity)
    field_simp
  rw [prod_congr rfl hterm]
  simp only [prod_mul_distrib, prod_const, card_range, prod_pow_eq_pow_sum]
  rw [← Nat.cast_prod, prod_range_add_one_eq_factorial, mul_pow]

/-- The bulk is at least one: `(p²; p²)_n ≥ (2s)ⁿ p^{Σ j} n!`, i.e. `e_n` is at most its
area part. -/
theorem area_le_qPochSelf_exp {s : ℝ} (hs : 0 < s) (n : ℕ) :
    (2 * s) ^ n * Real.exp (-s) ^ (∑ i ∈ range n, (i + 1)) * (n.factorial : ℝ) ≤
      qPochSelf (Real.exp (-s) ^ 2) n := by
  rw [qPochSelf_exp_eq hs]
  have hA : 0 ≤ (2 * s) ^ n * Real.exp (-s) ^ (∑ i ∈ range n, (i + 1)) * (n.factorial : ℝ) := by
    positivity
  have hB : 1 ≤ ∏ i ∈ range n, sinhc (s * (i + 1 : ℕ)) := by
    calc (1 : ℝ) = ∏ _i ∈ range n, (1 : ℝ) := by simp
      _ ≤ ∏ i ∈ range n, sinhc (s * (i + 1 : ℕ)) :=
          prod_le_prod (fun _ _ => zero_le_one)
            (fun i _ => one_le_sinhc (mul_pos hs (by positivity)))
  nlinarith [mul_le_mul_of_nonneg_left hB hA]

end QOU.Transcendental.SlotSinhHornSplit
