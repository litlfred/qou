import QOU.MassTheory.PairCharsTL6

/-!
# Rational, Logarithm-Free Explicit Threshold for Odd Bonded Pairs (`PairOddBound`)

`0` `ℝ`/`ℂ` imports, `0` `Real.logb`, `0` `Real.sqrt`, `0 sorry`!

From `PairOddFails.even_le_add_nsmul`, for any strict ordered field `K` and `x = (q - q⁻¹)² > 0`,
`t(2n) ≤ χ₁(x) + n · (χ₃(x) - χ₁(x))` with `χ₃(x) - χ₁(x) < 0`. Therefore the **purely rational**
threshold `ratPairThreshold x := χ₁(x) / (χ₁(x) - χ₃(x))` satisfies: for every even `k > 2 · ratPairThreshold x`,
`tr(P · B^{k+1}) < 0` on the `(4,2)` block (`pair42_odd_fail_rat_explicit`).

The transcendental `Real.logb` / `Real.sqrt` threshold `pairThreshold` lives behind
`QOU/Transcendental/MassTheory/PairOddBoundReal.lean`.
-/

namespace QOU.Mass.PairOddBound

open QOU.Mass.PairOddFails QOU.Mass.PairCharsTL6 QOU.Mass.BondCubicTL6

/-- Pure rational threshold `χ₁(x) / (χ₁(x) - χ₃(x))` over any field `K` (`0` `logb`, `0` `sqrt`). -/
def ratPairThreshold {K : Type*} [Field K] (x : K) : K :=
  chi42_1 x / (chi42_1 x - chi42_3 x)

/-- Over any strict ordered field `K`, for `1 < q` and `x = (q - q⁻¹)²`, every even `k` above
`2 * ratPairThreshold x` satisfies `tr(P · B^{k+1}) < 0` on `(4,2)`. -/
theorem pair42_odd_fail_rat_explicit {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : K) (hq : 1 < q) {k : ℕ} (he : Even k)
    (hk : 2 * ratPairThreshold ((q - q⁻¹) ^ 2) < (k : K)) :
    Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (k + 1)) < 0 := by
  set x := (q - q⁻¹) ^ 2 with hxdef
  have hq0 : q ≠ 0 := by positivity
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hinv : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have hx : 0 < x := by
    have : 0 < q - q⁻¹ := by linarith
    positivity
  have hc : QOU.Mass.BondRecurrence.BondCubic x (bondS6D2 q q⁻¹) :=
    bondS6D2_cubic q q⁻¹ hqq
  have ht := bondRec_of_cubic hc (Matrix.traceLinearMap (Fin 9) K K) (pairPrefix q q⁻¹)
  set t : ℕ → K := fun m => Matrix.traceLinearMap (Fin 9) K K
    (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (m + 1)) with htdef
  have h1 : t 0 = chi42_1 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply, zero_add] using pair42_trace_one q q⁻¹ hqq
  have h2 : t 1 = chi42_2 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply] using pair42_trace_two q q⁻¹ hqq
  have h3 : t 2 = chi42_3 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply] using pair42_trace_three q q⁻¹ hqq
  have he0 : evenStep t 0 < 0 := by
    unfold evenStep; rw [h3, h1]; exact pair42_evenStep_zero_neg hx
  have he1 : evenStep t 1 ≤ evenStep t 0 :=
    (pair42_evenStep_one_lt_zero hx ht h1 h2 h3).le
  obtain ⟨n, rfl⟩ := he
  have h2n : n + n = 2 * n := (two_mul n).symm
  have hlin := even_le_add_nsmul hx ht he0.le he1 n
  rw [nsmul_eq_mul] at hlin
  have hden : 0 < chi42_1 x - chi42_3 x := by
    have := pair42_evenStep_zero_neg hx; linarith
  have hk' : ratPairThreshold x < (n : K) := by
    have hcast : ((n + n : ℕ) : K) = 2 * (n : K) := by push_cast; ring
    rw [hcast] at hk
    linarith
  have hmul : chi42_1 x < (n : K) * (chi42_1 x - chi42_3 x) :=
    (div_lt_iff₀ hden).mp hk'
  have he0_eq : evenStep t 0 = chi42_3 x - chi42_1 x := by unfold evenStep; rw [h3, h1]
  have hneg : t (2 * n) < 0 := by rw [h1, he0_eq] at hlin; linarith
  have htr : Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (n + n + 1)) = t (2 * n) := by
    rw [h2n]; simp only [htdef, Matrix.traceLinearMap_apply]
  rwa [htr]

end QOU.Mass.PairOddBound
