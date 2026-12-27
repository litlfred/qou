import BraidKnotOctonion.CentralIdempotentLaurent
import HeckeTemperleyLieb.BarFixedNormalForms

/-!
# The bar involution of the Hecke algebra over `k(q)`

`IsBar.fixes_centralIdem` is a statement about every bar map. This module gives the bar map that everybody has in mind. Let `R` be an
integral domain and let `q` be a variable. The exchange of `q` and `q⁻¹` is an automorphism of `R[q, q⁻¹]`, so it extends to the
field of fractions. With it, `σ_i ↦ σ_i⁻¹` extends to a semilinear ring homomorphism of the Hecke algebra.

* `invertq`: the automorphism of the field with `q ↦ q⁻¹`; it is an involution (`invertq_involutive`).
* `bar_laurent`: the bar map exists, is an involution, takes the product of the generators along a braid word to the inverse of
  the product along the reversed word, so `T_w ↦ (T_{w⁻¹})⁻¹`, and fixes every central idempotent `e_λ`.
-/

set_option autoImplicit false

open LaurentPolynomial

namespace QOU.BraidKnot.CentralIdempotentLaurent

open QOU.SchurWeyl ExplicitCentralIdempotentGeneral CentralIdempotentInvolution
open HeckeTemperleyLieb.BarFixedNormalForms HeckeTemperleyLieb.HeckeCarrierInstancesAndFormalDischarge

variable (R : Type*) [CommRing R] [IsDomain R]

/-- The automorphism of the fraction field of `R[q, q⁻¹]` that exchanges `q` and `q⁻¹`. -/
noncomputable def invertq : Kq R ≃+* Kq R := IsFractionRing.ringEquivOfRingEquiv (LaurentPolynomial.invert (R := R)).toRingEquiv

theorem invertq_involutive : Function.Involutive (invertq R) := fun x => by
  obtain ⟨a, b, -, rfl⟩ := IsFractionRing.div_surjective (A := LaurentPolynomial R) x
  have h : ∀ a, invertq R (invertq R (algebraMap (LaurentPolynomial R) (Kq R) a)) = algebraMap _ _ a := fun a => by
    simp only [invertq, IsFractionRing.ringEquivOfRingEquiv_algebraMap]
    exact congrArg _ (LaurentPolynomial.involutive_invert a)
  rw [map_div₀, map_div₀, h, h]

theorem invertq_qGen : invertq R (qGen R) = (qGen R)⁻¹ := by
  refine eq_inv_of_mul_eq_one_left ?_
  rw [qGen, invertq, IsFractionRing.ringEquivOfRingEquiv_algebraMap, ← map_mul, ← map_one (algebraMap (LaurentPolynomial R) (Kq R))]
  refine congrArg _ ?_
  change LaurentPolynomial.invert (T 1 : LaurentPolynomial R) * T 1 = 1
  rw [LaurentPolynomial.invert_T, ← T_add, neg_add_cancel, T_zero]

/-- **The bar involution over the fraction field of `R[q, q⁻¹]`.** -/
theorem bar_laurent (n : ℕ) : ∃ φ : Hecke (Kq R) (qGen R) (qGen R)⁻¹ n →+* Hecke (Kq R) (qGen R) (qGen R)⁻¹ n,
    IsBar (qGen R) n (invertq R).toRingHom φ ∧ Function.Involutive φ ∧
    (∀ w : List (Fin n), φ (w.map (Hecke.σ _ _ _ n)).prod * (w.reverse.map (Hecke.σ _ _ _ n)).prod = 1) ∧
    ∀ lam : Nat.Partition (n + 1), φ (centralIdem (qGen R) n lam) = centralIdem (qGen R) n lam := by
  have h0 := mul_inv_cancel₀ (qGen_ne_zero R)
  have h1 : (invertq R).toRingHom (qGen R) = (qGen R)⁻¹ := invertq_qGen R
  have h2 : (invertq R).toRingHom (qGen R)⁻¹ = qGen R := by rw [map_inv₀, h1, inv_inv]
  have hbar := hecke_field_is_bar (Kq R) (qGen R) (qGen_ne_zero R) _ h1 n
  refine ⟨_, hbar, hecke_bar_ring_hom_involutive h0 _ (invertq_involutive R) h1 h2 n, fun w => ?_,
    IsBar.fixes_centralIdem _ (qGen_ne_zero R) (qGen_notRootOfUnity R) n hbar⟩
  have hw : ∀ w : List (Fin n), (w.map (Hecke.σ (Kq R) (qGen R) (qGen R)⁻¹ n)).prod =
      word (Kq R) (qGen R) (qGen R)⁻¹ n (w.map fun i => (i, true)) := fun w => by
    simp [word, letter, Function.comp_def]
  rw [hw, hw, List.map_reverse]
  exact bar_word_mul_reverse h0 _ h1 h2 _

end QOU.BraidKnot.CentralIdempotentLaurent
