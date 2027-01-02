import QOU.Transcendental.MathlibExt.CompactSurface.FunctionField.ExistsOnePole

/-!
# The field of meromorphic functions is finite over `ℂ(x)`

`exists_one_pole`: at every point there is a function with a pole there and no other pole.
`exists_functionField`: the field of meromorphic functions on a compact Riemann surface is a finite
separable extension of `ℂ(x)`.

Archimedean step: T3 exists_functionField
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
variable (X) in
/-- **The meromorphic functions on a compact Riemann surface are a function field**: a finite
separable extension of `ℂ(x)`. -/
theorem exists_functionField : ∃ (_ : Algebra ℂ[X] (Mero X)) (_ : Algebra (RatFunc ℂ) (Mero X))
    (_ : IsScalarTower ℂ[X] (RatFunc ℂ) (Mero X)) (_ : IsScalarTower ℂ ℂ[X] (Mero X))
    (_ : IsScalarTower ℂ (RatFunc ℂ) (Mero X)) (_ : FiniteDimensional (RatFunc ℂ) (Mero X)),
    Algebra.IsSeparable (RatFunc ℂ) (Mero X) := by
  obtain ⟨P⟩ := (inferInstance : Nonempty X)
  obtain ⟨d, f, hd, hf, ho⟩ := exists_one_pole P
  have ht : Transcendental ℂ f := transcendental_of_pole (x := P) (by omega)
  obtain ⟨i1, i2, i3, i4, i5, hX⟩ := exists_coordinate ht
  have hae : ∀ p : ℂ[X], algebraMap ℂ[X] (Mero X) p = aeval f p := fun p => by
    rw [← hX, aeval_algebraMap_apply, aeval_X_left_apply]
  have hnot : ∀ w : Fin (d + 1) → Mero X, ¬LinearIndependent (RatFunc ℂ) w := by
    intro w hw
    refine no_succ hd hf ht w fun p hp l => ?_
    have := (Fintype.linearIndependent_iff.1 hw) (fun l => algebraMap ℂ[X] (RatFunc ℂ) (p l))
      (by simpa only [Algebra.smul_def, ← IsScalarTower.algebraMap_apply, hae] using hp) l
    exact (map_eq_zero_iff _ (IsFractionRing.injective ℂ[X] (RatFunc ℂ))).1 this
  have hrank : Module.rank (RatFunc ℂ) (Mero X) ≤ d := by
    refine rank_le fun s hs => ?_
    by_contra hc
    push_neg at hc
    have hc' : Fintype.card (Fin (d + 1)) ≤ Fintype.card s := by
      rw [Fintype.card_fin, Fintype.card_coe]; omega
    obtain ⟨e⟩ : Nonempty (Fin (d + 1) ↪ s) := Function.Embedding.nonempty_of_card_le hc'
    exact hnot (fun i => (e i : Mero X)) (hs.comp e e.injective)
  haveI : FiniteDimensional (RatFunc ℂ) (Mero X) :=
    Module.rank_lt_aleph0_iff.1 (hrank.trans_lt Cardinal.natCast_lt_aleph0)
  haveI : CharZero (RatFunc ℂ) :=
    charZero_of_injective_algebraMap (algebraMap ℂ (RatFunc ℂ)).injective
  exact ⟨i1, i2, i3, i4, i5, inferInstance, inferInstance⟩

end CompactSurface
