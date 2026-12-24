import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower

/-!
# star E

The adjoint of a unit.

One step of `MatrixUnits.lean`.

Archimedean step: T3 `star_E`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V]

section Algebra

variable {D : Data ℂ V}

/-- The adjoint of a unit. -/
theorem star_E {n : ℕ} {c : V} (x y : P D n c) :
    star ((toAlg D n).symm (E x y)) = (toAlg D n).symm (E y x) := by
  funext d
  refine ((ContinuousLinearMap.eq_adjoint_iff _ _).2 fun v w => ?_).symm
  rw [inner_eq, inner_eq]
  show ∑ u, star (E y x d v u) * w u = ∑ u, star (v u) * E x y d w u
  by_cases hd : d = c
  · subst hd
    rw [E_self, E_self, sum_eq_single y, sum_eq_single x]
    · simp only [Pi.smul_apply, sg_self, smul_eq_mul, mul_one]
    · intro u _ hu; rw [Pi.smul_apply, sg_ne hu]; simp
    · simp
    · intro u _ hu; rw [Pi.smul_apply, sg_ne hu]; simp
    · simp
  · rw [E_ne hd, E_ne hd]; simp

end Algebra

end QOU.PathTower
