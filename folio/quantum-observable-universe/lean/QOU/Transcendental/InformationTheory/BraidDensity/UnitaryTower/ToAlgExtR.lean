import QOU.Transcendental.InformationTheory.BraidDensity.UnitaryTower.InnerEq

/-!
# toAlg extR

One step of `UnitaryTower.lean`.

Archimedean step: T3 `toAlg_extR`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (D : Data ℂ V)

variable {D}

/-- The inclusion of a level in the next one, as a star homomorphism. -/
noncomputable def extR (n : ℕ) : Lev D n →⋆ₐ[ℂ] Lev D (n + 1) :=
  { ((toAlg D (n + 1)).symm.toAlgHom.comp (ext n)).comp (toAlg D n).toAlgHom with
    map_star' := fun f => by
      funext c
      refine (ContinuousLinearMap.eq_adjoint_iff _ _).2 fun v w => ?_
      rw [inner_eq, inner_eq, sum_st, sum_st]
      refine sum_congr rfl fun a _ => ?_
      have h := (ContinuousLinearMap.adjoint_inner_left (f a)
        (WithLp.toLp 2 fun p => w (st D a.2 p) : EuclideanSpace ℂ (P D n a))
          (WithLp.toLp 2 fun p => v (st D a.2 p)))
      rw [inner_eq, inner_eq] at h
      exact h }

theorem toAlg_extR (n : ℕ) (f : Lev D n) : toAlg D (n + 1) (extR n f) = ext n (toAlg D n f) := rfl

end QOU.PathTower
