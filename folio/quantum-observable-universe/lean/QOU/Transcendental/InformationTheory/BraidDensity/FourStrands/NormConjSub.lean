import QOU.Transcendental.InformationTheory.BraidDensity.FullTwist
import QOU.Transcendental.InformationTheory.BraidDensity.MatrixUnits

/-!
# norm conj sub

One step of `FourStrands.lean`.

Archimedean step: T3 `norm_conj_sub`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section General

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

theorem norm_conj_sub {n : ℕ} (h y : unitary (Lev B.toData n)) (μ : ℂ) :
    ‖((h * y * h⁻¹ : unitary (Lev B.toData n)) : Lev B.toData n) - μ • 1‖ =
      ‖(y : Lev B.toData n) - μ • 1‖ := by
  have h1 : (h : Lev B.toData n) * ((h⁻¹ : unitary (Lev B.toData n)) : Lev B.toData n) = 1 :=
    unitary.mul_star_self_of_mem h.2
  have e : ((h * y * h⁻¹ : unitary (Lev B.toData n)) : Lev B.toData n) - μ • 1 =
      h * ((y : Lev B.toData n) - μ • 1) * ((h⁻¹ : unitary (Lev B.toData n)) : Lev B.toData n) := by
    rw [mul_sub, sub_mul, mul_smul_comm, mul_one, smul_mul_assoc, h1]; rfl
  rw [e, CStarRing.norm_mul_coe_unitary, CStarRing.norm_coe_unitary_mul]

end General

end QOU.PathTower
