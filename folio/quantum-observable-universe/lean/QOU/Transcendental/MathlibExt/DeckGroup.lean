import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Homotopy.Lifting

set_option autoImplicit false

/-!
# Simply connected coverings of a space have the same deck group

Archimedean step: T3 `exists_action`

If the fibres of a covering of `X` by a simply connected space `E` are the orbits of a free action of a group `G`, then the
fibres of every covering of `X` by a simply connected space `Y` are the orbits of a free action of `G` on `Y`.

**Why.** Each covering lifts through the other one, and the two lifts are inverse to each other because lifts are
unique. They carry the action over.
-/

namespace MathlibExt.DeckGroup

variable {G E X Y : Type*} [Group G] [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace Y] [MulAction G E]
  [ContinuousConstSMul G E]

/-- **Simply connected coverings have the same deck group.** Let `P : E → X` and `q : Y → X` be coverings with `E` and
`Y` simply connected and locally path connected. If the fibres of `P` are the orbits of a free action of a group `G`,
then the fibres of `q` are the orbits of a free action of `G` on `Y` by homeomorphisms. -/
theorem exists_action [SimplyConnectedSpace E] [LocallyPathConnectedSpace E] [SimplyConnectedSpace Y]
    [LocallyPathConnectedSpace Y] {P : E → X} (hP : IsCoveringMap P) {q : Y → X} (hq : IsCoveringMap q)
    (hPs : Function.Surjective P) (hfib : ∀ e e', P e = P e' ↔ ∃ g : G, g • e = e')
    (hfree : ∀ (g : G) (e : E), g • e = e → g = 1) :
    ∃ a : G → Y → Y, (∀ g, Continuous (a g)) ∧ (∀ y, a 1 y = y) ∧ (∀ g h y, a (g * h) y = a g (a h y)) ∧
      (∀ g y, q (a g y) = q y) ∧ (∀ y y', q y = q y' → ∃ g, a g y = y') ∧ ∀ g y, a g y = y → g = 1 := by
  obtain ⟨y₀⟩ : Nonempty Y := inferInstance
  obtain ⟨e₀, he₀⟩ := hPs (q y₀)
  obtain ⟨Φ, ⟨hΦ0, hΦ⟩, -⟩ := hP.existsUnique_continuousMap_lifts ⟨q, hq.continuous⟩ y₀ e₀ he₀
  obtain ⟨Ψ, ⟨hΨ0, hΨ⟩, -⟩ := hq.existsUnique_continuousMap_lifts ⟨P, hP.continuous⟩ e₀ y₀ he₀.symm
  have hΦ' : ∀ y, P (Φ y) = q y := fun y => congrFun hΦ y
  have hΨ' : ∀ e, q (Ψ e) = P e := fun e => congrFun hΨ e
  have h1 : ∀ y, Ψ (Φ y) = y := congrFun (hq.eq_of_comp_eq (Ψ.continuous.comp Φ.continuous) continuous_id
    (funext fun y => by change q (Ψ (Φ y)) = q y; rw [hΨ', hΦ']) y₀ (by rw [← hΦ0] at hΨ0; exact hΨ0))
  have h2 : ∀ e, Φ (Ψ e) = e := congrFun (hP.eq_of_comp_eq (Φ.continuous.comp Ψ.continuous) continuous_id
    (funext fun e => by change P (Φ (Ψ e)) = P e; rw [hΦ', hΨ']) e₀ (by rw [← hΨ0] at hΦ0; exact hΦ0))
  refine ⟨fun g y => Ψ (g • Φ y), fun g => Ψ.continuous.comp (Φ.continuous.const_smul g), fun y => ?_, fun g h y => ?_,
    fun g y => ?_, fun y y' h => ?_, fun g y h => ?_⟩
  · change Ψ ((1 : G) • Φ y) = y
    rw [one_smul, h1]
  · change Ψ ((g * h) • Φ y) = Ψ (g • Φ (Ψ (h • Φ y)))
    rw [h2, mul_smul]
  · change q (Ψ (g • Φ y)) = q y
    rw [hΨ', ← hΦ' y]
    exact ((hfib _ _).2 ⟨g, rfl⟩).symm
  · obtain ⟨g, hg⟩ := (hfib (Φ y) (Φ y')).1 (by rw [hΦ', hΦ', h])
    exact ⟨g, by change Ψ (g • Φ y) = y'; rw [hg, h1]⟩
  · refine hfree g (Φ y) ?_
    change Ψ (g • Φ y) = y at h
    rw [← h2 (g • Φ y), h]

end MathlibExt.DeckGroup
