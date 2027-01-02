import MathlibExt.StableGLBaseChange

/-!
# Naturality of the levels of the stable general linear group

For a ring map `ψ : R → S` the inclusion of `N` coordinates into the stable space and the action of
the level `N` on `N`-vectors commute with `ψ`.
-/

set_option autoImplicit false

namespace KTheory

variable {R S : Type*} [Ring R] [Ring S] (ψ : R →+* S)

/-- The inclusion of the first `N` coordinates commutes with a change of rings. -/
theorem levelIncl_map (N : ℕ) (v : Fin N → R) : levelIncl S N (ψ ∘ v) = mapVec ψ (levelIncl R N v) := by
  refine Finsupp.ext fun k => ?_
  rw [mapVec_apply, levelIncl, levelIncl, LinearMap.sum_apply, LinearMap.sum_apply, Finsupp.finset_sum_apply, Finsupp.finset_sum_apply,
    map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  change Finsupp.single (i : ℕ) (ψ (v i)) k = ψ (Finsupp.single (i : ℕ) (v i) k)
  rw [Finsupp.single_apply, Finsupp.single_apply, apply_ite ψ, map_zero]

/-- The action of a level of `GL` on vectors commutes with a change of rings. -/
theorem levelGLEquiv_map (N : ℕ) (g : levelGL R N) (v : Fin N → R) :
    (levelGLEquiv S N (levelGLMap ψ N g)).val (ψ ∘ v) = ψ ∘ (levelGLEquiv R N g).val v := by
  funext i
  refine (levelGLEquiv_apply (levelGLMap ψ N g) (ψ ∘ v) i).trans ?_
  rw [levelIncl_map, levelGLMap_apply]
  rfl

end KTheory
