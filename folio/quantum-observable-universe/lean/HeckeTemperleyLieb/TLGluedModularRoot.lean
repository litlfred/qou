/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedModular
import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate
import HeckeTemperleyLieb.TLSpinChainMarkovTrace
import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots

set_option autoImplicit false

/-!
# The modular Temperley–Lieb category at a primitive root of unity

* `isModularFamily_of_isPrimitiveRoot`: over a domain in which `2 (k + 2)` is a unit, the
  Temperley–Lieb ribbon category is modular as soon as `-A²` is a primitive `2 (k + 2)`-th root of
  unity. The conditions of `isModularCategory` on quantum integers follow: `1 - ζ^{2j}` divides `k + 2`,
  because the powers of `ζ^{2j}` over a period add up to `0`.
* `exists_isModularCategory`: such a category exists for every `k ≥ 1`. The ring is the cyclotomic
  field of order `8 (k + 2)`, and the trace is the quantum trace of the `U_q(sl₂)` spin chain.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, XII
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLGluedMonoidal

variable {K : Type*} [CommRing K] [IsDomain K] {k : ℕ}

/-- The arithmetic conditions of `isModularCategory` at a primitive root. -/
theorem qint_of_isPrimitiveRoot {A : K} (hA : IsUnit A)
    (hζ : IsPrimitiveRoot (-A ^ 2) (2 * (k + 2))) (hℓ : IsUnit (2 * ((k : K) + 2))) :
    (∀ j ≤ k, IsUnit (qint (A ^ 2 + Ring.inverse A ^ 2) (j + 1))) ∧
      qint (A ^ 2 + Ring.inverse A ^ 2) (k + 2) = 0 ∧ (-A ^ 2) ^ (k + 2) = -1 := by
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  set u := A ^ 2 with hu
  set w := Ring.inverse A ^ 2 with hw
  have hη : IsPrimitiveRoot (u ^ 2) (k + 1 + 1) := by
    have := hζ.pow (show 0 < 2 * (k + 2) by omega) (show 2 * (k + 2) = 2 * (k + 2) from rfl)
    rwa [neg_sq] at this
  have hunit : ∀ j ≤ k, IsUnit (1 - (u ^ 2) ^ (j + 1)) := by
    intro j hj
    set v := (u ^ 2) ^ (j + 1) with hv
    have hv1 : v - 1 ≠ 0 := sub_ne_zero.2 (hη.pow_ne_one_of_pos_of_lt (by omega) (by omega))
    have hsum : ∑ i ∈ Finset.range (k + 1 + 1), v ^ i = 0 := by
      refine (mul_eq_zero.1 (?_ : (v - 1) * _ = 0)).resolve_left hv1
      rw [mul_geom_sum, hv, ← pow_mul, mul_comm, pow_mul, hη.pow_eq_one, one_pow, sub_self]
    have hdvd : (1 - v) ∣ ((k + 1 + 1 : ℕ) : K) := by
      have : ((k + 1 + 1 : ℕ) : K) = ∑ i ∈ Finset.range (k + 1 + 1), (1 ^ i - v ^ i) := by
        rw [Finset.sum_sub_distrib, hsum]; simp
      rw [this]
      exact Finset.dvd_sum fun i _ => sub_dvd_pow_sub_pow 1 v i
    refine isUnit_of_dvd_unit (hdvd.trans ⟨2, ?_⟩) hℓ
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
  refine ⟨fun j hj => ?_, ?_, ?_⟩
  · have := (hunit j hj).neg
    rw [← hsub] at this
    exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left this)
  · have h := hsub (k + 2)
    rw [show k + 2 = k + 1 + 1 from rfl, hη.pow_eq_one, sub_self, neg_zero] at h
    exact (hd.mul_right_eq_zero).1
      ((((isUnit_of_mul_eq_one u w huw).pow _).mul_left_eq_zero).1 h)
  · have hz : IsUnit (-u) := (isUnit_of_mul_eq_one u w huw).neg
    obtain ⟨z, hz⟩ := hz
    rw [← hz] at hζ ⊢
    have := TLRootOfUnity.pow_half_eq_neg_one (ζ := z) (ℓ := k + 2) (by omega) (IsPrimitiveRoot.coe_units_iff.1 hζ)
    have := congrArg (fun x : Kˣ => (x : K)) this
    simpa using this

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
    have : (2 * ((k : F) + 2)) = ((2 * (k + 2) : ℕ) : F) := by push_cast; ring
    rw [this]; exact (Nat.cast_ne_zero.2 (by omega)).isUnit
  have hδ0 : A ^ 2 + Ring.inverse A ^ 2 ≠ 0 := by
    have := (qint_of_isPrimitiveRoot hA hζ hℓ).1 1 hk
    rw [qint_two] at this
    exact this.ne_zero
  have hi : (A ^ 2)⁻¹ = Ring.inverse A ^ 2 := by rw [Ring.inverse_eq_inv', inv_pow]
  exact ⟨A ^ 2 + Ring.inverse A ^ 2, _, A, ι,
    TLSpinChainMarkov.spinMarkovTower (A ^ 2) (pow_ne_zero 2 hA0) (by rw [hi]) hδ0,
    mul_inv_cancel₀ hδ0, hA, rfl, hι, hζ,
    ⟨k + 1, _, (isModularFamily_of_isPrimitiveRoot hA rfl hι hζ hℓ).choose_spec⟩⟩

end QOU.HeckeTemperleyLieb.TLGluedBraided
