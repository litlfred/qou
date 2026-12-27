import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.ExistsEndMem
import QOU.Transcendental.MathlibExt.CuspSmearing.Horo

/-!
# Each ideal vertex of a tetrahedron goes to one cusp

Let `M` be glued from ideal tetrahedra, and let `Y → M` be a map such that the points of `Y` over the outside
of a compact set lie in disjoint horoballs. Let `s` lift a tetrahedron to `Y`. Then `s` takes the end of the
tetrahedron at the vertex `v` into the horoballs of one cusp `c v`, to any depth.

**Why.** This is `exists_end_mem` for the horoballs of each depth. The cusp does not depend on the depth, because horoballs of
different cusps are disjoint.

Archimedean step: T3 exists_end
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TopologicalGluing

open Set QOU.Core.IdealGluingCombinatorics MathlibExt.CuspChains

/-- **The end of a lifted tetrahedron at an ideal vertex goes deep into the horoballs of one cusp.** -/
theorem exists_end {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y] [MulAction Γ Y] {β : S → Y → ℝ}
    (H : Horo Γ β) {n : ℕ} {G : Gluing n} (hG : G.WellFormed) {p : Y → GluedSimplices G}
    {K : ℝ → Set (GluedSimplices G)} (hK : ∀ r, IsCompact (K r)) (hpK : ∀ r y, p y ∉ K r → ∃ c, β c y < -r)
    {i : Fin n} {s : IdealSimplex → Y} (hs : Continuous s) (hps : ∀ x, p (s x) = Quot.mk _ (i, x)) :
    ∃ c : Fin 4 → S, ∀ r : ℝ, ∃ e > 0, ∀ v (x : IdealSimplex), 1 - e < x.1 v → β (c v) (s x) < -r := by
  have key := fun r : ℝ => exists_end_mem (B := fun c => {y | β c y < -max r 0})
    (fun c => isOpen_lt (LipschitzWith.of_le_add fun y y' => H.lip c y y').continuous continuous_const)
    (fun {c c' y} h h' => H.disj c c' y (lt_of_lt_of_le h (neg_nonpos.2 (le_max_right _ _)))
      (lt_of_lt_of_le h' (neg_nonpos.2 (le_max_right _ _)))) hG (hK (max r 0)) (hpK (max r 0)) hs hps
  choose c e he h using key
  refine ⟨c 0, fun r => ⟨e r, he r, fun v x hx => ?_⟩⟩
  -- the cusp does not depend on the depth
  obtain ⟨z, hz⟩ := (h r v).2 (min (e r) (e 0)) (lt_min (he r) (he 0))
  have h1 : β (c r v) (s z) < -max r 0 := (h r v).1 z (by have := min_le_left (e r) (e 0); linarith)
  have h2 : β (c 0 v) (s z) < -max 0 0 := (h 0 v).1 z (by have := min_le_right (e r) (e 0); linarith)
  have hc : c r v = c 0 v := H.disj _ _ _ (lt_of_lt_of_le h1 (neg_nonpos.2 (le_max_right _ _))) (by simpa using h2)
  rw [← hc]
  exact lt_of_lt_of_le ((h r v).1 x hx) (neg_le_neg (le_max_left _ _))

end QOU.HyperbolicVolume.TopologicalGluing
