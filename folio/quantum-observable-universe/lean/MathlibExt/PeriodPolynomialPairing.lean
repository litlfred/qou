import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Eval.Coeff
import Mathlib.Algebra.CharZero.Infinite
import Mathlib.Algebra.Algebra.Rat
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The invariant pairing on period polynomials

Let `V_w` be the polynomials of degree at most `w` over a commutative `ℚ`-algebra `K` that is
a domain of characteristic `0` (e.g. `ℚ`, `ℂ`, or `ℚ[t]`).
The group `SL₂(ℤ)` acts on `V_w` on the right by the weight `-w` slash action
`(P | γ)(X) = (cX + d)^w P((aX + b)/(cX + d))`. For the generators
`T = [[1, 1], [0, 1]]` and `S = [[0, -1], [1, 0]]` this is

* `P | T = P(X + 1)` (`slashT`), and `P | T⁻¹ = P(X - 1)` (`slashTinv`);
* `P | S = X^w P(-1/X)` (`slashS`, written on coefficients, `eval_slashS` at every unit).

The pairing (Kohnen–Zagier 1984, §1.4; Paşol–Popa 2013, §2)

  `⟨P, Q⟩ = Σ_{n + m = w} (-1)^n binom(w, n)⁻¹ a_n b_m`

is the `w`-th symmetric power of the determinant pairing on `K²` (the binomial coefficients
are units of a `ℚ`-algebra; `binom(w, n)⁻¹` is `Ring.inverse`). This file proves, with no
analysis:

* `pairing_X_sub_C_pow`: pairing with `(X - b)^w` is evaluation at `b`;
* `pairing_slashT`, `pairing_slashTinv`, `pairing_slashS`, `pairing_slashU`: the pairing is
  invariant under `T`, `T⁻¹`, `S` and `U = TS`, which generate `SL₂(ℤ)`;
* `pairing_symm`: `⟨Q, P⟩ = (-1)^w ⟨P, Q⟩`;
* `slashS_slashS`: `S² = -1` acts by `(-1)^w`, the relation `S² = (TS)³` of `SL₂(ℤ)` read on
  `V_w`;
* `haberlandForm_swap`: the form `H(P, Q) = ⟨P | (T - T⁻¹), Q⟩` of Haberland's formula
  satisfies `H(Q, P) = -(-1)^w H(P, Q)`. For even `w` it is antisymmetric. This is the
  algebraic reason the constant in Haberland's formula is purely imaginary: the Petersson
  product is Hermitian and `H` is antisymmetric.

The invariance under `T` is proved without a binomial identity: pairing with `(X - b)^w` is
evaluation at `b`, translation moves `b`, and the powers `(X - b)^w` span `V_w` because a
nonzero polynomial has finitely many roots (`eq_zero_of_pow_X_sub_C`).

Haberland's formula itself, which identifies the Petersson product of two cusp forms with
`H` applied to their period polynomials, is an integral identity. It is stated as a cited
class in `QOU.Transcendental.Zeta.HaberlandPairing`.

Base ring (§7c): `[CommRing K] [IsDomain K] [CharZero K] [Algebra ℚ K]`. The pairing inverts
binomial coefficients (units of a `ℚ`-algebra) and the spanning argument needs a domain with
infinitely many points (characteristic `0`). Every field of characteristic `0` is such a
ring, so the statements include the field ones.
-/

namespace PeriodPolynomial

open Polynomial Finset

set_option linter.unusedSectionVars false

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K] [Algebra ℚ K]

/-- The invariant pairing on `V_w`: `⟨P, Q⟩ = Σ_{n ≤ w} (-1)^n binom(w, n)⁻¹ a_n b_{w-n}`. -/
noncomputable def pairing (w : ℕ) (P Q : K[X]) : K :=
  ∑ n ∈ range (w + 1), (-1) ^ n * Ring.inverse (w.choose n : K) * P.coeff n * Q.coeff (w - n)

/-- `P | T = P(X + 1)`, for `T = [[1, 1], [0, 1]]`. -/
noncomputable def slashT (P : K[X]) : K[X] := P.comp (X + 1)

/-- `P | T⁻¹ = P(X - 1)`. -/
noncomputable def slashTinv (P : K[X]) : K[X] := P.comp (X - 1)

/-- `P | S = X^w P(-1/X)` for `S = [[0, -1], [1, 0]]`, written on coefficients:
`Σ_{n ≤ w} (-1)^n a_n X^{w - n}`. See `eval_slashS`. -/
noncomputable def slashS (w : ℕ) (P : K[X]) : K[X] :=
  ∑ n ∈ range (w + 1), C ((-1) ^ n * P.coeff n) * X ^ (w - n)

/-- `P | U` for `U = TS`: first `T`, then `S`. -/
noncomputable def slashU (w : ℕ) (P : K[X]) : K[X] := slashS w (slashT P)

/-- The form of Haberland's formula: `H(P, Q) = ⟨P | (T - T⁻¹), Q⟩`. -/
noncomputable def haberlandForm (w : ℕ) (P Q : K[X]) : K :=
  pairing w (slashT P - slashTinv P) Q

/-! ### Basic facts -/

lemma choose_ne_zero' {w n : ℕ} (hn : n < w + 1) : (w.choose n : K) ≠ 0 :=
  Nat.cast_ne_zero.mpr (Nat.choose_pos (Nat.lt_succ_iff.mp hn)).ne'

/-- A nonzero natural number is a unit of a `ℚ`-algebra. -/
lemma isUnit_natCast {m : ℕ} (hm : m ≠ 0) : IsUnit (m : K) := by
  have h : IsUnit (algebraMap ℚ K m) :=
    (isUnit_iff_ne_zero.mpr (Nat.cast_ne_zero.mpr hm)).map (algebraMap ℚ K)
  simpa using h

lemma isUnit_choose {w n : ℕ} (hn : n < w + 1) : IsUnit (w.choose n : K) :=
  isUnit_natCast (Nat.choose_pos (Nat.lt_succ_iff.mp hn)).ne'

lemma natDegree_slashT_le {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) :
    (slashT P).natDegree ≤ w := by
  unfold slashT
  refine (natDegree_comp_le).trans ?_
  have : (X + 1 : K[X]).natDegree = 1 := by
    simpa using natDegree_X_add_C (1 : K)
  rw [this, mul_one]; exact hP

lemma natDegree_slashTinv_le {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) :
    (slashTinv P).natDegree ≤ w := by
  unfold slashTinv
  refine (natDegree_comp_le).trans ?_
  have : (X - 1 : K[X]).natDegree = 1 := by
    simpa using natDegree_X_sub_C (1 : K)
  rw [this, mul_one]; exact hP

@[simp] lemma slashT_slashTinv (P : K[X]) : slashT (slashTinv P) = P := by
  unfold slashT slashTinv
  rw [comp_assoc]; simp

@[simp] lemma slashTinv_slashT (P : K[X]) : slashTinv (slashT P) = P := by
  unfold slashT slashTinv
  rw [comp_assoc]; simp

lemma slashT_sub (P Q : K[X]) : slashT (P - Q) = slashT P - slashT Q := by
  simp [slashT, sub_comp]

lemma slashTinv_sub (P Q : K[X]) : slashTinv (P - Q) = slashTinv P - slashTinv Q := by
  simp [slashTinv, sub_comp]

lemma pairing_sub_left (w : ℕ) (P P' Q : K[X]) :
    pairing w (P - P') Q = pairing w P Q - pairing w P' Q := by
  simp only [pairing, coeff_sub, ← sum_sub_distrib]
  refine sum_congr rfl fun n _ => by ring

lemma pairing_sub_right (w : ℕ) (P Q Q' : K[X]) :
    pairing w P (Q - Q') = pairing w P Q - pairing w P Q' := by
  simp only [pairing, coeff_sub, ← sum_sub_distrib]
  refine sum_congr rfl fun n _ => by ring

/-- The pairing is `K`-linear in its second argument. -/
noncomputable def pairingRight (w : ℕ) (P : K[X]) : K[X] →ₗ[K] K where
  toFun Q := pairing w P Q
  map_add' Q Q' := by
    simp only [pairing, coeff_add, ← sum_add_distrib]
    refine sum_congr rfl fun n _ => by ring
  map_smul' c Q := by
    simp only [pairing, coeff_smul, smul_eq_mul, RingHom.id_apply, mul_sum]
    refine sum_congr rfl fun n _ => by ring

/-- `P ↦ P | T` as a `K`-linear map. -/
noncomputable def slashTL : K[X] →ₗ[K] K[X] where
  toFun := slashT
  map_add' A B := by simp [slashT, add_comp]
  map_smul' c A := by
    simp only [slashT, RingHom.id_apply, smul_eq_C_mul, mul_comp, C_comp]

/-! ### Pairing with `(X - b)^w` is evaluation at `b` -/

/-- **Pairing with `(X - b)^w` is evaluation at `b`.** -/
theorem pairing_X_sub_C_pow {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) (b : K) :
    pairing w P ((X - C b) ^ w) = P.eval b := by
  rw [eval_eq_sum_range' (Nat.lt_succ_of_le hP)]
  unfold pairing
  refine sum_congr rfl fun n hn => ?_
  have hn' : n ≤ w := Nat.lt_succ_iff.mp (mem_range.mp hn)
  have hc : (w.choose n : K) * Ring.inverse (w.choose n : K) = 1 :=
    Ring.mul_inverse_cancel _ (isUnit_choose (mem_range.mp hn))
  rw [sub_eq_add_neg, ← C_neg, coeff_X_add_C_pow, Nat.sub_sub_self hn', Nat.choose_symm hn']
  have h1 : ((-1 : K) ^ n) * (-1) ^ n = 1 := by rw [← pow_add, ← two_mul, pow_mul]; simp
  rw [neg_pow b n]
  calc (-1) ^ n * Ring.inverse (↑(w.choose n) : K) * P.coeff n * ((-1) ^ n * b ^ n * ↑(w.choose n))
      = P.coeff n * b ^ n * ((-1) ^ n * (-1) ^ n) *
          (↑(w.choose n) * Ring.inverse (↑(w.choose n) : K)) := by
        ring
    _ = P.coeff n * b ^ n := by rw [h1, hc]; ring

/-- **The powers `(X - b)^w` span `V_w`.** A linear functional that vanishes on every
`(X - b)^w` vanishes on every polynomial of degree at most `w`. -/
theorem eq_zero_of_pow_X_sub_C {w : ℕ} (φ : K[X] →ₗ[K] K)
    (h : ∀ b : K, φ ((X - C b) ^ w) = 0) {Q : K[X]} (hQ : Q.natDegree ≤ w) : φ Q = 0 := by
  -- the polynomial `F(r) = φ((X + r)^w) = Σ binom(w, n) φ(Xⁿ) r^{w-n}`
  set F : K[X] := ∑ n ∈ range (w + 1), C ((w.choose n : K) * φ (X ^ n)) * X ^ (w - n) with hF
  have hexp : ∀ r : K, (X + C r) ^ w =
      ∑ n ∈ range (w + 1), C (r ^ (w - n) * (w.choose n : K)) * X ^ n := by
    intro r
    conv_lhs => rw [as_sum_range' ((X + C r) ^ w) (w + 1) (by
      rw [natDegree_pow]; simp)]
    refine sum_congr rfl fun n _ => ?_
    rw [coeff_X_add_C_pow, ← C_mul_X_pow_eq_monomial]
  have hFeval : ∀ r : K, F.eval r = φ ((X + C r) ^ w) := by
    intro r
    rw [hexp r, map_sum, hF, eval_finset_sum]
    refine sum_congr rfl fun n _ => ?_
    simp only [eval_mul, eval_C, eval_pow, eval_X]
    rw [← smul_eq_C_mul, map_smul, smul_eq_mul]
    ring
  have hF0 : F = 0 := by
    apply eq_zero_of_infinite_isRoot
    have : {x : K | F.IsRoot x} = Set.univ := by
      ext r
      simp only [Set.mem_setOf_eq, Set.mem_univ, iff_true, IsRoot.def]
      rw [hFeval, show X + C r = X - C (-r) by simp [sub_eq_add_neg]]
      exact h (-r)
    rw [this]; exact Set.infinite_univ
  have hcoeff : ∀ n, n < w + 1 → φ (X ^ n) = 0 := by
    intro n hn
    have hc := congrArg (fun G : K[X] => G.coeff (w - n)) hF0
    simp only [hF, finset_sum_coeff, coeff_C_mul_X_pow, coeff_zero] at hc
    rw [sum_eq_single n] at hc
    · simp only [if_true] at hc
      exact (mul_eq_zero.mp hc).resolve_left (choose_ne_zero' hn)
    · intro m hm hmn
      have hm' : m ≤ w := Nat.lt_succ_iff.mp (mem_range.mp hm)
      have hn' : n ≤ w := Nat.lt_succ_iff.mp hn
      rw [if_neg]; intro he; exact hmn (by omega)
    · intro hn''; exact absurd (mem_range.mpr hn) hn''
  rw [as_sum_range' Q (w + 1) (Nat.lt_succ_of_le hQ), map_sum]
  refine sum_eq_zero fun n hn => ?_
  rw [← C_mul_X_pow_eq_monomial, ← smul_eq_C_mul, map_smul, hcoeff n (mem_range.mp hn),
    smul_zero]

/-! ### Invariance under `T`, `T⁻¹`, `S`, `U` -/

/-- **`T`-invariance:** `⟨P(X + 1), Q(X + 1)⟩ = ⟨P, Q⟩` on `V_w`. -/
theorem pairing_slashT {w : ℕ} {P Q : K[X]} (hP : P.natDegree ≤ w) (hQ : Q.natDegree ≤ w) :
    pairing w (slashT P) (slashT Q) = pairing w P Q := by
  let φ : K[X] →ₗ[K] K :=
    (pairingRight w (slashT P)).comp
      slashTL - pairingRight w P
  have hφ : ∀ b : K, φ ((X - C b) ^ w) = 0 := by
    intro b
    have hT : slashT ((X - C b) ^ w) = (X - C (b - 1)) ^ w := by
      simp only [slashT, pow_comp, sub_comp, X_comp, C_comp, C_sub, C_1]; ring
    simp only [φ, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.coe_mk, AddHom.coe_mk,
      pairingRight, slashTL]
    rw [hT, pairing_X_sub_C_pow (natDegree_slashT_le hP), pairing_X_sub_C_pow hP]
    simp [slashT, eval_comp]
  have := eq_zero_of_pow_X_sub_C φ hφ hQ
  simpa [φ, pairingRight, slashTL, sub_eq_zero] using this

/-- **`T⁻¹`-invariance.** -/
theorem pairing_slashTinv {w : ℕ} {P Q : K[X]} (hP : P.natDegree ≤ w) (hQ : Q.natDegree ≤ w) :
    pairing w (slashTinv P) (slashTinv Q) = pairing w P Q := by
  rw [← pairing_slashT (natDegree_slashTinv_le hP) (natDegree_slashTinv_le hQ)]
  simp

lemma coeff_slashS (w : ℕ) (P : K[X]) (i : ℕ) :
    (slashS w P).coeff i = if i ≤ w then (-1) ^ (w - i) * P.coeff (w - i) else 0 := by
  simp only [slashS, finset_sum_coeff, coeff_C_mul_X_pow]
  split_ifs with hi
  · rw [sum_eq_single (w - i)]
    · rw [if_pos (by omega)]
    · intro m hm hmi
      have hm' : m ≤ w := Nat.lt_succ_iff.mp (mem_range.mp hm)
      rw [if_neg]; omega
    · intro h; exact absurd (mem_range.mpr (by omega)) h
  · refine sum_eq_zero fun m hm => ?_
    rw [if_neg]; omega

/-- **`P | S = X^w P(-1/X)`** on `V_w`, at every unit `x` (`x⁻¹` is `Ring.inverse x`). -/
theorem eval_slashS {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) {x : K} (hx : IsUnit x) :
    (slashS w P).eval x = x ^ w * P.eval (-Ring.inverse x) := by
  have hxu : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel x hx
  rw [eval_eq_sum_range' (Nat.lt_succ_of_le hP), mul_sum, slashS, eval_finset_sum]
  refine sum_congr rfl fun n hn => ?_
  have hn' : n ≤ w := Nat.lt_succ_iff.mp (mem_range.mp hn)
  simp only [eval_mul, eval_C, eval_pow, eval_X]
  conv_rhs => rw [← Nat.sub_add_cancel hn', pow_add, neg_pow]
  rw [show x ^ (w - n) * x ^ n * (P.coeff n * ((-1) ^ n * Ring.inverse x ^ n)) =
      (-1) ^ n * P.coeff n * x ^ (w - n) * (x * Ring.inverse x) ^ n by ring, hxu, one_pow,
    mul_one]

/-- **`S`-invariance:** `⟨P | S, Q | S⟩ = ⟨P, Q⟩`, with no degree hypothesis. -/
theorem pairing_slashS (w : ℕ) (P Q : K[X]) :
    pairing w (slashS w P) (slashS w Q) = pairing w P Q := by
  unfold pairing
  rw [← sum_range_reflect]
  refine sum_congr rfl fun n hn => ?_
  have hn' : n ≤ w := Nat.lt_succ_iff.mp (mem_range.mp hn)
  simp only [coeff_slashS, add_tsub_cancel_right]
  rw [if_pos (Nat.sub_le w n), if_pos (by omega), Nat.sub_sub_self hn', Nat.choose_symm hn']
  have h2 : ((-1 : K) ^ (w - n)) * (-1) ^ (w - n) = 1 := by
    rw [← pow_add, ← two_mul, pow_mul]; simp
  calc (-1) ^ (w - n) * Ring.inverse (↑(w.choose n) : K) * ((-1) ^ n * P.coeff n) *
        ((-1) ^ (w - n) * Q.coeff (w - n))
      = ((-1) ^ (w - n) * (-1) ^ (w - n)) * ((-1) ^ n * Ring.inverse (↑(w.choose n) : K) *
          P.coeff n * Q.coeff (w - n)) := by ring
    _ = _ := by rw [h2, one_mul]

/-- **`S² = -1` acts by `(-1)^w`** on `V_w`. -/
theorem slashS_slashS {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) :
    slashS w (slashS w P) = ((-1 : K) ^ w) • P := by
  ext i
  rw [coeff_slashS, coeff_smul, smul_eq_mul]
  split_ifs with hi
  · rw [coeff_slashS, if_pos (Nat.sub_le w i), Nat.sub_sub_self hi, ← mul_assoc, ← pow_add,
      Nat.sub_add_cancel hi]
  · rw [coeff_eq_zero_of_natDegree_lt (by omega), mul_zero]

/-- **`U`-invariance**, for `U = TS`. -/
theorem pairing_slashU {w : ℕ} {P Q : K[X]} (hP : P.natDegree ≤ w) (hQ : Q.natDegree ≤ w) :
    pairing w (slashU w P) (slashU w Q) = pairing w P Q := by
  rw [slashU, slashU, pairing_slashS, pairing_slashT hP hQ]

/-- **Symmetry:** `⟨Q, P⟩ = (-1)^w ⟨P, Q⟩`. -/
theorem pairing_symm (w : ℕ) (P Q : K[X]) : pairing w Q P = (-1) ^ w * pairing w P Q := by
  unfold pairing
  rw [← sum_range_reflect, mul_sum]
  refine sum_congr rfl fun n hn => ?_
  have hn' : n ≤ w := Nat.lt_succ_iff.mp (mem_range.mp hn)
  simp only [add_tsub_cancel_right]
  rw [Nat.sub_sub_self hn', Nat.choose_symm hn']
  rw [show ((-1 : K) ^ (w - n)) = (-1) ^ w * (-1) ^ n by
    rw [← pow_add, neg_one_pow_eq_pow_mod_two, neg_one_pow_eq_pow_mod_two (n := w + n)]
    congr 1; omega]
  ring

lemma pairing_smul_left (w : ℕ) (c : K) (P Q : K[X]) :
    pairing w (c • P) Q = c * pairing w P Q := by
  simp only [pairing, coeff_smul, smul_eq_mul, mul_sum]
  refine sum_congr rfl fun n _ => by ring

/-- `S` is self-adjoint up to `(-1)^w`: `⟨P | S, Q⟩ = (-1)^w ⟨P, Q | S⟩`. -/
theorem pairing_slashS_left {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) (Q : K[X]) :
    pairing w (slashS w P) Q = (-1) ^ w * pairing w P (slashS w Q) := by
  rw [← pairing_slashS w (slashS w P) Q, slashS_slashS hP, pairing_smul_left]

/-- `T` is adjoint to `T⁻¹`: `⟨P | T, Q⟩ = ⟨P, Q | T⁻¹⟩`. -/
theorem pairing_slashT_left {w : ℕ} {P Q : K[X]} (hP : P.natDegree ≤ w)
    (hQ : Q.natDegree ≤ w) : pairing w (slashT P) Q = pairing w P (slashTinv Q) := by
  conv_lhs => rw [← slashT_slashTinv Q]
  exact pairing_slashT hP (natDegree_slashTinv_le hQ)

/-- `T⁻¹` is adjoint to `T`: `⟨P | T⁻¹, Q⟩ = ⟨P, Q | T⟩`. -/
theorem pairing_slashTinv_left {w : ℕ} {P Q : K[X]} (hP : P.natDegree ≤ w)
    (hQ : Q.natDegree ≤ w) : pairing w (slashTinv P) Q = pairing w P (slashT Q) := by
  conv_lhs => rw [← slashTinv_slashT Q]
  exact pairing_slashTinv hP (natDegree_slashT_le hQ)

/-- **The Haberland form is `(-1)^{w+1}`-symmetric:** `H(Q, P) = -(-1)^w H(P, Q)`. For even
`w = k - 2` it is antisymmetric, which is why the constant in Haberland's formula
`c_k (f, g) = H(r_f, \bar r_g)` must be purely imaginary when the Petersson product is
Hermitian. -/
theorem haberlandForm_swap {w : ℕ} {P Q : K[X]} (hP : P.natDegree ≤ w)
    (hQ : Q.natDegree ≤ w) : haberlandForm w Q P = -((-1) ^ w * haberlandForm w P Q) := by
  unfold haberlandForm
  rw [pairing_sub_left, pairing_slashT_left hQ hP, pairing_slashTinv_left hQ hP,
    ← pairing_sub_right, pairing_symm, pairing_sub_left, pairing_sub_left]
  ring

/-! ### Compatibility with a ring automorphism (complex conjugation) -/

/-- A ring endomorphism fixes the inverse of a nonzero natural number. -/
lemma map_inverse_natCast (σ : K →+* K) {m : ℕ} (hm : m ≠ 0) :
    σ (Ring.inverse (m : K)) = Ring.inverse (m : K) := by
  have hu := isUnit_natCast (K := K) hm
  have h1 : (m : K) * Ring.inverse (m : K) = 1 := Ring.mul_inverse_cancel _ hu
  have h2 : (m : K) * σ (Ring.inverse (m : K)) = 1 := by
    have := congrArg σ h1
    rwa [map_mul, map_natCast, map_one] at this
  calc σ (Ring.inverse (m : K)) = Ring.inverse (m : K) * ((m : K) * σ (Ring.inverse (m : K))) := by
        rw [← mul_assoc, mul_comm (Ring.inverse (m : K)), h1, one_mul]
    _ = Ring.inverse (m : K) := by rw [h2, mul_one]

lemma pairing_map (σ : K →+* K) (w : ℕ) (P Q : K[X]) :
    pairing w (P.map σ) (Q.map σ) = σ (pairing w P Q) := by
  simp only [pairing, coeff_map, map_sum, map_mul, map_pow, map_neg, map_one]
  refine sum_congr rfl fun n hn => ?_
  rw [map_inverse_natCast σ (Nat.choose_pos (Nat.lt_succ_iff.mp (mem_range.mp hn))).ne']

lemma slashT_map (σ : K →+* K) (P : K[X]) : slashT (P.map σ) = (slashT P).map σ := by
  simp [slashT, Polynomial.map_comp]

lemma slashTinv_map (σ : K →+* K) (P : K[X]) : slashTinv (P.map σ) = (slashTinv P).map σ := by
  simp [slashTinv, Polynomial.map_comp]

/-- `σ(H(P, Q)) = H(σP, σQ)` for a ring endomorphism `σ`, e.g. complex conjugation. -/
theorem haberlandForm_map (σ : K →+* K) (w : ℕ) (P Q : K[X]) :
    haberlandForm w (P.map σ) (Q.map σ) = σ (haberlandForm w P Q) := by
  rw [haberlandForm, haberlandForm, slashT_map, slashTinv_map, ← Polynomial.map_sub,
    pairing_map]

end PeriodPolynomial
