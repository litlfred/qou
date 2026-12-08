import QOU.Transcendental.MassTheory.KZMonodromyTower.GenEqKzHeckeC

/-!
# `KZMonodromyTower`, step 3 of 5: `map_smul'`

Split from `QOU.Transcendental.MassTheory.KZMonodromyTower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZMonodromyTower.lean`.

Archimedean step: T1 map_smul'
-/

namespace QOU.Mass.KZGeom
open QOU.Mass.KohnoAssembly _root_.KZHolonomy QOU.MathlibExt.Braid
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl
open Complex
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
namespace KZMonodromyTower
variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A} {q : Rˣ} {B : Type*} [Ring B] {ε : A →+* B} {χ : R →+* ℂ}
variable {κ c : ℂ} {φ : ∀ m : ℕ, A →+* Mat m} {U : ∀ m : ℕ, Fin m → ℝ → Mat m}

theorem map_smul' [h : KZMonodromyTower T q ε χ κ c φ U] (m : ℕ) (r : R) (a : A) :
    φ m (r • a) = χ r • φ m a := by
  rw [Algebra.smul_def, map_mul, h.scalar, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]

end KZMonodromyTower
end QOU.Mass.KZGeom
