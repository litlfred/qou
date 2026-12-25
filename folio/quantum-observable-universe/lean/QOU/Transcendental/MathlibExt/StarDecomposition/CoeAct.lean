import MathlibExt.PositiveTrace
import Mathlib.Analysis.SpecialFunctions.Exponential
import MathlibExt.TraceDeterminant
import QOU.Transcendental.MathlibExt.CasimirDecomposition
import QOU.Transcendental.MathlibExt.HaarUnits
import QOU.Transcendental.MathlibExt.InvariantWeights

/-!
# Equivariant forms for the units of an algebra with involution, step 1 of 5: `coe_act`

The overview is in `QOU.Transcendental.MathlibExt.StarDecomposition`.

Archimedean step: T3 `StarDecomposition.coe_act`
-/

namespace MathlibExt.StarDecomposition

open Set Function MeasureTheory Filter SmoothVectors EquivariantDecomposition CasimirDecomposition
  LieCohomology PositiveTrace
open scoped Topology InnerProductSpace ContDiff

section Algebra

variable {A : Type*} [Ring A] [Algebra ℝ A] [StarRing A] [StarModule ℝ A]

variable (A) in
/-- The unitary elements of the group of units. -/
def unitaryUnits : Subgroup Aˣ where
  carrier := {g | star (g : A) = ↑g⁻¹}
  mul_mem' {g h} hg hh := by
    change star ((g : A) * h) = _
    rw [star_mul, hg, hh, mul_inv_rev, Units.val_mul]
  one_mem' := by
    change star (1 : A) = _
    rw [star_one, inv_one, Units.val_one]
  inv_mem' {g} hg := by
    change star (↑g⁻¹ : A) = _
    rw [← hg, star_star, inv_inv]

/-- The conjugation by a unitary element, on the self-adjoint elements. -/
def act (k : unitaryUnits A) : selfAdjoint.submodule ℝ A ≃ₗ[ℝ] selfAdjoint.submodule ℝ A :=
  have h (k : unitaryUnits A) (x : selfAdjoint.submodule ℝ A) :
      (k : Aˣ) * (x : A) * ↑(k : Aˣ)⁻¹ ∈ selfAdjoint.submodule ℝ A := by
    change star ((k : Aˣ) * (x : A) * ↑(k : Aˣ)⁻¹ : A) = _
    rw [← k.2, star_mul, star_mul, star_star, show star (x : A) = x from x.2, mul_assoc]
  { toFun := fun x => ⟨(k : Aˣ) * (x : A) * ↑(k : Aˣ)⁻¹, h k x⟩
    map_add' := fun x y => Subtype.ext (by simp only [Submodule.coe_add, mul_add, add_mul])
    map_smul' := fun c x => Subtype.ext (by
      simp only [Submodule.coe_smul, mul_smul_comm, smul_mul_assoc, RingHom.id_apply])
    invFun := fun x => ⟨(k⁻¹ : Aˣ) * (x : A) * ↑(k⁻¹ : Aˣ)⁻¹, h k⁻¹ x⟩
    left_inv := fun x => Subtype.ext (by simp [mul_assoc])
    right_inv := fun x => Subtype.ext (by simp [mul_assoc]) }

variable (A) in
/-- The involution as a linear map. -/
def starMap : A →ₗ[ℝ] A where
  toFun := star
  map_add' := star_add
  map_smul' c x := by rw [star_smul, star_trivial, RingHom.id_apply]

end Algebra

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [FiniteDimensional ℝ A]

omit [CompleteSpace A] [FiniteDimensional ℝ A] in
theorem coe_act (k : unitaryUnits A) (x : selfAdjoint.submodule ℝ A) :
    (act k x : A) = conj (k : Aˣ) (x : A) := rfl

end MathlibExt.StarDecomposition
