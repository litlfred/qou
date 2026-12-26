import Mathlib.Algebra.DualNumber
import Mathlib.Tactic.LinearCombination

/-!
# Logarithmic derivatives over the dual numbers

* `dualUnit u s`: the unit `u + s ε` of the dual numbers;
* `unitBase`, `dlog`: the value of a unit at `ε = 0` and its logarithmic derivative, a homomorphism.
-/

set_option autoImplicit false

namespace OneLoopTorsion

variable {A : Type*} [CommRing A]

open DualNumber

/-- The unit `u + s ε`. -/
def dualUnit (u : Aˣ) (s : A) : A[ε]ˣ where
  val := TrivSqZeroExt.inl ↑u + TrivSqZeroExt.inr s
  inv := TrivSqZeroExt.inl ↑u⁻¹ + TrivSqZeroExt.inr (-(↑u⁻¹ * ↑u⁻¹ * s))
  val_inv := by
    ext
    · simp
    · simp only [TrivSqZeroExt.snd_mul, TrivSqZeroExt.fst_add, TrivSqZeroExt.snd_add,
        TrivSqZeroExt.fst_inl, TrivSqZeroExt.snd_inl, TrivSqZeroExt.fst_inr, TrivSqZeroExt.snd_inr,
        add_zero, zero_add, smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op,
        TrivSqZeroExt.snd_one]
      linear_combination (-(↑u⁻¹ * s : A)) * Units.mul_inv u
  inv_val := by
    ext
    · simp
    · simp only [TrivSqZeroExt.snd_mul, TrivSqZeroExt.fst_add, TrivSqZeroExt.snd_add,
        TrivSqZeroExt.fst_inl, TrivSqZeroExt.snd_inl, TrivSqZeroExt.fst_inr, TrivSqZeroExt.snd_inr,
        add_zero, zero_add, smul_eq_mul, MulOpposite.smul_eq_mul_unop, MulOpposite.unop_op,
        TrivSqZeroExt.snd_one]
      linear_combination (-(↑u⁻¹ * s : A)) * Units.mul_inv u

theorem dualUnit_fst (u : Aˣ) (s : A) : ((dualUnit u s : A[ε]ˣ) : A[ε]).fst = u := by
  simp [dualUnit]
theorem dualUnit_snd (u : Aˣ) (s : A) : ((dualUnit u s : A[ε]ˣ) : A[ε]).snd = s := by
  simp [dualUnit]

/-- The value of a unit at `ε = 0`. -/
def unitBase : A[ε]ˣ →* Aˣ := Units.map (TrivSqZeroExt.fstHom A A A : A[ε] →* A)

theorem unitBase_val (u : A[ε]ˣ) : ((unitBase u : Aˣ) : A) = (u : A[ε]).fst := rfl

/-- **The logarithmic derivative** of a unit of the dual numbers. -/
def dlog : A[ε]ˣ →* Multiplicative A where
  toFun u := Multiplicative.ofAdd ((u : A[ε]).snd * ↑(unitBase u)⁻¹)
  map_one' := by simp
  map_mul' u v := by
    refine Eq.trans (congrArg Multiplicative.ofAdd ?_) (ofAdd_add _ _)
    rw [map_mul]
    have hu : (u : A[ε]).fst * ↑(unitBase u)⁻¹ = 1 := Units.mul_inv (unitBase u)
    have hv : (v : A[ε]).fst * ↑(unitBase v)⁻¹ = 1 := Units.mul_inv (unitBase v)
    simp only [Units.val_mul, TrivSqZeroExt.snd_mul, smul_eq_mul, MulOpposite.smul_eq_mul_unop,
      MulOpposite.unop_op, mul_inv]
    linear_combination ((v : A[ε]).snd * ↑(unitBase v)⁻¹) * hu + ((u : A[ε]).snd * ↑(unitBase u)⁻¹) * hv

theorem toAdd_dlog (u : A[ε]ˣ) : (dlog u).toAdd = (u : A[ε]).snd * ↑(unitBase u)⁻¹ := rfl

theorem toAdd_dlog_zpow (u : A[ε]ˣ) (k : ℤ) : (dlog (u ^ k)).toAdd = k * (dlog u).toAdd := by
  rw [map_zpow, toAdd_zpow, zsmul_eq_mul]

theorem toAdd_dlog_prod {ι : Type*} (s : Finset ι) (u : ι → A[ε]ˣ) :
    (dlog (∏ i ∈ s, u i)).toAdd = ∑ i ∈ s, (dlog (u i)).toAdd := by
  rw [map_prod, toAdd_prod]

theorem unitBase_dualUnit (u : Aˣ) (s : A) : unitBase (dualUnit u s) = u :=
  Units.ext (dualUnit_fst u s)

theorem toAdd_dlog_dualUnit (u : Aˣ) (s : A) : (dlog (dualUnit u s)).toAdd = s * ↑u⁻¹ := by
  rw [toAdd_dlog, unitBase_dualUnit, dualUnit_snd]

end OneLoopTorsion
