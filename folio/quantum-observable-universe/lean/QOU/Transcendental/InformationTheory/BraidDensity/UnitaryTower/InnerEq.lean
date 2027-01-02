import QOU.Transcendental.SolovayKitaev.TangentComplex
import HeckeTemperleyLieb.PathTowerInduction
import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.CStarAlgebra.ContinuousLinearMap
import Mathlib.Analysis.CStarAlgebra.Spectrum

/-!
# inner eq

One step of `UnitaryTower.lean`.

Archimedean step: T3 `inner_eq`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (D : Data ℂ V)

/-- Level `n` as a C*-algebra: one full operator algebra for each end vertex. -/
def Lev (n : ℕ) := ∀ c, EuclideanSpace ℂ (P D n c) →L[ℂ] EuclideanSpace ℂ (P D n c)

noncomputable instance cstar (n : ℕ) : CStarAlgebra (Lev D n) :=
  inferInstanceAs (CStarAlgebra (∀ c, EuclideanSpace ℂ (P D n c) →L[ℂ] EuclideanSpace ℂ (P D n c)))

set_option synthInstance.maxHeartbeats 200000 in
instance finC (n : ℕ) : FiniteDimensional ℂ (Lev D n) :=
  inferInstanceAs (FiniteDimensional ℂ
    (∀ c, EuclideanSpace ℂ (P D n c) →L[ℂ] EuclideanSpace ℂ (P D n c)))

instance finR (n : ℕ) : FiniteDimensional ℝ (Lev D n) := Module.Finite.trans ℂ (Lev D n)

/-- Level `n` with and without its norm. -/
noncomputable def toAlg (n : ℕ) : Lev D n ≃ₐ[ℂ] Alg D n where
  toFun f c := (WithLp.linearEquiv 2 ℂ (P D n c → ℂ)).toLinearMap ∘ₗ (f c).toLinearMap ∘ₗ
    (WithLp.linearEquiv 2 ℂ (P D n c → ℂ)).symm.toLinearMap
  invFun g c := LinearMap.toContinuousLinearMap (E := EuclideanSpace ℂ (P D n c))
    ((WithLp.linearEquiv 2 ℂ (P D n c → ℂ)).symm.toLinearMap ∘ₗ g c ∘ₗ
      (WithLp.linearEquiv 2 ℂ (P D n c → ℂ)).toLinearMap)
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

variable {D}

theorem inner_eq {ι : Type*} [Fintype ι] (v w : EuclideanSpace ℂ ι) :
    inner ℂ v w = ∑ i, star (v i) * w i := by
  rw [PiLp.inner_apply]; exact sum_congr rfl fun i _ => by simp [mul_comm]

end QOU.PathTower
