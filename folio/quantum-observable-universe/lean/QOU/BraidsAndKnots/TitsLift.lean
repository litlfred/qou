import QOU.BraidsAndKnots.CasimirMonodromyData
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Data.Matrix.Basis
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp

/-!
# The Tits lifts of the adjacent transpositions in an integrable `𝔤𝔩_n`-module

Let `x_ab` satisfy the `𝔤𝔩_n` commutation relations in a `ℚ`-algebra `A`, with `x_ab` nilpotent
for `a ≠ b`; every finite-dimensional module gives this. With `e_j = x_{j,j+1}`,
`f_j = x_{j+1,j}` put

  `T_j = exp(e_j) exp(−f_j) exp(e_j)`.

* `tits_mul`: `T_j x_ab = ± x_{s_j a, s_j b} T_j`.
* `tits_braid`, `tits_comm`: the `T_j` satisfy the braid relations.
* `titsResidues`: so the Casimir residues of the module, with the `T_j`, are `BraidedResidues`,
  and the monodromy of its Casimir connection exists.

The exponentials are finite sums. Write `x(X) = Σ X_ab x_ab` for a rational matrix `X`. If
`Y² = 0`, then `exp(x(Y)) x(X) = x((1 + Y) X (1 − Y)) exp(x(Y))`, because the third commutator of
`Y` with `X` vanishes (`nexp_mul_lin`). So conjugation by `T_j` is conjugation of matrices by
`g_j = (1 + E_{j,j+1})(1 − E_{j+1,j})(1 + E_{j,j+1})`, a signed permutation matrix. In particular
`T_i T_{i+1}` carries `e_i, f_i` to `e_{i+1}, f_{i+1}`, hence carries `T_i` to `T_{i+1}`, which is
the braid relation.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), §2 (Tits extension).
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

open Finset Matrix KZHolonomy

variable {A : Type*} [Ring A] [Algebra ℚ A]

/-! ### The exponential of a nilpotent element -/

/-- The divided power `y^k / k!`. -/
def dpow (y : A) (k : ℕ) : A := (k.factorial : ℚ)⁻¹ • y ^ k

/-- `exp y`, a finite sum when `y` is nilpotent. -/
noncomputable def nexp (y : A) : A := ∑ k ∈ range (nilpotencyClass y), dpow y k

lemma succ_smul_dpow (y : A) (k : ℕ) : ((k : ℚ) + 1) • dpow y (k + 1) = y * dpow y k := by
  have hk : (k.factorial : ℚ) ≠ 0 := by exact_mod_cast k.factorial_ne_zero
  have hk' : (k : ℚ) + 1 ≠ 0 := by positivity
  rw [dpow, dpow, mul_smul_comm, ← pow_succ', smul_smul]
  congr 1
  rw [Nat.factorial_succ]; push_cast; field_simp

lemma nexp_eq_sum {y : A} {N : ℕ} (h : y ^ N = 0) : nexp y = ∑ k ∈ range N, dpow y k := by
  refine sum_subset (range_subset_range.2 (Nat.sInf_le h)) fun k _ hk => ?_
  rw [dpow, pow_eq_zero_of_le (by simpa using hk) (pow_nilpotencyClass ⟨N, h⟩), smul_zero]

lemma isUnit_nexp {y : A} (h : IsNilpotent y) : IsUnit (nexp y) := by
  obtain ⟨N, hN⟩ := h
  have hN' : y ^ (N + 1) = 0 := by rw [pow_succ, hN, zero_mul]
  rw [nexp_eq_sum hN', sum_range_succ']
  have h0 : dpow y 0 = 1 := by simp [dpow]
  rw [h0]
  rw [add_comm]
  refine IsNilpotent.isUnit_one_add ?_
  have hs : ∑ k ∈ range N, dpow y (k + 1) =
      y * ∑ k ∈ range N, ((k + 1).factorial : ℚ)⁻¹ • y ^ k := by
    rw [mul_sum]; exact sum_congr rfl fun k _ => by rw [dpow, mul_smul_comm, pow_succ']
  rw [hs]
  exact (Commute.sum_right _ _ _ fun k _ =>
    ((Commute.refl y).pow_right k).smul_right _).isNilpotent_mul_right ⟨N, hN⟩

/-- An element that carries `y` to `y'` carries `exp y` to `exp y'`. -/
lemma mul_nexp {y y' : A} {T : A} (hy : IsNilpotent y) (hy' : IsNilpotent y')
    (h : T * y = y' * T) : T * nexp y = nexp y' * T := by
  obtain ⟨M, hM⟩ := hy
  obtain ⟨N, hN⟩ := hy'
  rw [nexp_eq_sum (N := M + N) (by rw [pow_add, hM, zero_mul]),
    nexp_eq_sum (N := M + N) (by rw [pow_add, hN, mul_zero]), mul_sum, sum_mul]
  have hs : SemiconjBy T y y' := h
  exact sum_congr rfl fun k _ => by
    rw [dpow, dpow, mul_smul_comm, smul_mul_assoc, (hs.pow_right k).eq]

/-- The commutation of a divided power of `y` past `u`, when `y` commutes with the second
commutator. -/
lemma dpow_mul {y u z w : A} (hz : y * u = u * y + z) (hw : y * z = z * y + (2 : ℚ) • w)
    (hyw : y * w = w * y) (k : ℕ) :
    dpow y (k + 2) * u = u * dpow y (k + 2) + z * dpow y (k + 1) + w * dpow y k := by
  have h0 : dpow y 0 = 1 := by simp [dpow]
  have h1 : dpow y 1 = y := by simp [dpow]
  have step : ∀ j : ℕ, dpow y (j + 1) = ((j : ℚ) + 1)⁻¹ • (y * dpow y j) := fun j => by
    rw [← succ_smul_dpow, smul_smul, inv_mul_cancel₀ (by positivity), one_smul]
  induction k with
  | zero =>
    rw [step 1, h1, h0]
    simp only [smul_mul_assoc, mul_smul_comm]
    have : y * y * u = u * (y * y) + (2 : ℚ) • (z * y) + (2 : ℚ) • w := by
      rw [mul_assoc, hz, mul_add, hw, ← mul_assoc, hz, add_mul, two_smul ℚ (z * y)]
      noncomm_ring
    rw [this]
    simp only [smul_add, smul_smul, mul_one]
    norm_num
  | succ k ih =>
    have e1 := succ_smul_dpow y (k + 1)
    have e0 := succ_smul_dpow y k
    have key : y * dpow y (k + 2) * u = ((k : ℚ) + 3) •
        (u * dpow y (k + 3) + z * dpow y (k + 2) + w * dpow y (k + 1)) := by
      have e2 := succ_smul_dpow y (k + 2)
      rw [mul_assoc, ih, mul_add, mul_add, ← mul_assoc, ← mul_assoc, ← mul_assoc, hz, hw, hyw,
        add_mul, add_mul, mul_assoc u, mul_assoc z, mul_assoc w, ← e2, ← e1, ← e0]
      simp only [mul_smul_comm, smul_mul_assoc]
      push_cast
      module
    conv_lhs => rw [step (k + 2)]
    rw [smul_mul_assoc]
    push_cast
    rw [key, smul_smul, show ((k : ℚ) + 2 + 1)⁻¹ * (k + 3) = 1 by
      rw [show (k : ℚ) + 2 + 1 = k + 3 by ring]; exact inv_mul_cancel₀ (by positivity), one_smul]

lemma nexp_mul {y u z w : A} (hy : IsNilpotent y) (hz : y * u = u * y + z)
    (hw : y * z = z * y + (2 : ℚ) • w) (hyw : y * w = w * y) :
    nexp y * u = (u + z + w) * nexp y := by
  obtain ⟨N, hN⟩ := hy
  have h0 : dpow y 0 = 1 := by simp [dpow]
  have h1 : dpow y 1 = y := by simp [dpow]
  have e2 : nexp y = ∑ k ∈ range (N + 2), dpow y k := nexp_eq_sum (by rw [pow_add, hN, zero_mul])
  have e1 : nexp y = ∑ k ∈ range (N + 1), dpow y k := nexp_eq_sum (by rw [pow_add, hN, zero_mul])
  have e0 : nexp y = ∑ k ∈ range N, dpow y k := nexp_eq_sum hN
  rw [add_mul, add_mul]
  conv_lhs => rw [e2]
  conv_rhs => arg 1; arg 1; rw [e2]
  conv_rhs => arg 1; arg 2; rw [e1]
  conv_rhs => arg 2; rw [e0]
  rw [sum_range_succ', sum_range_succ', sum_range_succ' _ N]
  simp only [add_mul, mul_add, sum_mul, mul_sum, zero_add, h0, h1, dpow_mul hz hw hyw,
    sum_add_distrib, hz, one_mul, mul_one]
  abel

/-! ### Matrices acting through the generators -/

variable {n : ℕ} {x : Fin n → Fin n → A}

/-- `x(X) = Σ X_ab x_ab`. -/
def lin (x : Fin n → Fin n → A) (X : Matrix (Fin n) (Fin n) ℚ) : A := ∑ a, ∑ b, X a b • x a b

lemma lin_add (X Y : Matrix (Fin n) (Fin n) ℚ) : lin x (X + Y) = lin x X + lin x Y := by
  simp only [lin, Matrix.add_apply, add_smul, sum_add_distrib]

lemma lin_smul (c : ℚ) (X : Matrix (Fin n) (Fin n) ℚ) : lin x (c • X) = c • lin x X := by
  simp only [lin, Matrix.smul_apply, smul_eq_mul, MulAction.mul_smul, smul_sum]

lemma lin_sub (X Y : Matrix (Fin n) (Fin n) ℚ) : lin x (X - Y) = lin x X - lin x Y := by
  simp only [lin, Matrix.sub_apply, sub_smul, sum_sub_distrib]

lemma lin_single (a b : Fin n) (c : ℚ) : lin x (single a b c) = c • x a b := by
  rw [lin, sum_eq_single_of_mem a (mem_univ _), sum_eq_single_of_mem b (mem_univ _),
    single_apply_same]
  · intro d _ hd; rw [single_apply_of_col_ne _ _ hd.symm, zero_smul]
  · intro d _ hd
    exact sum_eq_zero fun b' _ => by rw [single_apply_of_row_ne hd.symm, zero_smul]

/-- `x(·)` carries commutators of matrices to commutators. -/
lemma lin_comm (hx : GLRelations x) (Y X : Matrix (Fin n) (Fin n) ℚ) :
    lin x Y * lin x X = lin x X * lin x Y + lin x (Y * X - X * Y) := by
  have key : ∀ (i j k l : Fin n) (c d : ℚ),
      lin x (single i j c) * lin x (single k l d) = lin x (single k l d) * lin x (single i j c) +
        lin x (single i j c * single k l d - single k l d * single i j c) := fun i j k l c d => by
    have h := sub_eq_iff_eq_add.1 (hx i j k l)
    rw [lin_sub, lin_single, lin_single, smul_mul_smul_comm, smul_mul_smul_comm, h, smul_add,
      mul_comm d c, add_comm]
    congr 1
    by_cases h1 : j = k <;> by_cases h2 : l = i <;>
      simp [h1, h2, single_mul_single_same, single_mul_single_of_ne, lin_single, smul_sub,
        mul_comm d c, show lin x (0 : Matrix (Fin n) (Fin n) ℚ) = 0 by simp [lin]]
  induction Y using Matrix.induction_on' with
  | h_zero => simp [lin]
  | h_add p q hp hq =>
    rw [lin_add, add_mul, hp, hq, mul_add, add_mul, mul_add, add_sub_add_comm, lin_add]; abel
  | h_std_basis i j c =>
    induction X using Matrix.induction_on' with
    | h_zero => simp [lin]
    | h_add p q hp hq =>
      rw [lin_add, mul_add, hp, hq, add_mul, mul_add, add_mul, add_sub_add_comm, lin_add]; abel
    | h_std_basis k l d => exact key i j k l c d

/-- **Conjugation by `exp(x(Y))` for `Y² = 0`** is conjugation of matrices by `1 + Y`. -/
theorem nexp_mul_lin (hx : GLRelations x) {Y : Matrix (Fin n) (Fin n) ℚ} (hY : Y * Y = 0)
    (hn : IsNilpotent (lin x Y)) (X : Matrix (Fin n) (Fin n) ℚ) :
    nexp (lin x Y) * lin x X = lin x ((1 + Y) * X * (1 - Y)) * nexp (lin x Y) := by
  have hYY : ∀ Z : Matrix (Fin n) (Fin n) ℚ, Y * (Y * Z) = 0 := fun Z => by
    rw [← mul_assoc, hY, zero_mul]
  have hw : lin x Y * lin x (Y * X - X * Y) =
      lin x (Y * X - X * Y) * lin x Y + (2 : ℚ) • lin x (-(Y * X * Y)) := by
    rw [lin_comm hx, ← lin_smul]
    congr 2
    rw [mul_sub, sub_mul, hYY, mul_assoc X, hY, mul_zero, two_smul, ← mul_assoc]
    abel
  have hyw : lin x Y * lin x (-(Y * X * Y)) = lin x (-(Y * X * Y)) * lin x Y := by
    rw [lin_comm hx, mul_neg, neg_mul, mul_assoc Y, hYY, mul_assoc Y, mul_assoc X, hY]
    simp [lin]
  rw [nexp_mul hn (lin_comm hx Y X) hw hyw, ← lin_add, ← lin_add]
  congr 2
  noncomm_ring

/-! ### The Tits lift -/

/-- `exp(x_ij) exp(−x_ji) exp(x_ij)`. -/
noncomputable def tits (x : Fin n → Fin n → A) (i j : Fin n) : A :=
  nexp (x i j) * nexp (-x j i) * nexp (x i j)

lemma isUnit_tits (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b)) {i j : Fin n} (hij : i ≠ j) :
    IsUnit (tits x i j) :=
  ((isUnit_nexp (hnil i j hij)).mul (isUnit_nexp (isNilpotent_neg_iff.2 (hnil j i hij.symm)))).mul
    (isUnit_nexp (hnil i j hij))

/-- The sign of the Tits lift: `−1` at `i`, `1` elsewhere. -/
def titsSign (i a : Fin n) : ℤˣ := if a = i then -1 else 1

/-- **`T_ij` acts on the generators by the transposition `(i j)`, up to sign.** -/
theorem tits_mul (hx : GLRelations x) (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b))
    {i j : Fin n} (hij : i ≠ j) (a b : Fin n) :
    tits x i j * x a b = ((titsSign i a * titsSign i b : ℤˣ) : ℤ) •
      (x (Equiv.swap i j a) (Equiv.swap i j b) * tits x i j) := by
  set E : Matrix (Fin n) (Fin n) ℚ := single i j 1 with hE
  set F : Matrix (Fin n) (Fin n) ℚ := single j i (-1) with hF
  have hEE : E * E = 0 := single_mul_single_of_ne _ _ _ _ hij.symm _
  have hFF : F * F = 0 := single_mul_single_of_ne _ _ _ _ hij _
  have xE : lin x E = x i j := by rw [hE, lin_single, one_smul]
  have xF : lin x F = -x j i := by rw [hF, lin_single, neg_one_smul]
  have nE : IsNilpotent (lin x E) := xE ▸ hnil i j hij
  have nF : IsNilpotent (lin x F) := xF ▸ (isNilpotent_neg_iff.2 (hnil j i hij.symm))
  have conj : ∀ X, tits x i j * lin x X = lin x ((1 + E) * ((1 + F) * ((1 + E) * X * (1 - E)) *
      (1 - F)) * (1 - E)) * tits x i j := fun X => by
    rw [tits, ← xE, ← xF, mul_assoc, nexp_mul_lin hx hEE nE, ← mul_assoc, mul_assoc (nexp _),
      nexp_mul_lin hx hFF nF, ← mul_assoc, nexp_mul_lin hx hEE nE]
    simp only [mul_assoc]
  set g : Matrix (Fin n) (Fin n) ℚ := (1 + E) * (1 + F) * (1 + E) with hg
  set g' : Matrix (Fin n) (Fin n) ℚ := (1 - E) * (1 - F) * (1 - E) with hg'
  have cE : (1 + E) * (1 - E) = 1 := by
    rw [show (1 + E) * (1 - E) = 1 - E * E by noncomm_ring, hEE, sub_zero]
  have cF : (1 + F) * (1 - F) = 1 := by
    rw [show (1 + F) * (1 - F) = 1 - F * F by noncomm_ring, hFF, sub_zero]
  have hgg : g * g' = 1 := by
    rw [hg, hg', show (1 + E) * (1 + F) * (1 + E) * ((1 - E) * (1 - F) * (1 - E)) =
      (1 + E) * ((1 + F) * ((1 + E) * (1 - E)) * (1 - F)) * (1 - E) by simp only [mul_assoc],
      cE, mul_one, cF, mul_one, cE]
  have gval : g = 1 + E + F - single i i 1 - single j j 1 := by
    have h1 : E * F = -single i i 1 := by
      rw [hE, hF, single_mul_single_same]; ext
      simp only [single, of_apply, Matrix.neg_apply]; split_ifs <;> simp
    have h2 : F * E = -single j j 1 := by
      rw [hE, hF, single_mul_single_same]; ext
      simp only [single, of_apply, Matrix.neg_apply]; split_ifs <;> simp
    have h3 : E * F * E = -E := by rw [h1, neg_mul, hE, single_mul_single_same, one_mul]
    rw [hg, show (1 + E) * (1 + F) * (1 + E) = 1 + E + E + F + E * E + F * E + E * F + E * F * E by
      noncomm_ring, h3, h1, h2, hEE]
    abel
  have gapp : ∀ c d, g c d = if c = Equiv.swap i j d then (((titsSign i d : ℤˣ) : ℤ) : ℚ) else 0 := by
    intro c d
    rw [gval, hE, hF]
    simp only [Matrix.sub_apply, Matrix.add_apply, single, of_apply, Matrix.one_apply,
      Equiv.swap_apply_def, titsSign]
    have := hij.symm
    by_cases h1 : d = i
    · subst h1
      by_cases h2 : c = d
      · subst h2; simp [hij, this]
      · by_cases h3 : c = j
        · subst h3; simp [hij, this]
        · simp [this, h2, h3, Ne.symm h2, Ne.symm h3]
    · by_cases h4 : d = j
      · subst h4
        by_cases h2 : c = i
        · subst h2; simp [hij, this]
        · by_cases h3 : c = d
          · subst h3; simp [hij, this]
          · simp [hij, this, h2, h3, Ne.symm h2, Ne.symm h3]
      · by_cases h2 : c = d
        · subst h2; simp [h1, h4, Ne.symm h1, Ne.symm h4]
        · simp [h1, h4, h2, Ne.symm h1, Ne.symm h4]
  set X' : Matrix (Fin n) (Fin n) ℚ := single (Equiv.swap i j a) (Equiv.swap i j b)
    (((titsSign i a * titsSign i b : ℤˣ) : ℤ) : ℚ) with hX'
  have hint : X' * g = g * single a b 1 := by
    ext c d
    by_cases hc : c = Equiv.swap i j a <;> by_cases hd : d = b
    · subst hc hd
      rw [hX', single_mul_apply_same, mul_single_apply_same, gapp, gapp, if_pos rfl, if_pos rfl,
        mul_one, ← Int.cast_mul, ← Units.val_mul, mul_assoc, Int.units_mul_self, mul_one]
    · subst hc
      rw [hX', single_mul_apply_same, mul_single_apply_of_ne _ _ _ _ _ hd, gapp,
        if_neg (fun h => hd ((Equiv.swap i j).injective h).symm), mul_zero]
    · subst hd
      rw [hX', single_mul_apply_of_ne _ _ _ _ _ hc, mul_single_apply_same, gapp, if_neg hc, zero_mul]
    · rw [hX', single_mul_apply_of_ne _ _ _ _ _ hc, mul_single_apply_of_ne _ _ _ _ _ hd]
  have hX : (1 + E) * ((1 + F) * ((1 + E) * single a b 1 * (1 - E)) * (1 - F)) * (1 - E) = X' := by
    calc _ = g * single a b 1 * g' := by rw [hg, hg']; simp only [mul_assoc]
      _ = X' := by rw [← hint, mul_assoc, hgg, mul_one]
  have h := conj (single a b 1)
  rw [hX, hX', lin_single, lin_single, one_smul, Int.cast_smul_eq_zsmul, smul_mul_assoc] at h
  exact h

/-- An element that carries `x_ij, x_ji` to `x_kl, x_lk` carries the lift `T_ij` to `T_kl`. -/
theorem mul_tits (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b)) {i j k l : Fin n} (hij : i ≠ j)
    (hkl : k ≠ l) {T : A} (h1 : T * x i j = x k l * T) (h2 : T * x j i = x l k * T) :
    T * tits x i j = tits x k l * T := by
  have e1 := mul_nexp (hnil i j hij) (hnil k l hkl) h1
  have e2 := mul_nexp (T := T) (isNilpotent_neg_iff.2 (hnil j i hij.symm))
    (isNilpotent_neg_iff.2 (hnil l k hkl.symm)) (by
    rw [mul_neg, h2, neg_mul])
  rw [tits, tits, ← mul_assoc, ← mul_assoc, e1, mul_assoc (nexp _), e2, ← mul_assoc, mul_assoc,
    e1, ← mul_assoc]

/-- **The braid relation** `T_ab T_bc T_ab = T_bc T_ab T_bc`. -/
theorem tits_braid (hx : GLRelations x) (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b))
    {a b c : Fin n} (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c) :
    tits x a b * tits x b c * tits x a b = tits x b c * tits x a b * tits x b c := by
  have s1 : Equiv.swap b c a = a := Equiv.swap_apply_of_ne_of_ne hab hac
  have s2 : Equiv.swap a b c = c := Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm
  have h1 : tits x b c * x a b = -(x a c * tits x b c) := by
    rw [tits_mul hx hnil hbc, s1, Equiv.swap_apply_left]; simp [titsSign, hab]
  have h2 : tits x b c * x b a = -(x c a * tits x b c) := by
    rw [tits_mul hx hnil hbc, s1, Equiv.swap_apply_left]; simp [titsSign, hab]
  have h3 : tits x a b * x a c = -(x b c * tits x a b) := by
    rw [tits_mul hx hnil hab, s2, Equiv.swap_apply_left]; simp [titsSign, hac.symm]
  have h4 : tits x a b * x c a = -(x c b * tits x a b) := by
    rw [tits_mul hx hnil hab, s2, Equiv.swap_apply_left]; simp [titsSign, hac.symm]
  rw [mul_tits hnil hab hbc (T := tits x a b * tits x b c), mul_assoc]
  · rw [mul_assoc, h1, mul_neg, ← mul_assoc, h3, neg_mul, neg_neg, mul_assoc]
  · rw [mul_assoc, h2, mul_neg, ← mul_assoc, h4, neg_mul, neg_neg, mul_assoc]

/-- Lifts of disjoint transpositions commute. -/
theorem tits_comm (hx : GLRelations x) (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b))
    {a b c d : Fin n} (hab : a ≠ b) (hcd : c ≠ d) (hac : a ≠ c) (had : a ≠ d) (hbc : b ≠ c)
    (hbd : b ≠ d) : tits x a b * tits x c d = tits x c d * tits x a b := by
  have s1 : Equiv.swap a b c = c := Equiv.swap_apply_of_ne_of_ne hac.symm hbc.symm
  have s2 : Equiv.swap a b d = d := Equiv.swap_apply_of_ne_of_ne had.symm hbd.symm
  refine mul_tits hnil hcd hcd ?_ ?_ <;>
    rw [tits_mul hx hnil hab, s1, s2] <;> simp [titsSign, hac.symm, had.symm]

/-- **The Casimir residues of an integrable `𝔤𝔩_{m+1}`-module, with the Tits lifts.** -/
noncomputable def titsResidues {m : ℕ} {x : Fin (m + 1) → Fin (m + 1) → A} (hx : GLRelations x)
    (hnil : ∀ a b, a ≠ b → IsNilpotent (x a b)) : BraidedResidues m A :=
  casimirResidues hx
    (fun j => (isUnit_tits hnil (Fin.castSucc_lt_succ (i := j)).ne).unit)
    (fun i j h => Units.ext (tits_comm hx hnil (Fin.castSucc_lt_succ (i := i)).ne
      (Fin.castSucc_lt_succ (i := j)).ne (by simp [Fin.ext_iff]; omega)
      (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)))
    (fun i k h => Units.ext (by
      have hk : k.castSucc = i.succ := Fin.ext (by simp [h])
      show tits x i.castSucc i.succ * tits x k.castSucc k.succ * tits x i.castSucc i.succ =
        tits x k.castSucc k.succ * tits x i.castSucc i.succ * tits x k.castSucc k.succ
      rw [hk]
      exact tits_braid hx hnil (Fin.castSucc_lt_succ (i := i)).ne
        (by simp [Fin.ext_iff]; omega) (by simp [Fin.ext_iff]; omega)))
    (fun j => titsSign j.castSucc)
    (fun j => tits_mul hx hnil (Fin.castSucc_lt_succ (i := j)).ne)

/-- The defining representation meets the hypotheses: matrix units, for every `m`. -/
noncomputable def definingResidues (m : ℕ) (R : Type*) [CommRing R] [Algebra ℚ R] :
    BraidedResidues m (Matrix (Fin (m + 1)) (Fin (m + 1)) R) :=
  titsResidues (x := fun a b => single a b 1)
    (fun i j k l => by
      by_cases h1 : j = k <;> by_cases h2 : l = i <;>
        simp [h1, h2, single_mul_single_same, single_mul_single_of_ne])
    (fun a b hab => ⟨2, by rw [pow_two, single_mul_single_of_ne _ _ _ _ hab.symm]⟩)

end QOU.BraidsAndKnots.CasimirFlatness
