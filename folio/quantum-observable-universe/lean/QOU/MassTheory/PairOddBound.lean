import Mathlib.Analysis.SpecialFunctions.Log.Base
import QOU.MassTheory.PairCharsTL6

/-!
# An explicit threshold for the odd bonded pairs

`QOU.Mass.PairCharsTL6.pair42_odd_fail` says the `(4,2)` character of the pair `(3,3,m)` is
negative for every large odd `m`. This file says how large. With `x = (q − q⁻¹)²`, the bond roots
`μ < −1 < ν < 0` and the closed form `χ_{k+1} = a + b μᵏ + c νᵏ` (`PairOddFails.closed_form`), the
coefficients `a, b, c` are explicit in `x` through `χ₁, χ₂, χ₃`. Then for every even `k`

    k > log_{|μ|} ((|a| + |c| + 1) / (−b))   ⟹   tr(P·B^{k+1}) < 0      (`pair42_odd_fail_explicit`).

The threshold `pairThreshold x` is a closed-form real function of `x`; nothing numerical enters.
-/

namespace QOU.Mass.PairOddBound

open QOU.Mass.PairOddFails QOU.Mass.PairCharsTL6 QOU.Mass.BondCubicTL6

/-- If `μ < −1`, `|ν| ≤ 1` and `b < 0`, then `a + bμᵏ + cνᵏ < 0` for every even `k` above
`log_{|μ|}((|a| + |c| + 1)/(−b))`. -/
theorem neg_of_logb_lt {μ ν : ℝ} (a b c : ℝ) (hμ : μ < -1) (hν : |ν| ≤ 1) (hb : b < 0)
    {k : ℕ} (he : Even k) (hk : Real.logb |μ| ((|a| + |c| + 1) / -b) < k) :
    a + b * μ ^ k + c * ν ^ k < 0 := by
  have h1 : 1 < |μ| := by rw [abs_of_neg (by linarith)]; linarith
  have hnb : 0 < -b := by linarith
  have hy : 0 < (|a| + |c| + 1) / -b := by positivity
  have hlt := (Real.logb_lt_iff_lt_rpow h1 hy).mp hk
  rw [Real.rpow_natCast] at hlt
  have hbig : |a| + |c| + 1 < -b * |μ| ^ k := by
    have := (div_lt_iff₀ hnb).mp hlt
    linarith
  have hev : μ ^ k = |μ| ^ k := (he.pow_abs μ).symm
  have hνk : |c * ν ^ k| ≤ |c| := by
    rw [abs_mul, abs_pow]
    exact mul_le_of_le_one_right (abs_nonneg c) (pow_le_one₀ (abs_nonneg ν) hν)
  rw [hev]
  have := le_abs_self a
  have := le_abs_self (c * ν ^ k)
  nlinarith

/-- The bond roots as functions of `x`. -/
noncomputable def muR (x : ℝ) : ℝ := (-(2 + x) - Real.sqrt (x * (x + 4))) / 2

noncomputable def nuR (x : ℝ) : ℝ := (-(2 + x) + Real.sqrt (x * (x + 4))) / 2

/-- The closed-form coefficients of the `(4,2)` pair character, `χ_{k+1} = a + b μᵏ + c νᵏ`. -/
noncomputable def coefA (x : ℝ) : ℝ :=
  (chi42_3 x - (muR x + nuR x) * chi42_2 x + muR x * nuR x * chi42_1 x) /
    ((1 - muR x) * (1 - nuR x))

noncomputable def coefB (x : ℝ) : ℝ :=
  (chi42_3 x - (1 + nuR x) * chi42_2 x + nuR x * chi42_1 x) /
    ((muR x - 1) * (muR x - nuR x))

noncomputable def coefC (x : ℝ) : ℝ :=
  (chi42_3 x - (1 + muR x) * chi42_2 x + muR x * chi42_1 x) /
    ((nuR x - 1) * (nuR x - muR x))

/-- **The threshold**: every odd pair `m = k + 1` with `k > pairThreshold x` fails on `(4,2)`. -/
noncomputable def pairThreshold (x : ℝ) : ℝ :=
  Real.logb |muR x| ((|coefA x| + |coefC x| + 1) / -coefB x)

/-- **Odd pairs fail past an explicit threshold.** For real `q > 1` and `x = (q − q⁻¹)²`, every
even `k > pairThreshold x` gives `tr(P·B^{k+1}) < 0` on the `(4,2)` block. -/
theorem pair42_odd_fail_explicit (q : ℝ) (hq : 1 < q) {k : ℕ} (he : Even k)
    (hk : pairThreshold ((q - q⁻¹) ^ 2) < k) :
    Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (k + 1)) < 0 := by
  set x := (q - q⁻¹) ^ 2 with hxdef
  have hq0 : q ≠ 0 := by positivity
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hinv : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hx : 0 < x := by
    have : 0 < q - q⁻¹ := by linarith
    positivity
  obtain ⟨-, -, hp, hμ, hν1, hν0⟩ := QOU.Mass.BondRecurrence.bond_roots hx
  have hp' : muR x * nuR x = 1 := hp
  have hμ' : muR x < -1 := hμ
  have hν1' : -1 < nuR x := hν1
  have hν0' : nuR x < 0 := hν0
  have hs : muR x + nuR x = -(2 + x) := by simp only [muR, nuR]; ring
  have ht := bondRec_of_cubic (bondCubic_S6D2 q hq0)
    (Matrix.traceLinearMap (Fin 9) ℝ ℝ) (pairPrefix q q⁻¹)
  set t : ℕ → ℝ := fun k => Matrix.traceLinearMap (Fin 9) ℝ ℝ
    (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (k + 1)) with htdef
  have h1 : t 0 = chi42_1 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply, zero_add] using pair42_trace_one q q⁻¹ hqq
  have h2 : t 1 = chi42_2 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply] using pair42_trace_two q q⁻¹ hqq
  have h3 : t 2 = chi42_3 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply] using pair42_trace_three q q⁻¹ hqq
  have hcf := closed_form hs hp' ht (by linarith) (by linarith) (by linarith) k
  have hA : oneMode (muR x) (nuR x) t 0 / ((1 - muR x) * (1 - nuR x)) = coefA x := by
    simp only [oneMode, coefA, h1, h2, h3]
  have hB : muMode (nuR x) t 0 / ((muR x - 1) * (muR x - nuR x)) = coefB x := by
    simp only [muMode, coefB, h1, h2, h3]
  have hC : nuMode (muR x) t 0 / ((nuR x - 1) * (nuR x - muR x)) = coefC x := by
    simp only [nuMode, coefC, h1, h2, h3]
  rw [hA, hB, hC] at hcf
  have hd : chi42_3 x - (1 + nuR x) * chi42_2 x + nuR x * chi42_1 x < 0 :=
    pair42_muMode_neg hx rfl
  have hden : 0 < (muR x - 1) * (muR x - nuR x) :=
    mul_pos_of_neg_of_neg (by linarith) (by linarith)
  have hb : coefB x < 0 := div_neg_of_neg_of_pos hd hden
  have hνabs : |nuR x| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
  have key := neg_of_logb_lt (coefA x) (coefB x) (coefC x) hμ' hνabs hb he hk
  have : Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (k + 1)) = t k := by
    simp only [htdef, Matrix.traceLinearMap_apply]
  rw [this, hcf]
  exact key

end QOU.Mass.PairOddBound
