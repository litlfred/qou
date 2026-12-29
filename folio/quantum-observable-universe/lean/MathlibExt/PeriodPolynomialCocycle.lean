import MathlibExt.PeriodPolynomialPairing

/-!
# Relations between period polynomials, and the pairing of two cocycles

`V_w` is the space of polynomials of degree at most `w`, with `w` even, and `P ↦ P | γ` the weight
`-w` action of `SL₂(ℤ)`. The element `U' = T⁻¹S` has order three on `V_w` (`slash_cube`). So if
`r, a ∈ V_w` satisfy `a | T⁻¹S = a - r`, then `r` satisfies the period relation
`r | T⁻¹S = r | T - r` once `r | S = -r` (`three_term`).

For two such cocycles the pairing with a difference of base points is Haberland's form
(`six_mul_pairing_sub`):

  `6 ⟨r, b - a⟩ = ⟨r | (T - T⁻¹), s⟩`,

where `b | S = b - s` and `a | T⁻¹S = a - s`. This is the algebraic half of Haberland's formula:
`a` and `b` are the values of an Eichler integral at the two elliptic points of `SL₂(ℤ)`.

Refs: W. Kohnen, D. Zagier, *Modular forms with rational periods* (1984), §1.4.
-/

namespace PeriodPolynomial

open Polynomial Finset

set_option linter.unusedSectionVars false

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K] [Algebra ℚ K]

lemma natDegree_slashS_le' (w : ℕ) (P : K[X]) : (slashS w P).natDegree ≤ w :=
  natDegree_sum_le_of_forall_le _ _ fun _ _ =>
    (natDegree_C_mul_X_pow_le _ _).trans (Nat.sub_le _ _)

lemma slashS_sub (w : ℕ) (P Q : K[X]) : slashS w (P - Q) = slashS w P - slashS w Q := by
  simp only [slashS, coeff_sub, mul_sub, map_sub, sub_mul, sum_sub_distrib]

lemma slashS_neg (w : ℕ) (P : K[X]) : slashS w (-P) = -slashS w P := by
  simp only [slashS, coeff_neg, mul_neg, map_neg, neg_mul, sum_neg_distrib]

/-- The coefficients of `Σ_{m ≤ w} c_m X^{w-m}`. -/
lemma coeff_sum_rev {w : ℕ} (c : ℕ → K) {n : ℕ} (hn : n ≤ w) :
    (∑ m ∈ range (w + 1), C (c m) * X ^ (w - m) : K[X]).coeff (w - n) = c n := by
  simp only [finset_sum_coeff, coeff_C_mul_X_pow]
  rw [sum_eq_single n]
  · simp
  · intro m hm hmn
    have := mem_range.mp hm
    rw [if_neg]; omega
  · intro h; exact absurd (mem_range.mpr (by omega)) h

lemma eval_slashS_slashTinv {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) {x u : K} (h : x * u = 1) :
    (slashS w (slashTinv P)).eval x = x ^ w * P.eval (-u - 1) := by
  rw [eval_slashS (natDegree_slashTinv_le hP) (IsUnit.of_mul_eq_one (a := x) u h),
    show Ring.inverse x = u from Ring.inverse_unit ⟨x, u, h, (mul_comm u x).trans h⟩]
  simp [slashTinv, eval_comp]

/-- **`T⁻¹S` has order three on polynomials of even degree bound.** -/
theorem slash_cube {w : ℕ} {P : K[X]} (hP : P.natDegree ≤ w) :
    slashS w (slashTinv (slashS w (slashTinv (slashS w (slashTinv P))))) = P := by
  refine eq_of_infinite_eval_eq _ _ (Set.infinite_of_injective_forall_mem
    (f := fun n : ℕ => ((n + 1 : ℕ) : K)) (fun a b hab => by
      have := Nat.cast_injective hab; omega) fun n => ?_)
  obtain ⟨u, hu⟩ := (isUnit_natCast (K := K) (Nat.succ_ne_zero n)).exists_right_inv
  obtain ⟨v, hv⟩ := (isUnit_natCast (K := K) (Nat.succ_ne_zero (n + 1))).exists_right_inv
  have hx : ((n + 1 + 1 : ℕ) : K) = ((n + 1 : ℕ) : K) + 1 := by push_cast; ring
  rw [Nat.succ_eq_add_one] at hu hv
  rw [hx] at hv
  set x : K := ((n + 1 : ℕ) : K)
  have h1 : (-u - 1) * (-(x * v)) = 1 := by linear_combination hv + v * hu
  have h2 : (-(-(x * v)) - 1) * (-(1 + x)) = 1 := by linear_combination -x * hv
  simp only [Set.mem_setOf_eq]
  rw [eval_slashS_slashTinv (natDegree_slashS_le' _ _) hu,
    eval_slashS_slashTinv (natDegree_slashS_le' _ _) h1, eval_slashS_slashTinv hP h2]
  have h3 : x * (-u - 1) * (-(-(x * v)) - 1) = 1 := by
    linear_combination -x * hv - (x * v - 1) * hu
  rw [← mul_assoc, ← mul_assoc, ← mul_pow, ← mul_pow, h3, one_pow, one_mul]
  congr 1; ring

/-- **The period relation**: for a cocycle with `r | S = -r` and a base point `a` with
`a | T⁻¹S = a - r`, one has `r | T⁻¹S = r | T - r`. -/
theorem three_term {w : ℕ} (hw : Even w) {r a : K[X]} (hr : r.natDegree ≤ w)
    (ha : a.natDegree ≤ w) (hS : slashS w r = -r) (h : slashS w (slashTinv a) = a - r) :
    slashS w (slashTinv r) = slashT r - r := by
  have h3 := slash_cube ha
  have hr3 := slash_cube hr
  simp only [h, slashTinv_sub, slashS_sub] at h3
  -- `r | U² = -(r | T)`
  have h2 : slashS w (slashTinv (slashS w (slashTinv r))) = -slashT r := by
    have h4 := congrArg (slashS w) hr3
    rw [slashS_slashS (natDegree_slashTinv_le (natDegree_slashS_le' _ _)), hw.neg_one_pow,
      one_smul, hS] at h4
    have h5 := congrArg slashT h4
    rw [slashT_slashTinv] at h5
    rw [h5]; simp [slashT]
  rw [h2] at h3
  linear_combination -h3

/-- **The pairing of two cocycles.** -/
theorem six_mul_pairing_sub {w : ℕ} {r s a b : K[X]} (hr : r.natDegree ≤ w)
    (hs : s.natDegree ≤ w) (ha : a.natDegree ≤ w)
    (hrS : slashS w r = -r) (hrU : slashS w (slashTinv r) = slashT r - r)
    (hsS : slashS w s = -s) (hb : slashS w b = b - s) (hau : slashS w (slashTinv a) = a - s) :
    6 * pairing w r (b - a) = haberlandForm w r s := by
  have hneg : ∀ P Q : K[X], pairing w (-P) Q = -pairing w P Q := fun P Q => by
    simpa using pairing_smul_left w (-1) P Q
  have hinv : ∀ {P Q : K[X]}, P.natDegree ≤ w → Q.natDegree ≤ w →
      pairing w (slashS w (slashTinv P)) (slashS w (slashTinv Q)) = pairing w P Q :=
    fun hP hQ => by rw [pairing_slashS, pairing_slashTinv hP hQ]
  -- the elliptic point of order two
  have e1 := pairing_slashS w r b
  rw [hrS, hb, hneg, pairing_sub_right] at e1
  -- the elliptic point of order three
  have e2 := hinv hr ha
  rw [hrU, hau, pairing_sub_left, pairing_sub_right, pairing_sub_right] at e2
  have h2 : slashS w (slashTinv (slashT r - r)) = -slashT r := by
    rw [slashTinv_sub, slashTinv_slashT, slashS_sub, hrS, hrU]; ring
  have hd : (slashT r - r).natDegree ≤ w := by
    simpa using natDegree_sub_le_of_le (natDegree_slashT_le hr) hr
  have e3 := hinv hd (show (a - s).natDegree ≤ w by simpa using natDegree_sub_le_of_le ha hs)
  rw [h2, slashTinv_sub, slashS_sub, hau, hneg, pairing_sub_right, pairing_sub_right,
    pairing_sub_left, pairing_sub_right, pairing_sub_right] at e3
  have e4 := hinv hd hs
  rw [h2, hneg, pairing_sub_left] at e4
  have e5 := pairing_slashS w (slashTinv r) s
  rw [hrU, hsS, pairing_sub_left] at e5
  have hn : ∀ P Q : K[X], pairing w P (-Q) = -pairing w P Q := fun P Q => by
    simpa [pairing] using pairing_sub_right w P 0 Q
  rw [hn, hn] at e5
  rw [haberlandForm, pairing_sub_left, pairing_sub_right]
  linear_combination -3 * e1 - e5 + 4 * e2 + 2 * e3 + 2 * e4

end PeriodPolynomial
