import QOU.Transcendental.InformationTheory.BraidDensity.MatrixUnits
import QOU.Transcendental.InformationTheory.BraidDensity.ThreeStrands
import QOU.Transcendental.SolovayKitaev.TangentExp
import QOU.Transcendental.SolovayKitaev.Brackets

/-!
# mem SU

One step of `SpecialUnitary.lean`.

Archimedean step: T3 `mem_SU`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- The unitaries with determinant one in every block. -/
noncomputable def SU (n : ℕ) : Subgroup (unitary (Lev B.toData n)) where
  carrier := {g | ∀ c, LinearMap.det (toAlg B.toData n g c) = 1}
  one_mem' c := by
    show LinearMap.det (toAlg B.toData n 1 c) = 1
    rw [map_one]; exact LinearMap.det_id
  mul_mem' {g h} hg hh c := by
    show LinearMap.det (toAlg B.toData n (g * h : Lev B.toData n) c) = 1
    rw [map_mul, Pi.mul_apply, map_mul, hg c, hh c, mul_one]
  inv_mem' {g} hg c := by
    have h1 : LinearMap.det (toAlg B.toData n ((g⁻¹ : unitary (Lev B.toData n)) : Lev B.toData n) c) *
        LinearMap.det (toAlg B.toData n g c) = 1 := by
      rw [← map_mul, ← Pi.mul_apply, ← map_mul]
      have : ((g⁻¹ : unitary (Lev B.toData n)) : Lev B.toData n) * g = 1 :=
        Unitary.star_mul_self_of_mem g.2
      rw [this, map_one]; exact LinearMap.det_id
    rwa [hg c, mul_one] at h1

theorem mem_SU {n : ℕ} {g : unitary (Lev B.toData n)} :
    g ∈ SU B n ↔ ∀ c, LinearMap.det (toAlg B.toData n g c) = 1 := Iff.rfl

end QOU.PathTower
