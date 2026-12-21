/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.VacuumAlgebra
import MathlibExt.QuantumPlaneNoetherian

/-!
# Axiom 3(b) at rank two: the off-diagonal vacuum algebra is Noetherian

For the rank-two off-diagonal coform `w = a • e₀ ⊗ e₁ + b • e₁ ⊗ e₀` with `a`, `b` units of
`R`, the vacuum algebra `Vac R w = T(R²)/(w)` is the quantum plane
`R⟨u, v⟩/(u v − q v u)` with `q = −a⁻¹ b` (`vacEquiv`). The quantum plane is left and right
Noetherian over a commutative Noetherian ring (`QuantumPlane.isNoetherianRing`,
`QuantumPlane.isNoetherianRing_op`, skew Hilbert basis theorem), so `Vac R w` satisfies
condition 3(b) of the quantum-observable-universe axioms (`isNoetherianAlg_offDiag`). The
self-dual loop sign `a = A`, `b = −A⁻¹` gives `q = A⁻²`.

Ring-first: `R` any commutative Noetherian ring, `a`, `b` units. No field, no real numbers,
no measured value.
-/

set_option autoImplicit false

namespace MathlibExt.VacuumAlgebra

open QuantumPlane

variable (R : Type*) [CommRing R]

/-- The rank-two off-diagonal coform `a • e₀ ⊗ e₁ + b • e₁ ⊗ e₀`. -/
noncomputable abbrev offDiag (a b : R) := a • (e R 0 ⊗ₜ[R] e R 1) + b • (e R 1 ⊗ₜ[R] e R 0)

/-- The quantum-plane parameter of the off-diagonal coform, `q = −a⁻¹ b`. -/
def offDiagQ (a b : Rˣ) : Rˣ := -(a⁻¹ * b)

variable {R}

theorem offDiagQ_val (a b : Rˣ) : ((offDiagQ R a b : Rˣ) : R) = -((a⁻¹ : Rˣ) : R) * b := by
  simp [offDiagQ]

/-- The vacuum algebra relation in quantum-plane form: `x y = q • y x`. -/
theorem offDiag_comm (a b : Rˣ) :
    mk R (offDiag R a b) (TensorAlgebra.ι R (e R 0)) *
        mk R (offDiag R a b) (TensorAlgebra.ι R (e R 1)) =
      ((offDiagQ R a b : Rˣ) : R) •
        (mk R (offDiag R a b) (TensorAlgebra.ι R (e R 1)) *
          mk R (offDiag R a b) (TensorAlgebra.ι R (e R 0))) := by
  have h := quantumPlane_comm R (a : R) (b : R) a.isUnit
  rw [offDiagQ_val]
  convert h using 4
  simp

/-- `QPlane q → Vac R w`, `u ↦ x`, `v ↦ y`. -/
noncomputable def toVac (a b : Rˣ) : QPlane ((offDiagQ R a b : Rˣ) : R) →ₐ[R] Vac R (offDiag R a b) :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R ![mk R (offDiag R a b) (TensorAlgebra.ι R (e R 0)),
      mk R (offDiag R a b) (TensorAlgebra.ι R (e R 1))], by
    rintro _ _ ⟨⟩
    simp only [map_mul, map_smul, FreeAlgebra.lift_ι_apply]
    simpa using offDiag_comm a b⟩

theorem relator_offDiag (a b : R) :
    relator R (offDiag R a b) =
      a • (TensorAlgebra.ι R (e R 0) * TensorAlgebra.ι R (e R 1)) +
        b • (TensorAlgebra.ι R (e R 1) * TensorAlgebra.ι R (e R 0)) := by
  simp [offDiag, relator]

/-- `Vac R w → QPlane q`, `x ↦ u`, `y ↦ v`. -/
noncomputable def ofVac (a b : Rˣ) :
    Vac R (offDiag R a b) →ₐ[R] QPlane ((offDiagQ R a b : Rˣ) : R) :=
  RingQuot.liftAlgHom R ⟨TensorAlgebra.lift R (genLin _), by
    rintro _ _ ⟨⟩
    rw [map_zero]
    rw [relator_offDiag]
    simp only [map_add, map_smul, map_mul, TensorAlgebra.lift_ι_apply, genLin_e0, genLin_e1]
    rw [gen_rel, smul_smul, ← add_smul, offDiagQ_val]
    have hc : (a : R) * (-((a⁻¹ : Rˣ) : R) * b) + b = 0 := by
      rw [neg_mul, mul_neg, ← mul_assoc, Units.mul_inv, one_mul, neg_add_cancel]
    rw [hc, zero_smul]⟩

theorem ofVac_toVac (a b : Rˣ) : (ofVac a b).comp (toVac a b) = AlgHom.id R _ := by
  apply RingQuot.ringQuot_ext'
  apply FreeAlgebra.hom_ext
  funext i
  fin_cases i <;>
    simp [toVac, ofVac, RingQuot.liftAlgHom_mkAlgHom_apply, genLin_e0, genLin_e1, gen]

theorem toVac_ofVac (a b : Rˣ) : (toVac a b).comp (ofVac a b) = AlgHom.id R _ := by
  apply RingQuot.ringQuot_ext'
  apply TensorAlgebra.hom_ext
  refine DFunLike.ext _ _ fun x => ?_
  have hx := ι_eq R x
  change toVac a b (ofVac a b (mk R _ (TensorAlgebra.ι R x))) = mk R _ (TensorAlgebra.ι R x)
  rw [hx]
  simp [ofVac, toVac, genLin, RingQuot.liftAlgHom_mkAlgHom_apply, gen]

/-- **The off-diagonal vacuum algebra is the quantum plane** `q = −a⁻¹ b`. -/
noncomputable def vacEquiv (a b : Rˣ) :
    Vac R (offDiag R a b) ≃ₐ[R] QPlane ((offDiagQ R a b : Rˣ) : R) :=
  AlgEquiv.ofAlgHom (ofVac a b) (toVac a b) (ofVac_toVac a b) (toVac_ofVac a b)

/-- **Axiom 3(b) at rank two.** For units `a`, `b` of a commutative Noetherian ring `R`, the
vacuum algebra of `a • e₀ ⊗ e₁ + b • e₁ ⊗ e₀` is left and right Noetherian. -/
theorem isNoetherianAlg_offDiag [IsNoetherianRing R] (a b : Rˣ) :
    IsNoetherianAlg (Vac R (offDiag R a b)) := by
  have e := (vacEquiv a b).toRingEquiv
  haveI := QuantumPlane.isNoetherianRing (offDiagQ R a b)
  haveI := QuantumPlane.isNoetherianRing_op (offDiagQ R a b)
  exact ⟨isNoetherianRing_of_ringEquiv _ e.symm,
    isNoetherianRing_of_ringEquiv _ (RingEquiv.op e).symm⟩

end MathlibExt.VacuumAlgebra
