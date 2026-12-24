import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Backing for `prop:chi-lambda-w0-sign-weighting`

The three per-irrep character differences `χ_λ(𝓑_n) − χ_λ(𝓑_p)` of `H₃(q)` are the
Laurent polynomials of `rem:chi-per-irrep-cyclotomic-closed-forms` (cited input), in
multiplied-out form:

* `(3)`:     `−¼ (q⁵ + q³ − q − q⁻¹)`      `= −(q²+1)²(q²−1)/(4q)`
* `(2,1)`:   `−¼ (q³ − q + q⁻¹ − q⁻³)`     `= −(q⁴+1)(q²−1)/(4q³)`
* `(1,1,1)`: `−¼ (q + q⁻¹ − q⁻³ − q⁻⁵)`    `= −(q²+1)²(q²−1)/(4q⁵)`

The expansion at `q = 1 + ε` is the ring map `ℚ[T;T⁻¹] → ℚ⟦ε⟧` sending `T` to the unit
`1 + ε` (`LaurentPolynomial.eval₂`), and `c_k^{(λ)}` is the `ε^{2k}` coefficient.
With weights `χ_λ(w₀) = (1, 0, −1)`:
`S_k = c_k^{(3)} − c_k^{(1,1,1)}`, `S_k < 0` for all `k ≥ 1`, and for `k ≥ 3`
`S_k = ¼(2 − C(2k+2,2) − C(2k+4,4))`.
-/

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/chi-lambda-w0-sign-weighting.md

namespace QOU.MassTheory.Backing.ChiLambdaW0SignWeighting

open PowerSeries LaurentPolynomial

/-- `1 + ε` as a unit of `ℚ⟦ε⟧`, with inverse `Σ (−ε)ⁿ = rescale (−1) (1 + ε + ε² + ⋯)`. -/
noncomputable def U : ℚ⟦X⟧ˣ :=
  Units.mkOfMulEqOne (1 + X) (rescale (-1 : ℚ) (mk 1)) <| by
    have h := congrArg (rescale (-1 : ℚ)) (mk_one_mul_one_sub_eq_one ℚ)
    rw [map_mul, map_sub, map_one, rescale_X] at h
    have e : (1 + X : ℚ⟦X⟧) = 1 - PowerSeries.C (-1 : ℚ) * X := by rw [map_neg, map_one]; ring
    rw [e, mul_comm]; exact h

/-- Expansion at `q = 1 + ε`. -/
noncomputable def expand (p : ℚ[T;T⁻¹]) : ℚ⟦X⟧ := eval₂ (PowerSeries.C (R := ℚ)) U p

theorem coeff_pos_pow (n m : ℕ) : coeff m ((U ^ (n : ℤ) : ℚ⟦X⟧ˣ) : ℚ⟦X⟧) = n.choose m := by
  rw [zpow_natCast, Units.val_pow_eq_pow_val]
  have : (U : ℚ⟦X⟧) = ((1 + Polynomial.X : Polynomial ℚ) : ℚ⟦X⟧) := by
    simp [U, Polynomial.coe_X]
  rw [this, ← Polynomial.coe_pow, Polynomial.coeff_coe, Polynomial.coeff_one_add_X_pow]

theorem coeff_neg_pow (r m : ℕ) :
    coeff m ((U ^ (-((r + 1 : ℕ) : ℤ)) : ℚ⟦X⟧ˣ) : ℚ⟦X⟧) = (-1) ^ m * (r + m).choose r := by
  rw [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]
  have : ((U⁻¹ : ℚ⟦X⟧ˣ) : ℚ⟦X⟧) = rescale (-1 : ℚ) (mk 1) := rfl
  rw [this, ← map_pow, mk_one_pow_eq_mk_choose_add, coeff_rescale, coeff_mk]

/-- Character difference on the trivial channel `(3)`. -/
noncomputable def d3 : ℚ[T;T⁻¹] := LaurentPolynomial.C (-1/4) * (T 5 + T 3 - T 1 - T (-1))
/-- Character difference on the standard channel `(2,1)`. -/
noncomputable def d21 : ℚ[T;T⁻¹] := LaurentPolynomial.C (-1/4) * (T 3 - T 1 + T (-1) - T (-3))
/-- Character difference on the sign channel `(1,1,1)`. -/
noncomputable def d111 : ℚ[T;T⁻¹] := LaurentPolynomial.C (-1/4) * (T 1 + T (-1) - T (-3) - T (-5))

/-- `c_k^{(λ)}`: the `ε^{2k}` coefficient of the expansion at `q = 1 + ε`. -/
noncomputable def ck (d : ℚ[T;T⁻¹]) (k : ℕ) : ℚ := coeff (2 * k) (expand d)

/-- `S_3` character values at the long element: `(3) ↦ 1`, `(2,1) ↦ 0`, `(1,1,1) ↦ −1`. -/
def chiW0 : Fin 3 → ℚ := ![1, 0, -1]

/-- `S_k^{(w₀)} = Σ_λ χ_λ(w₀) · c_k^{(λ)}`. -/
noncomputable def S (k : ℕ) : ℚ :=
  chiW0 0 * ck d3 k + chiW0 1 * ck d21 k + chiW0 2 * ck d111 k

private theorem eT (n : ℤ) : expand (T n) = ((U ^ n : ℚ⟦X⟧ˣ) : ℚ⟦X⟧) := eval₂_T _ _ n

private theorem eC (a : ℚ) (p : ℚ[T;T⁻¹]) :
    expand (LaurentPolynomial.C a * p) = PowerSeries.C a * expand p := by
  rw [expand, map_mul, eval₂_C]; rfl

/-- `u n` := the `ε`-expansion of `q^n`. -/
private noncomputable abbrev u (n : ℤ) : ℚ⟦X⟧ := ((U ^ n : ℚ⟦X⟧ˣ) : ℚ⟦X⟧)

theorem expand_d3 : expand d3 = PowerSeries.C (-1/4 : ℚ) * (u 5 + u 3 - u 1 - u (-1)) := by
  rw [d3, eC]; simp only [expand, map_add, map_sub, eval₂_T]

theorem expand_d111 :
    expand d111 = PowerSeries.C (-1/4 : ℚ) * (u 1 + u (-1) - u (-3) - u (-5)) := by
  rw [d111, eC]; simp only [expand, map_add, map_sub, eval₂_T]

theorem coeff_u_pos (n m : ℕ) : coeff m (u n) = n.choose m := coeff_pos_pow n m

theorem coeff_u_neg (r m : ℕ) : coeff m (u (-((r + 1 : ℕ) : ℤ))) = (-1) ^ m * (r + m).choose r :=
  coeff_neg_pow r m

/-- Closed form of `S_k` for every `k`, in binomial coefficients. -/
theorem S_eq (k : ℕ) :
    S k = -1/4 * ((5 : ℕ).choose (2 * k) + (3 : ℕ).choose (2 * k) - (1 : ℕ).choose (2 * k)
            - (-1) ^ (2 * k) * ((0 + 2 * k).choose 0 : ℕ))
          + 1/4 * ((1 : ℕ).choose (2 * k) + (-1) ^ (2 * k) * ((0 + 2 * k).choose 0 : ℕ)
            - (-1) ^ (2 * k) * ((2 + 2 * k).choose 2 : ℕ)
            - (-1) ^ (2 * k) * ((4 + 2 * k).choose 4 : ℕ)) := by
  have hS : S k = ck d3 k - ck d111 k := by
    simp only [S, chiW0, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
      Matrix.cons_val_two, Matrix.tail_cons]; ring
  rw [hS, ck, ck, expand_d3, expand_d111, coeff_C_mul, coeff_C_mul]
  simp only [map_add, map_sub]
  rw [show (-1 : ℤ) = -((0 + 1 : ℕ) : ℤ) from rfl, show (-3 : ℤ) = -((2 + 1 : ℕ) : ℤ) from rfl,
    show (-5 : ℤ) = -((4 + 1 : ℕ) : ℤ) from rfl,
    show (5 : ℤ) = ((5 : ℕ) : ℤ) from rfl, show (3 : ℤ) = ((3 : ℕ) : ℤ) from rfl,
    show (1 : ℤ) = ((1 : ℕ) : ℤ) from rfl]
  simp only [coeff_u_pos, coeff_u_neg]
  ring

/-- **`prop:chi-lambda-w0-sign-weighting`.** -/
theorem chi_lambda_w0_sign_weighting :
    (∀ k, S k = ck d3 k - ck d111 k) ∧
    (∀ k, 3 ≤ k → S k = (2 - ((2 * k + 2).choose 2 : ℚ) - ((2 * k + 4).choose 4 : ℚ)) / 4) ∧
    (∀ k, 1 ≤ k → S k < 0) := by
  have hw : ∀ k, S k = ck d3 k - ck d111 k := fun k => by
    simp [S, chiW0]; ring
  have hev : ∀ k : ℕ, ((-1 : ℚ)) ^ (2 * k) = 1 := fun k => by rw [pow_mul]; norm_num
  have big : ∀ k, 3 ≤ k →
      S k = (2 - ((2 * k + 2).choose 2 : ℚ) - ((2 * k + 4).choose 4 : ℚ)) / 4 := by
    intro k hk
    rw [S_eq, hev, Nat.choose_eq_zero_of_lt (show 5 < 2 * k by omega),
      Nat.choose_eq_zero_of_lt (show 3 < 2 * k by omega),
      Nat.choose_eq_zero_of_lt (show 1 < 2 * k by omega),
      show 2 + 2 * k = 2 * k + 2 by ring, show 4 + 2 * k = 2 * k + 4 by ring]
    simp; ring
  refine ⟨hw, big, fun k hk => ?_⟩
  rcases (show k = 1 ∨ k = 2 ∨ 3 ≤ k by omega) with rfl | rfl | h3
  · rw [S_eq]; norm_num [Nat.choose]
  · rw [S_eq]; norm_num [Nat.choose]
  · rw [big k h3]
    have a3 : 3 ≤ (2 * k + 2).choose 2 :=
      le_trans (by decide : 3 ≤ Nat.choose 3 2) (Nat.choose_le_choose 2 (by omega))
    have a : (3 : ℚ) ≤ ((2 * k + 2).choose 2 : ℚ) := by exact_mod_cast a3
    have b : (1 : ℚ) ≤ ((2 * k + 4).choose 4 : ℚ) := Nat.one_le_cast.mpr (Nat.choose_pos (by omega))
    linarith

end QOU.MassTheory.Backing.ChiLambdaW0SignWeighting
