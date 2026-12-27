import QOU.Transcendental.MathlibExt.QAlien.Defs
import QOU.Transcendental.MathlibExt.QAlien.Solve


/-!
# The summation depends meromorphically on the direction: `w_deg`

A step of `ExistsJoint`.

Archimedean step: T1 w_deg
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Filter Topology Slopes

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [FiniteDimensional ℂ E]

/-- The operators that lower the slope by `δ`. -/
def degSub (σ : Slopes ℂ E) (δ : ℤ) : Submodule ℂ (E →L[ℂ] E) where
  carrier := {X | deg σ σ δ X = X}
  add_mem' {X Y} h k := by
    change deg σ σ δ (X + Y) = X + Y
    conv_rhs => rw [← show deg σ σ δ X = X from h, ← show deg σ σ δ Y = Y from k]
    refine ext_blk σ σ fun μ ν x => ?_
    simp only [blk_deg, ContinuousLinearMap.add_apply, map_add]
    split_ifs <;> simp
  zero_mem' := ext_blk σ σ fun μ ν x => by simp [blk_deg]
  smul_mem' a X h := by
    change deg σ σ δ (a • X) = a • X
    conv_rhs => rw [← show deg σ σ δ X = X from h]
    refine ext_blk σ σ fun μ ν x => ?_
    simp only [blk_deg, ContinuousLinearMap.smul_apply, map_smul]
    split_ifs <;> simp

/-- The projection to the operators that lower the slope by `δ`. -/
noncomputable def degL (σ : Slopes ℂ E) (δ : ℤ) : (E →L[ℂ] E) →L[ℂ] degSub σ δ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun X => ⟨deg σ σ δ X, deg_deg δ X⟩
      map_add' := fun X Y => Subtype.ext (ext_blk σ σ fun μ ν x => by
        simp only [blk_deg, ContinuousLinearMap.add_apply, map_add, Submodule.coe_add]
        split_ifs <;> simp)
      map_smul' := fun a X => Subtype.ext (ext_blk σ σ fun μ ν x => by
        simp only [blk_deg, ContinuousLinearMap.smul_apply, map_smul, Submodule.coe_smul,
          RingHom.id_apply]
        split_ifs <;> simp) }

/-- Conjugation by an operator which preserves the slopes. -/
noncomputable def conjDeg (σ : Slopes ℂ E) (δ : ℤ) (G G' : E →L[ℂ] E)
    (hG : ∀ μ x, σ.P μ (G x) = G (σ.P μ x)) (hG' : ∀ μ x, σ.P μ (G' x) = G' (σ.P μ x)) :
    degSub σ δ →L[ℂ] degSub σ δ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun X => ⟨G * X.1 * G', by
        change deg σ σ δ (G * X.1 * G') = G * X.1 * G'
        have hX : deg σ σ δ X.1 = X.1 := X.2
        refine ext_blk σ σ fun μ ν x => ?_
        rw [blk_deg]
        split_ifs with h
        · rfl
        · simp only [ContinuousLinearMap.mul_apply]
          rw [hG, ← hG', ← hX, blk_deg, if_neg h, map_zero]⟩
      map_add' := fun X Y => Subtype.ext (by simp only [Submodule.coe_add, mul_add, add_mul])
      map_smul' := fun a X => Subtype.ext (by
        simp only [Submodule.coe_smul, RingHom.id_apply, mul_smul_comm, smul_mul_assoc]) }

omit [FiniteDimensional ℂ E] in
/-- An operator which lowers the slope by `δ` commutes with `c^μ` up to `c^δ`. -/
theorem w_deg (σ : Slopes ℂ E) {δ : ℤ} {X : E →L[ℂ] E} (hX : deg σ σ δ X = X) {c : ℂ}
    (hc : c ≠ 0) : X * σ.w c = c ^ δ • (σ.w c * X) := by
  rw [← hX]
  refine ext_blk σ σ fun μ ν x => ?_
  simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.smul_apply, map_smul, P_dg, dg_P,
    blk_deg]
  split_ifs with h
  · rw [h, smul_smul, add_comm μ, zpow_add₀ hc]
  · simp

end MathlibExt.QAlien
