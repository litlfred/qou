import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HasDerivDyson
import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfIsFlatOn
import QOU.BraidsAndKnots.CasimirMonodromyData

/-!
# Modulo `h^N`, the series of iterated integrals is the transport

Let `h` be a formal variable. Modulo `h^N` the connection with residues `h Ω_ab` is an ordinary
one, with residues in any normed algebra where `A⟦h⟧/(h^N)` acts (`TruncRep`, `trunc`). Along any path
where the coefficient `Y` of the transport equation is continuous, the operator of the series
`Σ_k h^k u_k` of iterated integrals of `Y` solves that equation.

Archimedean step: T3 `isTransport_trunc` (termwise differentiation of the truncated series).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

open PowerSeries

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- A representation of `A⟦h⟧` in a normed algebra `B` that sees only the terms below `h^N`, and
in which `a ↦ a h^k` is bounded. -/
structure TruncRep (A : Type*) [NormedRing A] [NormedAlgebra ℂ A] (N : ℕ) (B : Type*)
    [NormedRing B] [NormedAlgebra ℂ B] where
  /-- The ring homomorphism. -/
  hom : A⟦X⟧ →+* B
  /-- `a ↦ a h^k`. -/
  term : ℕ → A →L[ℂ] B
  term_apply : ∀ k a, term k a = hom (C a * X ^ k)
  hom_mk : ∀ a : ℕ → A, hom (mk a) = ∑ k ∈ Finset.range N, term k (a k)

variable {m N : ℕ} {B : Type*} [NormedRing B] [NormedAlgebra ℂ B]

/-- The connection with residues `h Ω_ab`, modulo `h^N`. -/
noncomputable def BraidedResidues.trunc (D : BraidedResidues m A) (π : TruncRep A N B) :
    BraidedResidues m B :=
  D.scale (π.hom.comp C) (π.hom X) fun a => (commute_X (C a)).symm.map π.hom

theorem isTransport_trunc [CompleteSpace A] (D : BraidedResidues m A) (π : TruncRep A N B)
    {γ γ' : ℝ → Fin (m + 1) → ℂ}
    (hY : ContinuousOn (fun t => kzFormOf D.Ω 1 (γ t) (γ' t)) (Icc 0 1)) :
    IsTransport (kzFormOf (D.trunc π).Ω 1) γ γ'
      (fun t => π.hom (dysonSeries (fun t => kzFormOf D.Ω 1 (γ t) (γ' t)) t)) := by
  set Y : ℝ → A := fun t => kzFormOf D.Ω 1 (γ t) (γ' t) with hYdef
  have hform : ∀ t, kzFormOf (D.trunc π).Ω 1 (γ t) (γ' t) = π.hom (X * C (Y t)) := fun t => by
    have hsmul : ∀ (c : ℂ) (a : A), π.hom (C (c • a)) = c • π.hom (C a) := fun c a => by
      have h := (π.term 0).map_smul c a
      simpa only [π.term_apply, pow_zero, mul_one] using h
    rw [hYdef]
    simp only [kzFormOf_apply, one_smul, General.kzOpOf]
    simp only [map_sum, map_mul, Finset.mul_sum, hsmul, mul_smul_comm]
    rfl
  refine ⟨?_, fun t ht => ?_⟩
  · have h0 : dysonSeries Y 0 = 1 := by
      ext k
      rw [dysonSeries, coeff_mk, coeff_one]
      cases k <;> simp [dyson]
    show π.hom (dysonSeries Y 0) = 1
    rw [h0, map_one]
  have hd : ∀ k, HasDerivWithinAt (dyson Y k)
      (coeff k (X * C (Y t) * dysonSeries Y t)) (Icc 0 1) t := by
    rintro (_ | k)
    · rw [mul_assoc, coeff_zero_X_mul]; exact hasDerivWithinAt_const t _ _
    · rw [mul_assoc, coeff_succ_X_mul, coeff_C_mul, dysonSeries, coeff_mk]
      exact hasDerivWithinAt_dyson hY k t ht
  have hk : ∀ k, HasDerivWithinAt (fun s => π.term k (dyson Y k s))
      (π.term k (coeff k (X * C (Y t) * dysonSeries Y t))) (Icc 0 1) t := fun k =>
    ((π.term k).hasFDerivAt.restrictScalars ℝ).comp_hasDerivWithinAt t (hd k)
  have h := HasDerivWithinAt.fun_sum fun k (_ : k ∈ Finset.range N) => hk k
  simp only [← π.hom_mk] at h
  show HasDerivWithinAt _ (kzFormOf (D.trunc π).Ω 1 (γ t) (γ' t) * _) _ _
  rw [hform, ← map_mul]
  exact h.congr_deriv (congrArg _ (by ext k; simp))

end KZHolonomy
