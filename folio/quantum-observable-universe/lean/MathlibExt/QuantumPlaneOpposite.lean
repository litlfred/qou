import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.Algebra.Opposite

/-!
# The opposite of the quantum plane at `q` is the quantum plane at `q⁻¹`

`QP q = R⟨x, y⟩ / (x y − q · y x)`, over any commutative ring `R` with `q` a unit. Reversing
products turns `x y = q · y x` into `y x = q · x y`, i.e. `x y = q⁻¹ · y x`, so
`(QP q)ᵐᵒᵖ ≃ₐ QP q⁻¹` (`opEquiv`), sending `x ↦ op x`, `y ↦ op y`.

Lead for N32 (antiparticles read at `q⁻¹`): if CP acts on the vacuum algebra as an
anti-automorphism fixing the generators, the CP image of the vacuum algebra at `q` is the vacuum
algebra at `q⁻¹`.
-/

namespace QuantumPlaneOpposite

variable {R : Type*} [CommRing R]

/-- The two generators. -/
def X : FreeAlgebra R (Fin 2) := FreeAlgebra.ι R 0
def Y : FreeAlgebra R (Fin 2) := FreeAlgebra.ι R 1

/-- The quantum-plane relation `x y = q · y x`. -/
inductive Rel (q : R) : FreeAlgebra R (Fin 2) → FreeAlgebra R (Fin 2) → Prop
  | xy : Rel q (X * Y) (q • (Y * X))

/-- The quantum plane at `q`. -/
abbrev QP (q : R) := RingQuot (Rel q)

/-- The quotient map. -/
noncomputable abbrev mk (q : R) : FreeAlgebra R (Fin 2) →ₐ[R] QP q := RingQuot.mkAlgHom R (Rel q)

theorem mk_rel (q : R) : mk q X * mk q Y = q • (mk q Y * mk q X) := by
  rw [← map_mul, ← map_mul, ← map_smul]
  exact RingQuot.mkAlgHom_rel R Rel.xy

/-- `QP (u⁻¹) → (QP u)ᵐᵒᵖ`, `x ↦ op x`, `y ↦ op y`. -/
noncomputable def toOp (u : Rˣ) : QP (↑u⁻¹ : R) →ₐ[R] (QP (u : R))ᵐᵒᵖ :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (fun i => MulOpposite.op (mk (u : R) (FreeAlgebra.ι R i))),
    by
      rintro _ _ ⟨⟩
      simp only [X, Y, map_mul, map_smul, FreeAlgebra.lift_ι_apply]
      rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, ← MulOpposite.op_smul]
      congr 1
      have h := mk_rel (u : R)
      simp only [X, Y] at h
      rw [h, smul_smul, Units.inv_mul, one_smul]⟩

/-- `QP u → (QP (u⁻¹))ᵐᵒᵖ`, the same on generators. -/
noncomputable def toOp' (u : Rˣ) : QP (u : R) →ₐ[R] (QP (↑u⁻¹ : R))ᵐᵒᵖ :=
  RingQuot.liftAlgHom R ⟨FreeAlgebra.lift R (fun i => MulOpposite.op (mk (↑u⁻¹ : R) (FreeAlgebra.ι R i))),
    by
      rintro _ _ ⟨⟩
      simp only [X, Y, map_mul, map_smul, FreeAlgebra.lift_ι_apply]
      rw [← MulOpposite.op_mul, ← MulOpposite.op_mul, ← MulOpposite.op_smul]
      congr 1
      have h := mk_rel (↑u⁻¹ : R)
      simp only [X, Y] at h
      rw [h, smul_smul, Units.mul_inv, one_smul]⟩

/-- `(QP u)ᵐᵒᵖ → QP u⁻¹`, the opposite of `toOp'`, unwrapped. -/
noncomputable def fromOp (u : Rˣ) : (QP (u : R))ᵐᵒᵖ →ₐ[R] QP (↑u⁻¹ : R) :=
  (AlgEquiv.opOp R (QP (↑u⁻¹ : R))).symm.toAlgHom.comp (AlgHom.op (toOp' u))

theorem fromOp_comp_toOp (u : Rˣ) : (fromOp u).comp (toOp u) = AlgHom.id R _ := by
  apply RingQuot.ringQuot_ext'
  apply FreeAlgebra.hom_ext
  funext i
  simp [fromOp, toOp, toOp']

theorem toOp_comp_fromOp (u : Rˣ) : (toOp u).comp (fromOp u) = AlgHom.id R _ := by
  apply AlgHom.op.symm.injective
  apply RingQuot.ringQuot_ext'
  apply FreeAlgebra.hom_ext
  funext i
  simp [fromOp, toOp, toOp']

/-- **The opposite of the quantum plane at `q` is the quantum plane at `q⁻¹`.** -/
noncomputable def opEquiv (u : Rˣ) : QP (↑u⁻¹ : R) ≃ₐ[R] (QP (u : R))ᵐᵒᵖ :=
  AlgEquiv.ofAlgHom (toOp u) (fromOp u) (toOp_comp_fromOp u) (fromOp_comp_toOp u)

end QuantumPlaneOpposite
