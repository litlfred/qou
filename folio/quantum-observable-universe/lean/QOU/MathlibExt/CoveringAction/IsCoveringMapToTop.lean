import QOU.Transcendental.MathlibExt.CoveringAction.ContinuousConstSMulRealization

/-!
# CoveringAction: `isCoveringMap_toTop`

* `isCoveringMap_toTop`: **The realization of a simplicial covering is a covering map.**
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

namespace SSet

open TopCat

variable {G : Type v} [Group G] {E K : SSet.{u}} {D : Type u} (ρ : G →* End E)

variable {ρ} {p : E ⟶ K}

/-- **The realization of a simplicial covering is a covering map.** -/
theorem isCoveringMap_toTop (surj : ∀ n, Function.Surjective (p.app (op ⦋n⦌)))
    (orb : ∀ n (x y : E _⦋n⦌), p.app _ x = p.app _ y ↔ ∃ g, (ρ g).asHom.app _ x = y)
    (l : E ⟶ indiscrete D) (σ : G → D → D) (hσ : ∀ g, g ≠ 1 → ∀ d, σ g d ≠ d)
    (hl : ∀ g, (ρ g).asHom ≫ l = l ≫ indiscrete.map (σ g)) : IsCoveringMap (toTop.map p) := by
  letI := realizationAction ρ
  haveI := continuousConstSMul_realization ρ
  exact IsCoveringMap.of_mulAction (G := G) (isQuotientMap_toTop_map surj)
    (toTop_map_eq_iff surj orb) (exists_isOpen_label l σ hσ hl)

end SSet
