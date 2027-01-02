import HeckeTemperleyLieb.JonesKnotModEight
import HeckeTemperleyLieb.JonesThreeBraidKnot
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The Jones polynomial at a root of unity of prime power order

Let `c` be a closed braid with `p` components and `V` its Jones polynomial, at `√t = s` in an integral domain of
characteristic zero, where `t = s²` is a primitive root of unity of order `ℓ ^ (k + 1)`, `ℓ` prime.

* `jones_ne_zero_of_odd_prime_pow`: if `ℓ` is odd, `V c ≠ 0`, for every link.
* `jones_knot_ne_zero_of_prime_pow`: if `c` is a knot, `V c ≠ 0` for `ℓ = 2` as well.
* `jones_hopf`, `jones_figureEight`: the two hypotheses cannot be dropped. The Hopf link has `V = −s (1 + t²)`, zero at
  order `4`, and the figure-eight knot has `t² V = t⁴ − t³ + t² − t + 1`, zero at order `10`.

The proof compares two values of one polynomial with integer coefficients. If it vanishes at a primitive root of unity of
order `ℓ ^ j`, the cyclotomic polynomial `Φ` of that order divides it over the integers, so `Φ(1) = ℓ` divides its value at `1`.
That value is `(−2) ^ (p − 1)`.

Cited result: s0273-0979-1985-15304-2#theorem:15 (closed-braid form)
-- Ref: [mroczkowski2021] Theorem 4 (the statement for knots)
-/

namespace QOU.LinkCarrier

open LaurentPolynomial QOU.SchurWeyl.MarkovTraceAtOne

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

/-- The Jones polynomial over the integers at `√t = 1` is `(−2) ^ (p − 1)`. -/
theorem jones_int_at_one {V : BraidClosure → ℤ[T;T⁻¹]} (hV : IsJones sqrtT V) (c : BraidClosure) :
    eval₂ (Int.castRingHom ℤ) 1 (V c) = (-2) ^ (components c - 1) := by
  obtain ⟨W, hW, -⟩ := existsUnique_isJones (1 : ℤˣ)
  have h := hW.first_order (ε := 0) (by simp) (by simp) c
  rw [← hV.eq_eval hW c]
  have h2 : 2 * W c = 2 * (-2) ^ (components c - 1) := by rw [h]; ring
  exact mul_left_cancel₀ two_ne_zero h2

theorem eval_toLaurent {S : Type*} [CommRing S] (x : Sˣ) (g : Polynomial ℤ) :
    eval₂ (Int.castRingHom S) x (Polynomial.toLaurent g) = Polynomial.eval₂ (Int.castRingHom S) (x : S) g := by
  induction g using Polynomial.induction_on' with
  | add a b ha hb => simp only [map_add, Polynomial.eval₂_add, ha, hb]
  | monomial n a =>
    rw [← Polynomial.C_mul_X_pow_eq_monomial]
    simp only [map_mul, map_pow, Polynomial.toLaurent_C, Polynomial.toLaurent_X, eval₂_C, eval₂_T, zpow_one,
      Polynomial.eval₂_mul, Polynomial.eval₂_pow, Polynomial.eval₂_C, Polynomial.eval₂_X]

/-- A Laurent polynomial over the integers that vanishes at a primitive root of unity of order `ℓ ^ (k + 1)` has a
value at `1` that is divisible by `ℓ`. -/
theorem prime_dvd_eval_one {ℓ : ℕ} (hℓ : ℓ.Prime) (k : ℕ) {s : Kˣ} (hs : IsPrimitiveRoot (s : K) (ℓ ^ (k + 1)))
    {f : ℤ[T;T⁻¹]} (h : eval₂ (Int.castRingHom K) s f = 0) : (ℓ : ℤ) ∣ eval₂ (Int.castRingHom ℤ) 1 f := by
  haveI : Fact ℓ.Prime := ⟨hℓ⟩
  obtain ⟨N, p, hp⟩ := exists_T_pow f
  have h0 : Polynomial.eval₂ (Int.castRingHom K) (s : K) p = 0 := by rw [← eval_toLaurent, hp, map_mul, h, zero_mul]
  let F := FractionRing K
  have hF : IsPrimitiveRoot (algebraMap K F s) (ℓ ^ (k + 1)) := hs.map_of_injective (IsFractionRing.injective K F)
  haveI : CharZero F := charZero_of_injective_algebraMap (IsFractionRing.injective K F)
  have hd : Polynomial.cyclotomic (ℓ ^ (k + 1)) ℤ ∣ p := by
    rw [Polynomial.cyclotomic_eq_minpoly hF (pow_pos hℓ.pos _)]
    have h1 := congrArg (algebraMap K F) h0
    rw [map_zero, Polynomial.hom_eval₂, RingHom.ext_int ((algebraMap K F).comp (Int.castRingHom K)) (Int.castRingHom F)] at h1
    exact @minpoly.isIntegrallyClosed_dvd ℤ F _ _ _ (Ring.toIntAlgebra F) _ _ _ _ (hF.isIntegral (pow_pos hℓ.pos _)) p h1
  have h1 := map_dvd (Polynomial.evalRingHom (1 : ℤ)) hd
  simp only [Polynomial.coe_evalRingHom] at h1
  rw [Polynomial.eval_one_cyclotomic_prime_pow] at h1
  have h2 := eval_toLaurent (1 : ℤˣ) p
  rw [hp, map_mul, eval₂_T, one_zpow, Units.val_one, mul_one] at h2
  rw [h2]
  exact h1

theorem prime_dvd_of_jones_eq_zero {ℓ : ℕ} (hℓ : ℓ.Prime) (k : ℕ) {s : Kˣ}
    (hs : IsPrimitiveRoot (s : K) (ℓ ^ (k + 1))) {V : BraidClosure → K} (hV : IsJones s V) {c : BraidClosure}
    (h : V c = 0) : (ℓ : ℤ) ∣ (-2) ^ (components c - 1) := by
  obtain ⟨U, hU⟩ := exists_isJones_laurent
  rw [← jones_int_at_one hU c]
  exact prime_dvd_eval_one hℓ k hs (by rw [← hU.eq_eval hV c, h])

theorem sq_one_cases {S : Type*} [CommRing S] [IsDomain S] {x : S} (h : x ^ 2 = 1) : x = 1 ∨ x = -1 :=
  sq_eq_sq_iff_eq_or_eq_neg.1 (h.trans (one_pow 2).symm)

/-- **The Jones polynomial of a link is not zero at an odd prime power level**: `t = s²` is a primitive root of unity of
order `ℓ ^ (k + 1)`, `ℓ` an odd prime. -/
theorem jones_ne_zero_of_odd_prime_pow {ℓ : ℕ} (hℓ : ℓ.Prime) (h2 : ℓ ≠ 2) (k : ℕ) {s : Kˣ}
    (hs : IsPrimitiveRoot ((s : K) ^ 2) (ℓ ^ (k + 1))) {V : BraidClosure → K} (hV : IsJones s V) (c : BraidClosure) :
    V c ≠ 0 := by
  have hodd : Odd (ℓ ^ (k + 1)) := (hℓ.odd_of_ne_two h2).pow
  have key : ∀ {s : Kˣ}, IsPrimitiveRoot ((s : K) ^ 2) (ℓ ^ (k + 1)) → (s : K) ^ ℓ ^ (k + 1) = 1 →
      ∀ {V : BraidClosure → K}, IsJones s V → V c ≠ 0 := fun {s} hs h1 {V} hV h => by
    have hp : IsPrimitiveRoot (s : K) (ℓ ^ (k + 1)) :=
      ⟨h1, fun l hl => hs.dvd_of_pow_eq_one l (by rw [← pow_mul, mul_comm, pow_mul, hl, one_pow])⟩
    have hd := prime_dvd_of_jones_eq_zero hℓ k hp hV h
    have h3 : (ℓ : ℤ) ∣ 2 := by
      have := (Nat.prime_iff_prime_int.1 hℓ).dvd_of_dvd_pow hd
      rwa [dvd_neg] at this
    exact h2 ((Nat.prime_dvd_prime_iff_eq hℓ Nat.prime_two).1 (by exact_mod_cast h3))
  have hsq : ((s : K) ^ ℓ ^ (k + 1)) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul, hs.pow_eq_one]
  rcases sq_one_cases hsq with h1 | h1
  · exact key hs h1 hV
  · intro h
    refine key (s := -s) (by simpa using hs) (by rw [Units.val_neg, hodd.neg_pow, h1, neg_neg]) hV.neg ?_
    simp only [h, mul_zero]

/-- **The Jones polynomial of a knot is not zero at a prime power level**, the prime `2` included. -/
theorem jones_knot_ne_zero_of_prime_pow {ℓ : ℕ} (hℓ : ℓ.Prime) (k : ℕ) {s : Kˣ}
    (hs : IsPrimitiveRoot ((s : K) ^ 2) (ℓ ^ (k + 1))) {V : BraidClosure → K} (hV : IsJones s V) {c : BraidClosure}
    (hc : components c = 1) : V c ≠ 0 := by
  by_cases h2 : ℓ = 2
  · subst h2
    intro h
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    have ho : orderOf (s : K) = 2 ^ (k + 1 + 1) := orderOf_eq_prime_pow
      (fun h0 => by
        rw [pow_succ', pow_mul] at h0
        exact absurd (hs.dvd_of_pow_eq_one _ h0) fun hd =>
          absurd (Nat.le_of_dvd (by positivity) hd) (not_le.2 (Nat.pow_lt_pow_right (by norm_num) k.lt_succ_self)))
      (by rw [pow_succ', pow_mul, hs.pow_eq_one])
    have hd := prime_dvd_of_jones_eq_zero hℓ (k + 1) (ho ▸ IsPrimitiveRoot.orderOf (s : K)) hV h
    rw [hc] at hd
    norm_num at hd
  · exact jones_ne_zero_of_odd_prime_pow hℓ h2 k hs hV c

/-! ## The hypotheses cannot be dropped -/

section Sharp

variable {R : Type*} [CommRing R] {s : Rˣ} {V : BraidClosure → R}

/-- The Hopf link, the closure of `σ₀²`, has `V = −√t (1 + t²)`. -/
theorem jones_hopf (hV : IsJones s V) : V (close ⟨1, σ 0 * σ 0⟩) = -(s : R) * (1 + ((s : R) ^ 2) ^ 2) := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have e1 : close ⟨1, σ 0⟩ = QOU.LinkCarrier.unknot := by
    have h : close ⟨0 + 1, QOU.LinkCarrier.stab 0 1 * σlast 0⟩ = close ⟨0, 1⟩ := Quot.sound (MarkovStep.stabPos 0 1)
    rw [_root_.map_one, one_mul] at h
    exact h
  have e2 : V (close ⟨1, 1⟩) = -((s : R) + ↑s⁻¹) := by
    have h := hV.stab 0 1
    rw [_root_.map_one] at h
    rw [h, show close ⟨0, 1⟩ = QOU.LinkCarrier.unknot from rfl, hV.unknot, mul_one]
  have h := hV.skein 1 (σ 0) 1 0
  rw [mul_one, mul_one, mul_one, mul_inv_cancel, e1, e2, hV.unknot] at h
  simp only [Units.val_pow_eq_pow_val] at h
  linear_combination (s : R) ^ 2 * h + (-(V (close ⟨1, σ 0 * σ 0⟩)) * ((s : R) * ↑s⁻¹ + 1) - (s : R) ^ 3 - (s : R)) * hi

/-- The figure-eight knot, as the closure of `σ₀ σ₁⁻¹ σ₀ σ₁⁻¹`. -/
def figureEightBraid : Braid 2 := σ 0 * (σ 1)⁻¹ * (σ 0 * (σ 1)⁻¹)

theorem components_figureEight : components (close ⟨2, figureEightBraid⟩) = 1 := by
  have h : permHom 2 figureEightBraid = Equiv.swap 0 1 * Equiv.swap 1 2 * (Equiv.swap 0 1 * Equiv.swap 1 2) := by
    simp only [figureEightBraid, _root_.map_mul, _root_.map_inv, permHom_σ]
    decide +kernel
  change Nat.card (Quotient (Equiv.Perm.SameCycle.setoid (permHom 2 figureEightBraid))) = 1
  rw [h, Nat.card_eq_one_iff_unique]
  refine ⟨⟨fun x y => ?_⟩, ⟨⟦0⟧⟩⟩
  induction x using Quotient.inductionOn with | _ x
  induction y using Quotient.inductionOn with | _ y
  refine Quotient.sound ?_
  change Equiv.Perm.SameCycle _ x y
  revert x y; decide +kernel

/-- The figure-eight knot has `t² V = t⁴ − t³ + t² − t + 1`, the tenth cyclotomic polynomial. -/
theorem jones_figureEight (hV : IsJones s V) : ((s : R) ^ 2) ^ 2 * V (close ⟨2, figureEightBraid⟩)
    = ((s : R) ^ 2) ^ 4 - ((s : R) ^ 2) ^ 3 + ((s : R) ^ 2) ^ 2 - (s : R) ^ 2 + 1 := by
  have hi : (s : R) * ↑s⁻¹ = 1 := Units.mul_inv s
  have hw : Multiplicative.toAdd (writhe 2 figureEightBraid) = 0 := by
    simp only [figureEightBraid, _root_.map_mul, _root_.map_inv, writhe_σ]; rfl
  have h := jones_eq_burau_trace hV figureEightBraid
  rw [hw] at h
  have ht : LinearMap.trace R _ (burau (-s⁻¹ ^ 2) figureEightBraid : Op R (Fin 2))
      = (1 - (↑s⁻¹ : R) ^ 2) ^ 2 - 2 * (s : R) ^ 2 + (s : R) ^ 4 := by
    have ex : ((-s⁻¹ ^ 2 : Rˣ) : R) = -(↑s⁻¹ : R) ^ 2 := by simp
    have exi : (((-s⁻¹ ^ 2 : Rˣ)⁻¹ : Rˣ) : R) = -(s : R) ^ 2 := by simp [inv_neg]
    simp only [figureEightBraid, _root_.map_mul, _root_.map_inv, burau_σ0, burau_σ1, Units.val_mul]
    change LinearMap.trace R _ (op2 ((-s⁻¹ ^ 2 : Rˣ) : R) 1 0 1 * op2 1 0 1 (((-s⁻¹ ^ 2 : Rˣ)⁻¹ : Rˣ) : R) *
      (op2 ((-s⁻¹ ^ 2 : Rˣ) : R) 1 0 1 * op2 1 0 1 (((-s⁻¹ ^ 2 : Rˣ)⁻¹ : Rˣ) : R))) = _
    rw [op2_mul, op2_mul, trace_op2, ex, exi]
    ring
  rw [ht] at h
  simp only [zpow_zero, Units.val_one, one_mul, mul_one] at h
  have h4 : (s : R) ^ 4 * (↑s⁻¹ : R) ^ 4 = 1 := by rw [← mul_pow, hi, one_pow]
  have h2 : (s : R) ^ 2 * (↑s⁻¹ : R) ^ 2 = 1 := by rw [← mul_pow, hi, one_pow]
  rw [h]
  linear_combination h4 - (s : R) ^ 2 * h2

/-- The Jones polynomial of the Hopf link is zero at level `4`, for every `s` with `t = s²` of order `4`. -/
theorem jones_hopf_eq_zero [IsDomain R] (hs : IsPrimitiveRoot ((s : R) ^ 2) 4) (hV : IsJones s V) :
    V (close ⟨1, σ 0 * σ 0⟩) = 0 := by
  have h2 : (((s : R) ^ 2) ^ 2) ^ 2 = 1 := by rw [← pow_mul]; exact hs.pow_eq_one
  have h3 : ((s : R) ^ 2) ^ 2 = -1 := (sq_one_cases h2).resolve_left (hs.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num))
  rw [jones_hopf hV, h3]; ring

/-- The Jones polynomial of the figure-eight knot is zero at level `10`. -/
theorem jones_figureEight_eq_zero [IsDomain R] (hs : IsPrimitiveRoot ((s : R) ^ 2) 10) (hV : IsJones s V) :
    V (close ⟨2, figureEightBraid⟩) = 0 := by
  set t : R := (s : R) ^ 2 with ht
  have h5 : t ^ 5 = -1 := by
    have h : (t ^ 5) ^ 2 = 1 := by rw [← pow_mul]; exact hs.pow_eq_one
    exact (sq_one_cases h).resolve_left (hs.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num))
  have h1 : t + 1 ≠ 0 := fun h => by
    refine hs.pow_ne_one_of_pos_of_lt (l := 2) (by norm_num) (by norm_num) ?_
    rw [eq_neg_of_add_eq_zero_left h]; ring
  have h0 : t ^ 4 - t ^ 3 + t ^ 2 - t + 1 = 0 := by
    refine (mul_eq_zero.1 (?_ : (t + 1) * (t ^ 4 - t ^ 3 + t ^ 2 - t + 1) = 0)).resolve_left h1
    linear_combination h5
  have h := jones_figureEight hV
  rw [← ht, h0] at h
  exact (mul_eq_zero.1 h).resolve_left (pow_ne_zero _ (hs.ne_zero (by norm_num)))

end Sharp

/-- **The Jones polynomial at prime power levels.** In an integral domain of characteristic zero, at `√t = s`: it is not
zero for a link where `t` has odd prime power order, and not zero for a knot where `t` has prime power order. The Hopf
link has `V = −√t (1 + t²)`, zero at order `4`, and the figure-eight knot has `t² V = t⁴ − t³ + t² − t + 1`, zero at order
`10`. -/
theorem jones_prime_power_level {s : Kˣ} {V : BraidClosure → K} (hV : IsJones s V) :
    (∀ ℓ : ℕ, ℓ.Prime → ℓ ≠ 2 → ∀ k : ℕ, IsPrimitiveRoot ((s : K) ^ 2) (ℓ ^ (k + 1)) → ∀ c, V c ≠ 0) ∧
    (∀ ℓ : ℕ, ℓ.Prime → ∀ k : ℕ, IsPrimitiveRoot ((s : K) ^ 2) (ℓ ^ (k + 1)) → ∀ c, components c = 1 → V c ≠ 0) ∧
    (V (close ⟨1, σ 0 * σ 0⟩) = -(s : K) * (1 + ((s : K) ^ 2) ^ 2) ∧
      (IsPrimitiveRoot ((s : K) ^ 2) 4 → V (close ⟨1, σ 0 * σ 0⟩) = 0)) ∧
    (components (close ⟨2, figureEightBraid⟩) = 1 ∧
      ((s : K) ^ 2) ^ 2 * V (close ⟨2, figureEightBraid⟩)
        = ((s : K) ^ 2) ^ 4 - ((s : K) ^ 2) ^ 3 + ((s : K) ^ 2) ^ 2 - (s : K) ^ 2 + 1 ∧
      (IsPrimitiveRoot ((s : K) ^ 2) 10 → V (close ⟨2, figureEightBraid⟩) = 0)) :=
  ⟨fun _ hℓ h2 k hs c => jones_ne_zero_of_odd_prime_pow hℓ h2 k hs hV c,
    fun _ hℓ k hs _ hc => jones_knot_ne_zero_of_prime_pow hℓ k hs hV hc,
    ⟨jones_hopf hV, fun hs => jones_hopf_eq_zero hs hV⟩,
    components_figureEight, jones_figureEight hV, fun hs => jones_figureEight_eq_zero hs hV⟩

end QOU.LinkCarrier
