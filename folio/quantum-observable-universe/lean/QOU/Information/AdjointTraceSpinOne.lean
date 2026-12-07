import QOU.MassTheory.TwoRowBratteliWeights

/-!
# QOU.Information.AdjointTraceSpinOne — the adjoint trace is the spin-1 channel of `tr_M`

`rem:adjoint-trace` defines the adjoint trace `tr_Ad` as the quantum trace on the
spin-1 (adjoint) simple object `V_1`. On the Hecke algebra `H_n(q)` this is a channel of the
Jones–Markov trace.

At convention D the Markov trace is the two-row character sum
`tr_M = Σ_{k ≤ n/2} y_(n−k,k) χ_k`, where `χ_k` is the character of the shape `(n−k, k)`.
The weight is `y_(a,b) = [a − b + 1]_q / [2]_q^{a+b}`, and `twoRow_weight_eq_y` proves it is
the Ocneanu weight. The shape `(n−k, k)` is spin `j = (n − 2k)/2`, and `[2j + 1]_q` is the
quantum dimension of `V_j`. So

```
[2]_q^n · tr_M = Σ_j [2j + 1]_q χ_j        (trM_eq_sum_spinTrace)
```

is the sum of the spin-channel quantum traces. The adjoint trace is the `j = 1` term:
`tr_Ad = [3]_q χ_{(n−2)/2}` for even `n ≥ 2` (`trAd_even`), and `tr_Ad = 0` for odd `n`
(`trAd_odd`), because `n − 2k = 2` has no solution when `n` is odd. `trM_split` separates the
adjoint channel from the others. `trM_sigma_H2` checks `n = 2` against `z_D = q³/(q² + 1)`.

The characters enter as an arbitrary family of `K`-linear functionals on a `K`-module `H`, so the
statements hold for any realisation of `H_n(q)`, and `tr_Ad` is linear on it.

Base ring: any commutative ring `K`. The only hypothesis is that `[2]_q = q + q⁻¹` is a unit
(where it divides), and that `q` is a unit with `q² − 1` a unit in the `n = 2` check. Division is
`Ring.inverse`. Nothing archimedean, and no measured value enters.

LaTeX label: `rem:adjoint-trace`
-/

namespace QOU.Information.AdjointTraceSpinOne

open QOU.Mass.TwoRowBratteliWeights QOU.QInteger Finset

variable {K H : Type*} [CommRing K] [AddCommGroup H] [Module K H]

/-- The quantum integer `[2]_q = q + q⁻¹`. -/
noncomputable def two (q : K) : K := q + Ring.inverse q

/-- The convention-D Markov trace on a two-row realisation:
`tr_M(x) = Σ_{k ≤ n/2} y_(n−k,k) χ_k(x)`. -/
noncomputable def trM (q : K) (n : ℕ) (χ : ℕ → H →ₗ[K] K) (x : H) : K :=
  ∑ k ∈ range (n / 2 + 1), y q (n - k) k * χ k x

/-- The spin-channel quantum trace of the shape `(n−k, k)`: `[n − 2k + 1]_q χ_k`, the quantum
dimension of `V_j` (`2j = n − 2k`) times the character of its multiplicity space. -/
noncomputable def spinTrace (q : K) (n k : ℕ) (χ : ℕ → H →ₗ[K] K) (x : H) : K :=
  qIntBalZ q (((n - k : ℕ) : ℤ) - k + 1) * χ k x

/-- **The adjoint trace**: the spin-1 channel (`n − 2k = 2`) of the spin-channel sum. -/
noncomputable def trAd (q : K) (n : ℕ) (χ : ℕ → H →ₗ[K] K) (x : H) : K :=
  ∑ k ∈ range (n / 2 + 1), if n = 2 * k + 2 then spinTrace q n k χ x else 0

/-- `tr_M`, multiplied by `[2]_q^n`, is the sum of the spin-channel quantum traces. -/
theorem trM_eq_sum_spinTrace (q : K) (h2 : IsUnit (two q)) (n : ℕ) (χ : ℕ → H →ₗ[K] K)
    (x : H) :
    two q ^ n * trM q n χ x = ∑ k ∈ range (n / 2 + 1), spinTrace q n k χ x := by
  unfold trM
  rw [mul_sum]
  refine sum_congr rfl fun k hk => ?_
  have hkn : k ≤ n := by
    have := mem_range.mp hk
    omega
  have hsum : n - k + k = n := Nat.sub_add_cancel hkn
  unfold y spinTrace
  rw [hsum]
  have e : two q ^ n * Ring.inverse ((q + Ring.inverse q) ^ n) = 1 :=
    Ring.mul_inverse_cancel _ (h2.pow n)
  calc two q ^ n * (qIntBalZ q (((n - k : ℕ) : ℤ) - k + 1) *
          Ring.inverse ((q + Ring.inverse q) ^ n) * χ k x)
        = (two q ^ n * Ring.inverse ((q + Ring.inverse q) ^ n)) *
            (qIntBalZ q (((n - k : ℕ) : ℤ) - k + 1) * χ k x) := by ring
    _ = qIntBalZ q (((n - k : ℕ) : ℤ) - k + 1) * χ k x := by rw [e, one_mul]

/-- For odd `n` there is no spin-1 channel: `tr_Ad = 0`. -/
theorem trAd_odd (q : K) (n : ℕ) (hn : n % 2 = 1) (χ : ℕ → H →ₗ[K] K) (x : H) :
    trAd q n χ x = 0 := by
  unfold trAd
  refine sum_eq_zero fun k _ => ?_
  rw [if_neg (by omega)]

/-- For `n = 2m + 2`, `tr_Ad = [3]_q χ_m`: the quantum trace on the spin-1 channel. -/
theorem trAd_even (q : K) (m : ℕ) (χ : ℕ → H →ₗ[K] K) (x : H) :
    trAd q (2 * m + 2) χ x = qIntBalZ q 3 * χ m x := by
  unfold trAd
  rw [sum_eq_single m]
  · rw [if_pos rfl]
    unfold spinTrace
    congr 2
    push_cast [show 2 * m + 2 - m = m + 2 by omega]
    ring
  · intro k _ hk
    rw [if_neg (by omega)]
  · intro hm
    exact absurd (mem_range.mpr (by omega)) hm

/-- **The split.** `[2]_q^n tr_M` is the adjoint trace plus the other spin channels. -/
theorem trM_split (q : K) (h2 : IsUnit (two q)) (n : ℕ) (χ : ℕ → H →ₗ[K] K) (x : H) :
    two q ^ n * trM q n χ x = trAd q n χ x +
      ∑ k ∈ range (n / 2 + 1), if n = 2 * k + 2 then 0 else spinTrace q n k χ x := by
  rw [trM_eq_sum_spinTrace q h2, trAd, ← sum_add_distrib]
  refine sum_congr rfl fun k _ => ?_
  split_ifs <;> simp

/-- `tr_Ad` is linear: it is a `K`-combination of the characters. -/
theorem trAd_add (q : K) (n : ℕ) (χ : ℕ → H →ₗ[K] K) (x x' : H) :
    trAd q n χ (x + x') = trAd q n χ x + trAd q n χ x' := by
  unfold trAd spinTrace
  rw [← sum_add_distrib]
  refine sum_congr rfl fun k _ => ?_
  split_ifs <;> simp [map_add, mul_add]

/-- **Check at `n = 2`.** With the characters of `σ` on the two shapes, `q` on `(2)` (spin 1)
and `−q⁻¹` on `(1,1)` (spin 0), the split gives the convention-D value
`([3]_q q − q⁻¹) / [2]_q² = q³ / (q² + 1)`. -/
theorem trM_sigma_H2 (q : K) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (h1 : IsUnit (q ^ 2 - 1)) :
    (qIntBalZ q 3 * q + 1 * (-Ring.inverse q)) * Ring.inverse (two q ^ 2) =
      q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
  have h3 := qIntBalZ_succ_eq q hq h1 2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h3
  set u := Ring.inverse q with hu
  have e : q * u = 1 := Ring.mul_inverse_cancel q hq
  have hthree : qIntBalZ q 3 = (1 + q ^ 2 + q ^ 4) * u ^ 2 := by
    have : ((2 : ℕ) : ℤ) + 1 = 3 := by norm_num
    rw [this] at h3
    linear_combination (u ^ 2) * h3 + (qIntBalZ q 3) * (q * u + 1) * e
  have htwo : two q = (q ^ 2 + 1) * u := by
    unfold two; linear_combination (-q) * e
  have hv := Ring.mul_inverse_cancel _ hq21
  set v := Ring.inverse (q ^ 2 + 1) with hvdef
  have hinv : Ring.inverse (two q ^ 2) = q ^ 2 * v ^ 2 := by
    have hunit : IsUnit (two q ^ 2) := by
      rw [htwo]; exact (hq21.mul hq.ring_inverse).pow 2
    have hprod : two q ^ 2 * (q ^ 2 * v ^ 2) = 1 := by
      rw [htwo]; linear_combination (q ^ 2 * u ^ 2 * v ^ 2 * (q ^ 2 + 1) + q ^ 2 * u ^ 2 * v
        + u * q + 1) * hv + (v ^ 2 * (q ^ 2 + 1) ^ 2 * (q * u + 1)) * e
    exact (Ring.inverse_eq_of_mul_eq_one_right hunit hprod)
  rw [hthree, hinv]
  linear_combination (q ^ 3 * u ^ 2 * v ^ 2 * (q ^ 2 + 1) + q ^ 3 * u ^ 2 * v) * hv
    + (0 : K) * e
end QOU.Information.AdjointTraceSpinOne
