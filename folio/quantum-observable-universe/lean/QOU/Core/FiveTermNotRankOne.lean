import Mathlib.NumberTheory.Padics.PadicVal.Basic
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.NoZeroSMulDivisors.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum.Prime

set_option autoImplicit false

/-!
# The five-term relation does not have a rank-one space of solutions

`conj:q-dilogarithm-unique` asserted that the maps `f` with
`f(y) + f(x) = f(xy) + f(x(1-y)/(1-xy)) + f(y(1-x)/(1-xy))` form a module of rank one. This file
refutes it.

Let `v, w` be two maps on a field `F` that turn products of nonzero elements into sums and vanish
at `-1`. The function `f(x) = v(x) w(1-x) - w(x) v(1-x)`, with `f(0) = f(1) = 0`, satisfies the
relation (`bracket_fiveTerm`). It is the pairing of `v ∧ w` with `x ∧ (1 - x)`, the symbol that
vanishes on the five-term combinations in the definition of the Bloch group.

On `F = ℚ` the pairs of `p`-adic valuations at `(2, 3)` and at `(2, 5)` give two solutions with
values `2, 0` and `0, 2` at `4, -4`. They pull back to every ring `H` with a ring homomorphism to
`ℚ`, for example a Hecke algebra over `ℤ[q, q⁻¹]` with `q` and its generators sent to `1`.
So no single `f₀` spans the solutions on `H` (`not_rank_one`).

-- Ref: [bloch2000] S. Bloch, *Higher regulators, algebraic K-theory, and zeta functions of elliptic
--   curves*, CRM Monograph 11 (the symbol x ∧ (1 - x) and the five-term relation).
-- Ref: [suslin1991] A. A. Suslin, *K₃ of a field and the Bloch group*, §1.
-/

namespace QOU.FiveTermNotRankOne

section Field

variable {F : Type*} [Field F]

/-- A map that turns products of nonzero elements into sums, and vanishes at `-1`. -/
structure IsLog (v : F → ℤ) : Prop where
  map_mul : ∀ x y : F, x ≠ 0 → y ≠ 0 → v (x * y) = v x + v y
  map_neg_one : v (-1) = 0

variable {v w : F → ℤ}

theorem IsLog.map_one (hv : IsLog v) : v 1 = 0 := by
  have := hv.map_mul 1 1 one_ne_zero one_ne_zero
  rw [mul_one] at this; omega

theorem IsLog.map_div (hv : IsLog v) {x y : F} (hx : x ≠ 0) (hy : y ≠ 0) :
    v (x / y) = v x - v y := by
  have := hv.map_mul (x / y) y (div_ne_zero hx hy) hy
  rw [div_mul_cancel₀ x hy] at this; omega

open Classical in
/-- `v(x) w(1-x) - w(x) v(1-x)`, extended by zero to `x = 0, 1`. -/
noncomputable def bracket (v w : F → ℤ) (x : F) : ℤ :=
  if x = 0 ∨ x = 1 then 0 else v x * w (1 - x) - w x * v (1 - x)

theorem bracket_zero : bracket v w 0 = 0 := by simp [bracket]

theorem bracket_one : bracket v w 1 = 0 := by simp [bracket]

theorem bracket_of_ne {x : F} (h0 : x ≠ 0) (h1 : x ≠ 1) :
    bracket v w x = v x * w (1 - x) - w x * v (1 - x) := by simp [bracket, h0, h1]

/-- The five-term relation, whenever `1 - xy ≠ 0`. -/
theorem bracket_fiveTerm (hv : IsLog v) (hw : IsLog w) {x y : F} (hxy : 1 - x * y ≠ 0) :
    bracket v w y + bracket v w x =
      bracket v w (x * y) + bracket v w (x * (1 - y) / (1 - x * y)) +
        bracket v w (y * (1 - x) / (1 - x * y)) := by
  by_cases hx0 : x = 0
  · subst hx0; simp [bracket_zero]
  by_cases hy0 : y = 0
  · subst hy0; simp [bracket_zero]
  by_cases hx1 : x = 1
  · subst hx1
    have h : (1 : F) - y ≠ 0 := by simpa using hxy
    simp [bracket_zero, bracket_one, div_self h]
  by_cases hy1 : y = 1
  · subst hy1
    have h : (1 : F) - x ≠ 0 := by simpa using hxy
    simp [bracket_zero, bracket_one, div_self h]
  have hX : 1 - x ≠ 0 := sub_ne_zero.mpr (Ne.symm hx1)
  have hY : 1 - y ≠ 0 := sub_ne_zero.mpr (Ne.symm hy1)
  have h1a : 1 - x * (1 - y) / (1 - x * y) = (1 - x) / (1 - x * y) := by
    rw [eq_div_iff hxy, sub_mul, div_mul_cancel₀ _ hxy]; ring
  have h1b : 1 - y * (1 - x) / (1 - x * y) = (1 - y) / (1 - x * y) := by
    rw [eq_div_iff hxy, sub_mul, div_mul_cancel₀ _ hxy]; ring
  have ha1 : x * (1 - y) / (1 - x * y) ≠ 1 := fun h => by
    rw [h, sub_self] at h1a; exact div_ne_zero hX hxy h1a.symm
  have hb1 : y * (1 - x) / (1 - x * y) ≠ 1 := fun h => by
    rw [h, sub_self] at h1b; exact div_ne_zero hY hxy h1b.symm
  rw [bracket_of_ne hx0 hx1, bracket_of_ne hy0 hy1,
    bracket_of_ne (mul_ne_zero hx0 hy0) fun h => hxy (by rw [h, sub_self]),
    bracket_of_ne (div_ne_zero (mul_ne_zero hx0 hY) hxy) ha1,
    bracket_of_ne (div_ne_zero (mul_ne_zero hy0 hX) hxy) hb1, h1a, h1b,
    hv.map_div (mul_ne_zero hx0 hY) hxy, hw.map_div (mul_ne_zero hx0 hY) hxy,
    hv.map_div (mul_ne_zero hy0 hX) hxy, hw.map_div (mul_ne_zero hy0 hX) hxy,
    hv.map_div hX hxy, hw.map_div hX hxy, hv.map_div hY hxy, hw.map_div hY hxy,
    hv.map_mul _ _ hx0 hY, hw.map_mul _ _ hx0 hY, hv.map_mul _ _ hy0 hX, hw.map_mul _ _ hy0 hX,
    hv.map_mul _ _ hx0 hy0, hw.map_mul _ _ hx0 hy0]
  ring

end Field

/-- The `p`-adic valuation on `ℚ` is such a map. -/
theorem isLog_padicValRat (p : ℕ) [Fact p.Prime] : IsLog (padicValRat p) where
  map_mul _ _ hx hy := padicValRat.mul hx hy
  map_neg_one := by simp

/-- `f` satisfies the five-term relation at all `x, y` for which `1 - xy` is invertible. -/
def FiveTerm {H : Type*} [Ring H] (f : H → H) : Prop :=
  ∀ x y z : H, (1 - x * y) * z = 1 → z * (1 - x * y) = 1 →
    f y + f x = f (x * y) + f (x * (1 - y) * z) + f (y * (1 - x) * z)

section Ring

variable {H : Type*} [Ring H] (ε : H →+* ℚ)

/-- The solution on `H` pulled back from the valuations at `p` and `p'`. -/
noncomputable def sol (p p' : ℕ) (x : H) : H :=
  ((bracket (padicValRat p) (padicValRat p') (ε x) : ℤ) : H)

theorem sol_fiveTerm (p p' : ℕ) [Fact p.Prime] [Fact p'.Prime] : FiveTerm (sol ε p p') := by
  intro x y z hz _
  have h1 : (1 - ε x * ε y) * ε z = 1 := by simpa using congrArg ε hz
  have hne : 1 - ε x * ε y ≠ 0 := fun h => by simp [h] at h1
  have hzz : ε z = (1 - ε x * ε y)⁻¹ := eq_inv_of_mul_eq_one_right h1
  have h := bracket_fiveTerm (isLog_padicValRat p) (isLog_padicValRat p') hne
  simp only [sol, map_mul, map_sub, map_one, hzz, ← div_eq_mul_inv]
  exact_mod_cast congrArg (Int.cast : ℤ → H) h

private theorem val (p : ℕ) [Fact p.Prime] (n k m : ℕ) (hn : n = p ^ k * m) (hm : ¬ p ∣ m) :
    padicValRat p (n : ℚ) = k := by
  have hm0 : m ≠ 0 := fun h => hm (h ▸ dvd_zero p)
  have hp : p ≠ 0 := (Fact.out : p.Prime).ne_zero
  rw [padicValRat.of_nat, hn, padicValNat.mul (pow_ne_zero _ hp) hm0, padicValNat.prime_pow,
    padicValNat.eq_zero_of_not_dvd hm, add_zero]

/-- The values at `4` and `-4`: `(2, 0)` for the primes `2, 3`, and `(0, 2)` for `2, 5`. -/
theorem sol_values :
    sol ε 2 3 4 = 2 ∧ sol ε 2 3 (-4) = 0 ∧ sol ε 2 5 4 = 0 ∧ sol ε 2 5 (-4) = 2 := by
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  have a2 : padicValRat 2 (4 : ℚ) = 2 := val 2 4 2 1 (by norm_num) (by norm_num)
  have a3 : padicValRat 3 (4 : ℚ) = 0 := val 3 4 0 4 (by norm_num) (by norm_num)
  have a5 : padicValRat 5 (4 : ℚ) = 0 := val 5 4 0 4 (by norm_num) (by norm_num)
  have b2 : padicValRat 2 (3 : ℚ) = 0 := val 2 3 0 3 (by norm_num) (by norm_num)
  have b3 : padicValRat 3 (3 : ℚ) = 1 := val 3 3 1 1 (by norm_num) (by norm_num)
  have b5 : padicValRat 5 (3 : ℚ) = 0 := val 5 3 0 3 (by norm_num) (by norm_num)
  have c2 : padicValRat 2 (5 : ℚ) = 0 := val 2 5 0 5 (by norm_num) (by norm_num)
  have c3 : padicValRat 3 (5 : ℚ) = 0 := val 3 5 0 5 (by norm_num) (by norm_num)
  have c5 : padicValRat 5 (5 : ℚ) = 1 := val 5 5 1 1 (by norm_num) (by norm_num)
  have e4 : ε 4 = 4 := map_ofNat ε 4
  have em4 : ε (-4) = -4 := by rw [map_neg, e4]
  have s4 : (1 : ℚ) - 4 = -3 := by norm_num
  have sm4 : (1 : ℚ) - -4 = 5 := by norm_num
  have n4 : ∀ v w : ℚ → ℤ, bracket v w 4 = v 4 * w (-3) - w 4 * v (-3) := fun v w => by
    rw [bracket_of_ne (by norm_num) (by norm_num), s4]
  have nm4 : ∀ v w : ℚ → ℤ, bracket v w (-4) = v (-4) * w 5 - w (-4) * v 5 := fun v w => by
    rw [bracket_of_ne (by norm_num) (by norm_num), sm4]
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp [sol, e4, em4, n4, nm4, a2, a3, a5, b2, b3, b5, c2, c3, c5]

include ε in
/-- **The solutions of the five-term relation are not a module of rank one.** Let `H` be a
torsion-free algebra over a commutative ring `R` of characteristic zero, with a ring homomorphism
to `ℚ`. No single map `f₀` has every solution as a multiple `c • f₀`. -/
theorem not_rank_one {R : Type*} [CommRing R] [CharZero R] [IsDomain R] [Algebra R H]
    [NoZeroSMulDivisors R H] [Nontrivial H] :
    ¬ ∃ f₀ : H → H, ∀ f : H → H, FiveTerm f → ∃ c : R, ∀ x, f x = c • f₀ x := by
  rintro ⟨f₀, hf⟩
  haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  obtain ⟨c₁, h₁⟩ := hf _ (sol_fiveTerm ε 2 3)
  obtain ⟨c₂, h₂⟩ := hf _ (sol_fiveTerm ε 2 5)
  obtain ⟨v1, -, v3, v4⟩ := sol_values ε
  have two : (2 : H) ≠ 0 := fun h => by
    have : (2 : R) • (1 : H) = 0 := by rw [← h, ofNat_smul_eq_nsmul]; norm_num
    exact (smul_eq_zero.mp this).elim two_ne_zero one_ne_zero
  have hc : c₂ • (2 : H) = 0 := by
    rw [← v1, h₁, smul_comm, ← h₂, v3, smul_zero]
  have hc2 : c₂ = 0 := (smul_eq_zero.mp hc).resolve_right two
  exact two (by rw [← v4, h₂, hc2, zero_smul])

end Ring

end QOU.FiveTermNotRankOne
