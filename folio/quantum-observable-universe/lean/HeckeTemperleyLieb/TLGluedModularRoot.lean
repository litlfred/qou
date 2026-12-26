/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedModular
import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate
import HeckeTemperleyLieb.TLSpinChainMarkovTrace
import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots

set_option autoImplicit false

/-!
# The modular Temperley–Lieb category at a primitive root of unity

* `isModularFamily_of_cyclotomic`: over every commutative ring in which `2 (k + 2)` is a unit, the
  Temperley–Lieb ribbon category is modular as soon as `-A²` is a root of the cyclotomic polynomial of
  order `2 (k + 2)`. The conditions of `isModularCategory` on quantum integers follow: `1 - ζ^{2j}`
  divides `k + 2`, because the powers of `ζ^{2j}` over a period add up to `0`.
* `isModularFamily_of_isPrimitiveRoot`: in a domain the condition is that `-A²` is a primitive
  `2 (k + 2)`-th root of unity. Zero divisors break this form: a unit of the right order need not be a
  root of the cyclotomic polynomial.
* `exists_isModularCategory`: such a category exists for every `k ≥ 1`. The ring is the cyclotomic
  field of order `8 (k + 2)`, and the trace is the quantum trace of the `U_q(sl₂)` spin chain.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, XII
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLGluedMonoidal

variable {R : Type*} [CommRing R] {k : ℕ}

/-- In a commutative ring, let `ζ` be a root of the cyclotomic polynomial of order `2 n`, `n ≥ 1`.
Then `ζ ^ n = -1`, and `1 - ζ ^ (2 j)` divides `n` for `0 < j < n`. The proof is in the universal case,
the domain `ℤ[x] / Φ`, where `ζ` is a primitive root. -/
theorem cyclotomic_root_facts {R : Type*} [CommRing R] {n : ℕ} (hn : 0 < n) {ζ : R}
    (hζ : (Polynomial.cyclotomic (2 * n) R).eval ζ = 0) :
    ζ ^ n = -1 ∧ ∀ j, 0 < j → j < n → (1 - (ζ ^ 2) ^ j) ∣ (n : R) := by
  have hn2 : 0 < 2 * n := by omega
  have hprime : Prime (Polynomial.cyclotomic (2 * n) ℤ) :=
    (Polynomial.cyclotomic.irreducible hn2).prime
  haveI : IsDomain (AdjoinRoot (Polynomial.cyclotomic (2 * n) ℤ)) := AdjoinRoot.isDomain_of_prime hprime
  set S := AdjoinRoot (Polynomial.cyclotomic (2 * n) ℤ)
  set z : S := AdjoinRoot.root _ with hz
  let φ : S →+* R := AdjoinRoot.lift (Int.castRingHom R) ζ (by
    rw [← Polynomial.eval_map, Polynomial.map_cyclotomic]; exact hζ)
  have hφ : φ z = ζ := AdjoinRoot.lift_root _
  haveI : NeZero ((2 * n : ℕ) : S) := by
    haveI : CharZero S := charZero_of_injective_algebraMap (R := ℤ)
      (AdjoinRoot.of.injective_of_degree_ne_zero (by
        rw [Polynomial.degree_cyclotomic]
        exact_mod_cast (Nat.totient_pos.2 hn2).ne'))
    exact ⟨Nat.cast_ne_zero.2 hn2.ne'⟩
  have hprim : IsPrimitiveRoot z (2 * n) := by
    rw [← Polynomial.isRoot_cyclotomic_iff, Polynomial.IsRoot.def,
      ← Polynomial.map_cyclotomic (2 * n) (algebraMap ℤ S), Polynomial.eval_map]
    exact AdjoinRoot.eval₂_root _
  have hη : IsPrimitiveRoot (z ^ 2) n := hprim.pow hn2 rfl
  refine ⟨?_, fun j h0 hj => ?_⟩
  · have h : z ^ n = -1 :=
      (hprim.pow hn2 (Nat.mul_comm 2 n)).eq_neg_one_of_two_right
    simpa [hφ] using congrArg φ h
  · have hv1 : (z ^ 2) ^ j - 1 ≠ 0 := sub_ne_zero.2 (hη.pow_ne_one_of_pos_of_lt h0.ne' hj)
    have hsum : ∑ i ∈ Finset.range n, ((z ^ 2) ^ j) ^ i = 0 := by
      refine (mul_eq_zero.1 (?_ : ((z ^ 2) ^ j - 1) * _ = 0)).resolve_left hv1
      rw [mul_geom_sum, pow_right_comm, hη.pow_eq_one, one_pow, sub_self]
    have hdvd : (1 - (z ^ 2) ^ j) ∣ (n : S) := by
      have : (n : S) = ∑ i ∈ Finset.range n, (1 ^ i - ((z ^ 2) ^ j) ^ i) := by
        rw [Finset.sum_sub_distrib, hsum]; simp
      rw [this]
      exact Finset.dvd_sum fun i _ => sub_dvd_pow_sub_pow 1 _ i
    simpa [hφ] using map_dvd φ hdvd

/-- The arithmetic conditions of `isModularCategory` at a root of the cyclotomic polynomial, over
every commutative ring in which `2 (k + 2)` is a unit. -/
theorem qint_of_cyclotomic {A : R} (hA : IsUnit A)
    (hζ : (Polynomial.cyclotomic (2 * (k + 2)) R).eval (-A ^ 2) = 0)
    (hℓ : IsUnit (2 * ((k : R) + 2))) :
    (∀ j ≤ k, IsUnit (qint (A ^ 2 + Ring.inverse A ^ 2) (j + 1))) ∧
      qint (A ^ 2 + Ring.inverse A ^ 2) (k + 2) = 0 ∧ (-A ^ 2) ^ (k + 2) = -1 := by
  obtain ⟨hz, hdvd⟩ := cyclotomic_root_facts (by omega) hζ
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  set u := A ^ 2 with hu
  set w := Ring.inverse A ^ 2 with hw
  have hη : (u ^ 2) ^ (k + 2) = 1 := by
    rw [← neg_sq, ← pow_mul, mul_comm, pow_mul, hz, neg_one_sq]
  have hunit : ∀ j ≤ k, IsUnit (1 - (u ^ 2) ^ (j + 1)) := by
    intro j hj
    have h := hdvd (j + 1) (by omega) (by omega)
    rw [neg_sq] at h
    refine isUnit_of_dvd_unit (h.trans ⟨2, ?_⟩) hℓ
    push_cast; ring
  have hsub : ∀ n, (u - w) * qint (u + w) n * u ^ n = -(1 - (u ^ 2) ^ n) := by
    intro n
    have h1 : u ^ n * w ^ n = 1 := by rw [← mul_pow, huw, one_pow]
    rw [sub_mul_qint huw, ← pow_mul, mul_comm 2 n, pow_mul]
    linear_combination -h1
  have hd : IsUnit (u - w) := by
    have := (hunit 0 (Nat.zero_le _)).neg
    rw [← hsub, qint_one, mul_one] at this
    exact isUnit_of_mul_isUnit_left this
  refine ⟨fun j hj => ?_, ?_, hz⟩
  · have := (hunit j hj).neg
    rw [← hsub] at this
    exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left this)
  · have h := hsub (k + 2)
    rw [hη, sub_self, neg_zero] at h
    exact (hd.mul_right_eq_zero).1
      ((((IsUnit.of_mul_eq_one (a := u) w huw).pow _).mul_left_eq_zero).1 h)

/-- **Modularity at a root of the cyclotomic polynomial, over every commutative ring** in which
`2 (k + 2)` is a unit: if `-A²` is a root of the cyclotomic polynomial of order `2 (k + 2)`, then
`V_0, …, V_k` is a modular family. -/
theorem isModularFamily_of_cyclotomic {δ ε : R} {T : MarkovTower δ ε} {hε : δ * ε = 1}
    {A ι : R} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
    (hζ : (Polynomial.cyclotomic (2 * (k + 2)) R).eval (-A ^ 2) = 0)
    (hℓ : IsUnit (2 * ((k : R) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    ∃ hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)),
      MathlibExt.IsModularFamily R fun i : Fin (k + 1) => obj T hε hU i (by omega) := by
  obtain ⟨hU, h0, hz⟩ := qint_of_cyclotomic hA hζ hℓ
  subst hδ
  exact ⟨hU, isModularFamily hU hA rfl hι h0 hz hℓ⟩

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The arithmetic conditions of `isModularCategory` at a primitive root in a domain, where a
primitive root is the same as a root of the cyclotomic polynomial. -/
theorem qint_of_isPrimitiveRoot {A : K} (hA : IsUnit A)
    (hζ : IsPrimitiveRoot (-A ^ 2) (2 * (k + 2))) (hℓ : IsUnit (2 * ((k : K) + 2))) :
    (∀ j ≤ k, IsUnit (qint (A ^ 2 + Ring.inverse A ^ 2) (j + 1))) ∧
      qint (A ^ 2 + Ring.inverse A ^ 2) (k + 2) = 0 ∧ (-A ^ 2) ^ (k + 2) = -1 :=
  qint_of_cyclotomic hA (hζ.isRoot_cyclotomic (by omega)) hℓ

/-- **Modularity at a primitive root of unity**: if `-A²` has order exactly `2 (k + 2)`, then
`V_0, …, V_k` is a modular family. -/
theorem isModularFamily_of_isPrimitiveRoot {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}
    {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
    (hζ : IsPrimitiveRoot (-A ^ 2) (2 * (k + 2))) (hℓ : IsUnit (2 * ((k : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    ∃ hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)),
      MathlibExt.IsModularFamily K fun i : Fin (k + 1) => obj T hε hU i (by omega) := by
  obtain ⟨hU, h0, hz⟩ := qint_of_isPrimitiveRoot hA hζ hℓ
  subst hδ
  exact ⟨hU, isModularFamily hU hA rfl hι h0 hz hℓ⟩

/-- **Existence.** For every `k ≥ 1` the cyclotomic field of order `8 (k + 2)` carries `A`, `ι` and
a Markov trace for which the Temperley–Lieb ribbon category is modular. With `η` of order
`8 (k + 2)` take `ι = η^{2(k+2)}` and `A = ι η²`, so that `-A² = η⁴`. -/
theorem exists_isModularCategory (hk : 1 ≤ k) :
    ∃ (δ ε A ι : CyclotomicField (8 * (k + 2)) ℚ) (T : MarkovTower δ ε) (hε : δ * ε = 1)
      (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1),
      IsPrimitiveRoot (-A ^ 2) (2 * (k + 2)) ∧
      letI := braidedCategory (T := T) (hε := hε) hA hδ hι
      letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
      MathlibExt.IsModularCategory (CyclotomicField (8 * (k + 2)) ℚ) (TLMonObj T hε) := by
  haveI : NeZero (8 * (k + 2)) := ⟨by omega⟩
  haveI : CharZero (CyclotomicField (8 * (k + 2)) ℚ) :=
    charZero_of_injective_algebraMap (algebraMap ℚ _).injective
  set F := CyclotomicField (8 * (k + 2)) ℚ
  haveI : IsCyclotomicExtension {8 * (k + 2)} ℚ F := CyclotomicField.isCyclotomicExtension _ ℚ
  set η : F := IsCyclotomicExtension.zeta (8 * (k + 2)) ℚ F
  have hη : IsPrimitiveRoot η (8 * (k + 2)) := IsCyclotomicExtension.zeta_spec _ _ _
  have hhalf : η ^ (4 * (k + 2)) = -1 := by
    have h := (hη.pow (show 0 < 8 * (k + 2) by omega)
      (show 8 * (k + 2) = 4 * (k + 2) * 2 by ring)).eq_neg_one_of_two_right
    exact h
  set ι : F := η ^ (2 * (k + 2)) with hιdef
  have hι : ι ^ 2 = -1 := by rw [hιdef, ← pow_mul, ← hhalf]; congr 1; ring
  set A : F := ι * η ^ 2 with hAdef
  have hη0 : η ≠ 0 := hη.ne_zero (by omega)
  have hA0 : A ≠ 0 := mul_ne_zero (pow_ne_zero _ hη0) (pow_ne_zero _ hη0)
  have hA : IsUnit A := hA0.isUnit
  have hζ : IsPrimitiveRoot (-A ^ 2) (2 * (k + 2)) := by
    have e : -A ^ 2 = η ^ 4 := by rw [hAdef, mul_pow, hι]; ring
    rw [e]
    exact hη.pow (by omega) (by ring)
  have hℓ : IsUnit (2 * ((k : F) + 2)) := by
    have : (2 * ((k : F) + 2)) = ((2 * (k + 2) : ℕ) : F) := by
      rw [Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat]
    rw [this]; exact (Nat.cast_ne_zero.2 (by omega)).isUnit
  have hδ0 : A ^ 2 + Ring.inverse A ^ 2 ≠ 0 := by
    have := (qint_of_isPrimitiveRoot hA hζ hℓ).1 1 hk
    rw [qint_two] at this
    exact this.ne_zero
  have hi : (A ^ 2)⁻¹ = Ring.inverse A ^ 2 := by rw [Ring.inverse_eq_inv', inv_pow]
  exact ⟨A ^ 2 + Ring.inverse A ^ 2, _, A, ι,
    TLSpinChainMarkov.spinMarkovTower (mul_inv_cancel₀ (pow_ne_zero 2 hA0)) (by rw [hi])
      (mul_inv_cancel₀ hδ0),
    mul_inv_cancel₀ hδ0, hA, rfl, hι, hζ,
    ⟨k + 1, _, (isModularFamily_of_isPrimitiveRoot hA rfl hι hζ hℓ).choose_spec⟩⟩

end QOU.HeckeTemperleyLieb.TLGluedBraided
