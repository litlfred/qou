import CompactQuantumMetrics.OqSU2BudgetHaar
import CompactQuantumMetrics.OqSU2HaarPositivity

/-!
# The sign of the budget integrand

Bean `qou-q3dc` (q-NS Part A, `conj:regularity-breakdown`).

`OqSU2BudgetHaar` writes each budget integrand as minus a Haar square,
`h(X a · X' a) = -h(w* w)`. `OqSU2HaarPositivity` proves `h(x* x) ≥ 0` for `q > 0`,
`q ≠ 1`, over any linearly ordered field. Together they fix the sign.

## Results (sorry-free)

* `haarState_cartan_nonpos`: `h(X a · X a) ≤ 0` for the Cartan field and self-adjoint `a`.
* `haarState_field_pair_nonpos`: `h(X_{s0,sp,sm} a · X_{s0,sm,sp} a) ≤ 0` at the parameter `q = s⁻²`;
  in particular `h(X₊ a · X₋ a) ≤ 0` (`haarState_plusMinus_nonpos`).

## Not established here

* That these integrands, with these normalisations, are the budget of the q-NS
  transport equation. That identification is part of Part A (bean `qou-pa7n`), which
  stays open.
* Any statement about the limit `q → 1`. Positivity needs `q ≠ 1`, and nothing here
  controls the size of the integrand as `q → 1`.

Ref: [woronowicz1987-twisted-su2] S. L. Woronowicz, Twisted SU(2) group. An example of a
non-commutative differential calculus, Publ. RIMS 23 (1987), 117–181, §4.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)

private theorem inv_sq_unit_pos (s : Kˣ) : 0 < (((s ^ 2)⁻¹ : Kˣ) : K) := by
  have hs2 : 0 < ((s ^ 2 : Kˣ) : K) := by
    rw [Units.val_pow_eq_pow_val, sq]
    exact mul_self_pos.2 s.ne_zero
  rcases lt_trichotomy 0 (((s ^ 2)⁻¹ : Kˣ) : K) with h | h | h
  · exact h
  · exfalso
    have h1 : (1 : K) = 0 := by
      calc (1 : K) = ((s ^ 2 : Kˣ) : K) * (((s ^ 2)⁻¹ : Kˣ) : K) := (Units.mul_inv (s ^ 2)).symm
        _ = ((s ^ 2 : Kˣ) : K) * 0 := by rw [← h]
        _ = 0 := mul_zero _
    exact one_ne_zero h1
  · exfalso
    have h1 : ((s ^ 2 : Kˣ) : K) * (((s ^ 2)⁻¹ : Kˣ) : K) < ((s ^ 2 : Kˣ) : K) * 0 :=
      mul_lt_mul_of_pos_left h hs2
    rw [Units.mul_inv, mul_zero] at h1
    exact not_lt.2 zero_le_one h1

theorem haarState_cartan_nonpos (hq0 : 0 < (q : K))
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (s : Kˣ) (cinv : K)
    (a : OqSU2 K q) (ha : compactStar q a = a) :
    haarState q
        (leftInvOp q (cinv • ((counit q).toLinearMap - (diagCharAlgHom q (s ^ 2)).toLinearMap)) a *
          leftInvOp q (cinv • ((counit q).toLinearMap -
            (diagCharAlgHom q (s ^ 2)).toLinearMap)) a) ≤ 0 := by
  rw [haarState, zeroWeight_cartan_eq_neg_square q _ s cinv a ha, ← haarState]
  exact neg_nonpos.2 (haarState_star_mul_self_nonneg q hq0 hq _)

/-- At the parameter `q = s⁻²` (bean `qou-ewqp`), which is positive automatically. -/
theorem haarState_field_pair_nonpos (s : Kˣ)
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((((s ^ 2)⁻¹ : Kˣ) : K) ^ n - 1)) (s0 sp sm : K)
    (a : OqSU2 K (s ^ 2)⁻¹) (ha : compactStar (s ^ 2)⁻¹ a = a) :
    haarState (s ^ 2)⁻¹ (field (s ^ 2)⁻¹ s0 sp sm a * field (s ^ 2)⁻¹ s0 sm sp a) ≤ 0 := by
  rw [haarState, zeroWeight_field_pair_eq_neg_square _ s0 sp sm s a ha, ← haarState]
  exact neg_nonpos.2 (haarState_star_mul_self_nonneg (s ^ 2)⁻¹ (inv_sq_unit_pos s) hq _)

/-- `h(X₊ a · X₋ a) ≤ 0` at the parameter `q = s⁻²`. -/
theorem haarState_plusMinus_nonpos (s : Kˣ)
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((((s ^ 2)⁻¹ : Kˣ) : K) ^ n - 1))
    (a : OqSU2 K (s ^ 2)⁻¹) (ha : compactStar (s ^ 2)⁻¹ a = a) :
    haarState (s ^ 2)⁻¹ (fieldPlus (s ^ 2)⁻¹ a * fieldMinus (s ^ 2)⁻¹ a) ≤ 0 :=
  haarState_field_pair_nonpos s hq 0 1 0 a ha

end QOU.AlgebraicSubstrate.OqSU2
