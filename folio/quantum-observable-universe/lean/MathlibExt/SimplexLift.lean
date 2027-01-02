import QOU.Transcendental.MathlibExt.GromovSeminorm
import MathlibExt.LinearSimplices

/-!
# Lifting singular simplices along a covering

A singular simplex lifts along a surjective covering (`exists_lift`), and two lifts that agree at
one point are equal (`lift_unique`).

**Why.** The simplex is contractible and locally path connected, so the lifting criterion applies.
-/

set_option autoImplicit false

namespace MathlibExt.LinearSimplices

open Set

/-- The simplex is contractible. -/
instance (p : ℕ) : ContractibleSpace (Δ p) :=
  inferInstanceAs (ContractibleSpace (SimplexCategory.mk p).toTopObj)

/-- The simplex is locally path connected. -/
instance (p : ℕ) : LocallyPathConnectedSpace (Δ p) :=
  inferInstanceAs (LocallyPathConnectedSpace (SimplexCategory.mk p).toTopObj)

variable {Y M : Type*} [TopologicalSpace Y] [TopologicalSpace M]

/-- A singular simplex lifts along a surjective covering. -/
theorem exists_lift {p : C(Y, M)} (hp : IsCoveringMap p) (hs : Function.Surjective p) {n : ℕ}
    (σ : C(Δ n, M)) : ∃ τ : C(Δ n, Y), p.comp τ = σ := by
  obtain ⟨y, hy⟩ := hs (σ (vert n 0))
  obtain ⟨F, ⟨_, hF⟩, _⟩ := hp.existsUnique_continuousMap_lifts σ (vert n 0) y hy
  exact ⟨F, ContinuousMap.ext fun a => congrFun hF a⟩

/-- Two lifts that agree at a point are equal. -/
theorem lift_unique {p : C(Y, M)} (hp : IsCoveringMap p) {n : ℕ} {τ τ' : C(Δ n, Y)}
    (h : p.comp τ = p.comp τ') {t : Δ n} (ht : τ t = τ' t) : τ = τ' :=
  ContinuousMap.ext fun a => congrFun (hp.eq_of_comp_eq τ.continuous τ'.continuous
    (funext fun a => DFunLike.congr_fun h a) t ht) a

end MathlibExt.LinearSimplices
