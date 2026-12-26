import QOU.Transcendental.InformationTheory.BraidDensity.UnitaryTower.StarNuPrime

/-!
# star last

The newest generator is self-adjoint.

One step of `UnitaryTower.lean`.

Archimedean step: T3 `star_last`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (D : Data ℂ V)

variable {D}

variable (hν : ∀ a, star (D.ν a) = D.ν a)

include hν

/-- The newest generator is self-adjoint. -/
theorem star_last (n : ℕ) : star ((toAlg D (n + 2)).symm (last n)) = (toAlg D (n + 2)).symm (last n) := by
  funext c
  refine ((ContinuousLinearMap.eq_adjoint_iff _ _).2 fun v w => ?_).symm
  rw [inner_eq, inner_eq]
  show ∑ u, star (last n c v u) * w u = ∑ u, star (v u) * last n c w u
  have hs : ∀ u, star (last n c v u) = last n c (fun u => star (v u)) u := by
    intro u
    induction u using P.cases with | _ a h u =>
    induction u using P.cases with | _ b h' p =>
    by_cases hbc : b = c
    · subst hbc
      rw [last_apply, last_apply]
      simp only [star_mul', star_pow, star_sum, hν, star_ν' hν]
    · rw [last_apply_ne hbc, last_apply_ne hbc, star_zero]
  rw [sum_congr rfl fun u _ => show star (last n c v u) * w u =
    w u * last n c (fun u => star (v u)) u by rw [hs, mul_comm], sum_mul_last, sum_mul_last]
  congr 1
  exact sum_congr rfl fun p _ => mul_comm _ _

end QOU.PathTower
