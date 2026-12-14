import QOU.Transcendental.MassTheory.KZMonodromyTower.MapSmulPrime

/-!
# `KZMonodromyTower`, step 4 of 5: `χ_q_inv`

Split from `QOU.Transcendental.MassTheory.KZMonodromyTower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KZMonodromyTower.lean`.

Archimedean step: T1 χ_q_inv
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

theorem χ_q_inv [h : KZMonodromyTower T q ε χ κ c φ U] : χ ((q⁻¹ : Rˣ) : R) = (qC κ)⁻¹ := by
  have h1 : χ (q : R) * χ ((q⁻¹ : Rˣ) : R) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  rw [h.χ_q] at h1
  exact eq_inv_of_mul_eq_one_right h1

end KZMonodromyTower
end QOU.Mass.KZGeom
