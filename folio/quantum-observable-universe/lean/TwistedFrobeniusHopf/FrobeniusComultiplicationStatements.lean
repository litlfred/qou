/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import TwistedFrobeniusHopf.TwistedAmbidextrousAdjunction

/-!
# The two comultiplications of a Frobenius algebra with Nakayama automorphism

For dual bases `e`, `f` of a Frobenius form with Nakayama automorphism `ν` there are two
comultiplications. `deltaFrob a = ∑ (a eᵢ) ⊗ fᵢ` is twisted by `ν`. The other, `deltaPair`,
is `∑ (a fᵢ) ⊗ eᵢ`: it is a bimodule map and is counital on both sides, with no twist.
`frobenius_comultiplication` states both.
-/

set_option autoImplicit false

open scoped TensorProduct

namespace QOU.AlgebraicSubstrate

namespace TwistedFrobeniusDualBasis

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {ι : Type*} [Fintype ι] (F : TwistedFrobeniusDualBasis R A ι)

/-- The Nakayama automorphism of a symmetric form is the identity. -/
theorem nu_eq_refl (h : ∀ a b, F.τ (a * b) = F.τ (b * a)) : F.ν = AlgEquiv.refl :=
  AlgEquiv.ext fun a => by
    rw [← F.dual_right (F.ν a)]
    simp only [← F.hν, h a]
    exact F.dual_right a

/-- The comultiplication of the Frobenius pairing: `a ↦ ∑ (a fᵢ) ⊗ eᵢ`. -/
def deltaPair (a : A) : A ⊗[R] A := ∑ i, (a * F.f i) ⊗ₜ[R] F.e i

theorem deltaPair_eq (a : A) : F.deltaPair a = ∑ i, F.f i ⊗ₜ[R] (F.e i * a) := by
  have h1 : ∀ i, F.f i ⊗ₜ[R] (F.e i * a) = ∑ j, (F.τ (F.e i * (a * F.f j)) • F.f i) ⊗ₜ[R] F.e j :=
    fun i => by
      conv_lhs => rw [← F.dual_left (F.e i * a), TensorProduct.tmul_sum]
      simp only [TensorProduct.tmul_smul, TensorProduct.smul_tmul', mul_assoc]
  simp only [h1]
  rw [Finset.sum_comm, deltaPair]
  exact Finset.sum_congr rfl fun j _ => by rw [← TensorProduct.sum_tmul, F.dual_right]

/-- **The comultiplication of the Frobenius pairing** is a bimodule map and is counital on both
sides, for every Nakayama automorphism. -/
theorem deltaPair_laws :
    (∀ a b : A, F.deltaPair (a * b) = (a ⊗ₜ[R] (1 : A)) * F.deltaPair b ∧
      F.deltaPair (a * b) = F.deltaPair a * ((1 : A) ⊗ₜ[R] b)) ∧
    ∀ a : A, ∑ i, F.τ (F.e i) • (a * F.f i) = a ∧ ∑ i, F.τ (a * F.f i) • F.e i = a := by
  refine ⟨fun a b => ⟨?_, ?_⟩, fun a => ⟨?_, F.dual_left a⟩⟩
  · simp only [deltaPair, Finset.mul_sum, Algebra.TensorProduct.tmul_mul_tmul, mul_assoc, one_mul]
  · simp only [deltaPair_eq, Finset.sum_mul, Algebra.TensorProduct.tmul_mul_tmul, mul_assoc, mul_one]
  · simp only [← mul_smul_comm, ← Finset.mul_sum, F.sum_tau_e_smul_f, mul_one]

end TwistedFrobeniusDualBasis

/-- **The comultiplications of a Frobenius algebra with Nakayama automorphism `ν`.** In the names
of the page, `F.f` is `e` and `F.e` is `f`. (1) The counit laws of the twisted comultiplication.
(2) The twisted Casimir law. (3) The two module laws. (4) The dual numbers. (5) The comultiplication
of the Frobenius pairing itself. -/
theorem frobenius_comultiplication {R : Type*} [CommRing R] :
    (∀ {A ι : Type*} [Ring A] [Algebra R A] [Fintype ι] (F : TwistedFrobeniusDualBasis R A ι),
      (∀ a, F.deltaFrob a = ∑ i, (a * F.e i) ⊗ₜ[R] F.f i) ∧
      (∀ a, TensorProduct.rid R A ((F.τ.lTensor A) (F.deltaFrob a)) = a) ∧
      (∀ a, TensorProduct.lid R A ((F.τ.rTensor A) (F.deltaFrob a)) = F.ν a) ∧
      ((∀ a b, F.τ (a * b) = F.τ (b * a)) → F.ν = AlgEquiv.refl) ∧
      (∀ a, ∑ i, (a * F.e i) ⊗ₜ[R] F.f i = ∑ i, F.e i ⊗ₜ[R] (F.f i * F.ν a)) ∧
      (∀ a b, F.deltaFrob (a * b) = (a ⊗ₜ[R] (1 : A)) * F.deltaFrob b ∧
        F.deltaFrob (a * b) = F.deltaFrob a * ((1 : A) ⊗ₜ[R] F.ν b)) ∧
      (∀ a, TensorProduct.rid R A ((F.τ.lTensor A) (∑ i, (a * F.f i) ⊗ₜ[R] F.e i)) = a ∧
        TensorProduct.lid R A ((F.τ.rTensor A) (∑ i, (a * F.f i) ⊗ₜ[R] F.e i)) = a) ∧
      ∀ a b, ∑ i, (a * b * F.f i) ⊗ₜ[R] F.e i = (a ⊗ₜ[R] (1 : A)) * ∑ i, (b * F.f i) ⊗ₜ[R] F.e i ∧
        ∑ i, (a * b * F.f i) ⊗ₜ[R] F.e i = (∑ i, (a * F.f i) ⊗ₜ[R] F.e i) * ((1 : A) ⊗ₜ[R] b)) ∧
    (Nontrivial R →
      (∀ x : DualNumber R, (dualNumberFrobenius R).τ x = x.snd ∧ (dualNumberFrobenius R).ν x = x) ∧
      (dualNumberFrobenius R).deltaFrob 1 =
        (1 : DualNumber R) ⊗ₜ[R] DualNumber.eps + DualNumber.eps ⊗ₜ[R] (1 : DualNumber R) ∧
      (dualNumberFrobenius R).deltaFrob 1 ≠ 1 ∧
      (dualNumberFrobenius R).deltaFrob (1 * 1) ≠
        (dualNumberFrobenius R).deltaFrob 1 * (dualNumberFrobenius R).deltaFrob 1) := by
  refine ⟨fun F => ⟨F.deltaFrob_apply, F.counit_right_deltaFrob, F.counit_left_deltaFrob,
    F.nu_eq_refl, fun a => (F.twisted_casimir_eq a).symm,
    fun a b => ⟨F.deltaFrob_left_mul a b, F.deltaFrob_right_mul_twisted a b⟩,
    fun a => ⟨?_, ?_⟩, F.deltaPair_laws.1⟩, fun _ => ⟨fun x => ⟨rfl, rfl⟩,
    dualNumber_deltaFrob_one_eq R, dualNumber_deltaFrob_one_ne_one R,
    dualNumber_deltaFrob_not_multiplicative R⟩⟩
  · simpa [map_sum] using (F.deltaPair_laws.2 a).1
  · simpa [map_sum] using (F.deltaPair_laws.2 a).2

end QOU.AlgebraicSubstrate
