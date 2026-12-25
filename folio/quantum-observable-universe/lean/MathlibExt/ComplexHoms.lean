import Mathlib.NumberTheory.NumberField.InfinitePlace.Basic
import Mathlib.RingTheory.TensorProduct.Finite
import MathlibExt.NumberOrder

/-!
# Homomorphisms from a commutative ring to the complex numbers

* `ComplexHoms.realCount R`: the number of ring homomorphisms `R → ℂ` with real values.
* `ComplexHoms.pairCount R`: the number of pairs of complex conjugate homomorphisms `R → ℂ` that do
  not have real values.

For a number field these are the numbers `r₁` and `r₂` of real and of complex places
(`ComplexHoms.counts_eq`). An order `R` and its ring of fractions have the same numbers
(`ComplexHoms.realCount_eq`, `ComplexHoms.pairCount_eq`), because every homomorphism `R → ℂ` is
injective.
-/

namespace ComplexHoms

/-- The homomorphisms `R → ℂ` that are invariant under complex conjugation. -/
def realHoms (R : Type*) [CommRing R] : Set (R →+* ℂ) := {φ | (starRingEnd ℂ).comp φ = φ}

/-- The number of homomorphisms `R → ℂ` with real values. -/
noncomputable def realCount (R : Type*) [CommRing R] : ℕ := (realHoms R).ncard

/-- The number of conjugate pairs of homomorphisms `R → ℂ` whose values are not all real. -/
noncomputable def pairCount (R : Type*) [CommRing R] : ℕ := (realHoms R)ᶜ.ncard / 2

variable (R K : Type*) [CommRing R] [IsNumberOrder R] [CommRing K] [Algebra R K]
  [IsFractionRing R K]

/-- Every homomorphism from an order to `ℂ` extends to the ring of fractions, uniquely. -/
theorem bijective_comp : Function.Bijective fun φ : K →+* ℂ => φ.comp (algebraMap R K) := by
  refine ⟨fun φ ψ h => IsLocalization.ringHom_ext (nonZeroDivisors R) h, fun φ => ?_⟩
  have hφ (r : nonZeroDivisors R) : IsUnit (φ r) := by
    obtain ⟨n, hn, h⟩ := IsNumberOrder.exists_dvd_nat (nonZeroDivisors.ne_zero r.2)
    refine isUnit_of_dvd_unit (map_dvd φ h) ?_
    rw [map_natCast]
    exact isUnit_iff_ne_zero.2 (Nat.cast_ne_zero.2 hn)
  exact ⟨IsLocalization.lift hφ, IsLocalization.lift_comp hφ⟩

theorem preimage_realHoms :
    (fun φ : K →+* ℂ => φ.comp (algebraMap R K)) ⁻¹' realHoms R = realHoms K := by
  ext φ
  refine Iff.trans ?_ (bijective_comp R K).1.eq_iff
  rw [Set.mem_preimage, realHoms, Set.mem_setOf_eq, ← RingHom.comp_assoc]

theorem realCount_eq : realCount K = realCount R := by
  rw [realCount, realCount, ← preimage_realHoms R K, Set.ncard_preimage_of_injective_subset_range
    (bijective_comp R K).1 (by rw [(bijective_comp R K).2.range_eq]; exact Set.subset_univ _)]

theorem pairCount_eq : pairCount K = pairCount R := by
  rw [pairCount, pairCount, ← preimage_realHoms R K, ← Set.preimage_compl,
    Set.ncard_preimage_of_injective_subset_range (bijective_comp R K).1
      (by rw [(bijective_comp R K).2.range_eq]; exact Set.subset_univ _)]

/-- The ring of fractions of an order is a field. -/
noncomputable abbrev field : Field K := IsFractionRing.toField R

/-- The ring of fractions of an order is a number field. -/
theorem numberField : @NumberField K (field R K) := by
  let _ := field R K
  have hK : CharZero K := charZero_of_injective_algebraMap (IsFractionRing.injective R K)
  refine @NumberField.mk K _ hK ?_
  let f : TensorProduct ℤ ℚ R →ₗ[ℚ] K :=
    (Algebra.TensorProduct.lift (Algebra.ofId ℚ K) (IsScalarTower.toAlgHom ℤ R K)
      fun _ _ => Commute.all _ _).toLinearMap
  refine Module.Finite.of_surjective f fun x => ?_
  obtain ⟨n, hn, r, h⟩ := IsNumberOrder.exists_nsmul_eq R x
  refine ⟨TensorProduct.tmul ℤ (n : ℚ)⁻¹ r, ?_⟩
  change algebraMap ℚ K (n : ℚ)⁻¹ * algebraMap R K r = x
  rw [← h, nsmul_eq_mul, map_inv₀, map_natCast, inv_mul_cancel_left₀ (Nat.cast_ne_zero.2 hn)]

/-- Equality in the ring of fractions is decided on the coordinates in a basis over `ℚ`. -/
noncomputable def decidableEq : DecidableEq K :=
  let _ := field R K
  have := numberField R K
  let _ : DecidableEq (Module.Free.ChooseBasisIndex ℚ K →₀ ℚ) := inferInstance
  (Module.Free.chooseBasis ℚ K).repr.toEquiv.decidableEq

open NumberField NumberField.InfinitePlace

/-- The two numbers are the numbers of real and of complex places, for every number field structure
on the ring. -/
theorem counts_eq_places {K : Type*} (i : Field K) (_ : NumberField K) :
    realCount K = nrRealPlaces K ∧ pairCount K = nrComplexPlaces K := by
  have h (φ : K →+* ℂ) : φ ∈ realHoms K ↔ ComplexEmbedding.IsReal φ :=
    ComplexEmbedding.isReal_iff.symm
  have h₁ := card_real_embeddings K
  have h₃ := card_complex_embeddings K
  rw [Fintype.card_eq_nat_card] at h₁ h₃
  constructor
  · exact (Nat.card_congr (Equiv.subtypeEquivRight h)).trans h₁
  · have h₂ : (realHoms K)ᶜ.ncard = 2 * nrComplexPlaces K :=
      (Nat.card_congr (Equiv.subtypeEquivRight fun φ => not_congr (h φ))).trans h₃
    rw [pairCount, h₂, Nat.mul_div_cancel_left _ two_pos]

/-- The two numbers are the numbers of real and of complex places of the field of fractions. -/
theorem counts_eq : let _ := field R K; let _ := numberField R K;
    realCount K = nrRealPlaces K ∧ pairCount K = nrComplexPlaces K :=
  counts_eq_places (field R K) (numberField R K)

end ComplexHoms
