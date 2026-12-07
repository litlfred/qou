import QOU.MassTheory.PairCharsTL6

/-!
# Rational, Logarithm-Free Explicit Threshold for Odd Bonded Pairs (`PairOddBound`)

`0` `ℝ`/`ℂ` imports, `0` `Real.logb`, `0` `Real.sqrt`, `0 sorry`!

From `PairOddFails.even_le_add_nsmul`, for any strict ordered commutative ring `K`, a unit `q > 1` and `x = (q - q⁻¹)² > 0`,
`t(2n) ≤ χ₁(x) + n · (χ₃(x) - χ₁(x))` with `χ₃(x) - χ₁(x) < 0`. Therefore the **purely rational**
threshold `ratPairThreshold x := χ₁(x) · (χ₁(x) - χ₃(x))⁻¹` (`Ring.inverse`) satisfies: for every even `k > 2 · ratPairThreshold x`,
`tr(P · B^{k+1}) < 0` on the `(4,2)` block (`pair42_odd_fail_rat_explicit`).

The transcendental `Real.logb` / `Real.sqrt` threshold `pairThreshold` lives behind
`QOU/Transcendental/MassTheory/PairOddBoundReal.lean`.
-/

namespace QOU.Mass.PairOddBound

open QOU.Mass.PairOddFails QOU.Mass.PairCharsTL6 QOU.Mass.BondCubicTL6

/-- Pure rational threshold `χ₁(x) · (χ₁(x) - χ₃(x))⁻¹` over any commutative ring `K`
(`0` `logb`, `0` `sqrt`; over a field this is `χ₁(x) / (χ₁(x) - χ₃(x))`). -/
noncomputable def ratPairThreshold {K : Type*} [CommRing K] (x : K) : K :=
  chi42_1 x * Ring.inverse (chi42_1 x - chi42_3 x)

/-- Over any strict ordered commutative ring `K`, for a unit `q` with `1 < q`, `x = (q - q⁻¹)²` and
`χ₁(x) - χ₃(x)` a unit (automatic over a field, where it is `> 0`), every even `k` above
`2 * ratPairThreshold x` satisfies `tr(P · B^{k+1}) < 0` on `(4,2)`. -/
theorem pair42_odd_fail_rat_explicit {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (q : Kˣ) (hq : 1 < (q : K)) {k : ℕ} (he : Even k)
    (hD : IsUnit (chi42_1 (((q : K) - ↑q⁻¹) ^ 2) - chi42_3 (((q : K) - ↑q⁻¹) ^ 2)))
    (hk : 2 * ratPairThreshold (((q : K) - ↑q⁻¹) ^ 2) < (k : K)) :
    Matrix.trace (pairPrefix (q : K) ↑q⁻¹ * bondS6D2 (q : K) ↑q⁻¹ ^ (k + 1)) < 0 := by
  set x := ((q : K) - ↑q⁻¹) ^ 2 with hxdef
  have hqq : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hq0 : (0 : K) < ↑q⁻¹ := by
    by_contra h; push_neg at h; nlinarith
  have hinv : (↑q⁻¹ : K) < 1 := by nlinarith
  have hx : 0 < x := by
    have : 0 < (q : K) - ↑q⁻¹ := by linarith
    positivity
  have hc : QOU.Mass.BondRecurrence.BondCubic x (bondS6D2 (q : K) ↑q⁻¹) :=
    bondS6D2_cubic (q : K) ↑q⁻¹ hqq
  have ht := bondRec_of_cubic hc (Matrix.traceLinearMap (Fin 9) K K) (pairPrefix (q : K) ↑q⁻¹)
  set t : ℕ → K := fun m => Matrix.traceLinearMap (Fin 9) K K
    (pairPrefix (q : K) ↑q⁻¹ * bondS6D2 (q : K) ↑q⁻¹ ^ (m + 1)) with htdef
  have h1 : t 0 = chi42_1 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply, zero_add] using
      pair42_trace_one (q : K) ↑q⁻¹ hqq
  have h2 : t 1 = chi42_2 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply] using pair42_trace_two (q : K) ↑q⁻¹ hqq
  have h3 : t 2 = chi42_3 x := by
    simpa only [htdef, Matrix.traceLinearMap_apply] using pair42_trace_three (q : K) ↑q⁻¹ hqq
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
  have hmul : chi42_1 x < (n : K) * (chi42_1 x - chi42_3 x) := by
    have e : ratPairThreshold x * (chi42_1 x - chi42_3 x) = chi42_1 x := by
      rw [ratPairThreshold, mul_assoc, Ring.inverse_mul_cancel _ hD, mul_one]
    have := mul_lt_mul_of_pos_right hk' hden
    rwa [e] at this
  have he0_eq : evenStep t 0 = chi42_3 x - chi42_1 x := by unfold evenStep; rw [h3, h1]
  have hneg : t (2 * n) < 0 := by rw [h1, he0_eq] at hlin; linarith
  have htr : Matrix.trace (pairPrefix (q : K) ↑q⁻¹ * bondS6D2 (q : K) ↑q⁻¹ ^ (n + n + 1)) =
      t (2 * n) := by
    rw [h2n]; simp only [htdef, Matrix.traceLinearMap_apply]
  rwa [htr]

end QOU.Mass.PairOddBound
