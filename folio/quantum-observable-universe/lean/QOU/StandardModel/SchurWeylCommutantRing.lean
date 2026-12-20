import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Ring-level steps of the three-strand Schur–Weyl commutant proofs

The commutant proofs in `SchurWeylCommutantQ.lean` (`q = 1`) and `SchurWeylCommutantJimbo.lean`
(generic `q`) are statements about endomorphisms of a module. Their individual steps are not: each
"kill" step only uses that two additive maps commute and that a scalar is a unit, and the weight
step only uses arithmetic in the base ring. This file states those steps at that level, over a
commutative ring `R` acting on an additive group `A`, so the module-level files only assemble them.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.JimboColour

section KillSteps

variable {R A : Type*} [CommRing R] [AddCommGroup A] [DistribMulAction R A]

/-- If `D` commutes with `X`, kills `e_w`, and `X e_w = e_u`, then `D` kills `e_u`. -/
theorem kill_of_commute (D X : A →+ A) (hX : ∀ v, D (X v) = X (D v)) {ew eu : A}
    (hw : D ew = 0) (h : X ew = eu) : D eu = 0 := by
  rw [← h, hX, hw, map_zero]

/-- If `D` commutes with `X` and with scalars, kills `e_w`, and `X e_w = c • e_u` with `c` a
unit, then `D` kills `e_u`. -/
theorem kill_of_commute_smul (D X : A →+ A) (hD : ∀ (c : R) v, D (c • v) = c • D v)
    (hX : ∀ v, D (X v) = X (D v)) {ew eu : A} {c : R} (hc : IsUnit c)
    (hw : D ew = 0) (h : X ew = c • eu) : D eu = 0 := by
  have hz : D (X ew) = 0 := by rw [hX, hw, map_zero]
  rw [h, hD] at hz
  exact hc.smul_eq_zero.mp hz

/-- Value swap at `q = 1`: if `D` commutes with `E` and `F`, kills `e_w`, and
`F (E e_w) = e_w + e_u`, then `D` kills `e_u`. -/
theorem kill_swap (D E F : A →+ A) (hE : ∀ v, D (E v) = E (D v)) (hF : ∀ v, D (F v) = F (D v))
    {ew eu : A} (hw : D ew = 0) (h : F (E ew) = ew + eu) : D eu = 0 := by
  have hz : D (F (E ew)) = 0 := by rw [hF, hE, hw, map_zero, map_zero]
  rw [h, map_add, hw, zero_add] at hz
  exact hz

/-- Value swap at generic `q`: as `kill_swap`, with `F (E e_w) = a • e_w + b • e_u`, `b` a unit. -/
theorem kill_swap_smul (D E F : A →+ A) (hD : ∀ (c : R) v, D (c • v) = c • D v)
    (hE : ∀ v, D (E v) = E (D v)) (hF : ∀ v, D (F v) = F (D v)) {ew eu : A} {a b : R}
    (hb : IsUnit b) (hw : D ew = 0) (h : F (E ew) = a • ew + b • eu) : D eu = 0 := by
  have hz : D (F (E ew)) = 0 := by rw [hF, hE, hw, map_zero, map_zero]
  rw [h, map_add, hD, hD, hw, smul_zero, zero_add] at hz
  exact hb.smul_eq_zero.mp hz

end KillSteps

section Weights

variable {R : Type*} [CommRing R] {q qi : R}

/-- Power cancellation: `(q ^ a * qi ^ b - 1) * r = 0` forces `r = 0` once `a ≠ b` are at most `3`. -/
theorem jweight_cancel (hq : q * qi = 1)
    (hpow : ∀ n : ℕ, 0 < n → n ≤ 3 → ∀ r : R, (q ^ n - 1) * r = 0 → r = 0)
    (a b : ℕ) (hab : a ≠ b) (ha : a ≤ 3) (hb : b ≤ 3) {r : R}
    (h : (q ^ a * qi ^ b - 1) * r = 0) : r = 0 := by
  rcases Nat.lt_or_gt_of_ne hab with hlt | hlt
  · obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    have he : q ^ a * qi ^ (a + n + 1) = qi ^ (n + 1) := by
      rw [show a + n + 1 = a + (n + 1) by ring, pow_add, ← mul_assoc, ← mul_pow, hq, one_pow,
        one_mul]
    rw [he] at h
    have h' : q ^ (n + 1) * qi ^ (n + 1) = 1 := by rw [← mul_pow, hq, one_pow]
    exact hpow (n + 1) (by omega) (by omega) r
      (by linear_combination (-(q ^ (n + 1))) * h + r * h')
  · obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    have he : q ^ (b + n + 1) * qi ^ b = q ^ (n + 1) := by
      rw [show b + n + 1 = (n + 1) + b by ring, pow_add, mul_assoc, ← mul_pow, hq, one_pow,
        mul_one]
    rw [he] at h
    exact hpow (n + 1) (by omega) (by omega) r h

end Weights

open LaurentPolynomial

/-- In `ℤ[T, T⁻¹]`, `T ^ n - 1` is a non-zero-divisor for every `n > 0`. -/
theorem laurent_T_pow_sub_one_nzd (n : ℕ) (hn : 0 < n) (r : LaurentPolynomial ℤ)
    (h : ((T 1 : LaurentPolynomial ℤ) ^ n - 1) * r = 0) : r = 0 := by
  refine (mul_eq_zero.mp h).resolve_left fun h0 => ?_
  rw [T_pow, sub_eq_zero, ← T_zero] at h0
  have h1 := congrArg degree h0
  rw [degree_T, degree_T, WithBot.coe_inj] at h1
  omega

end QOU.StandardModel.JimboColour
