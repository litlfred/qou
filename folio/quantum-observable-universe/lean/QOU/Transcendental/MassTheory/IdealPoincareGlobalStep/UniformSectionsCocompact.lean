/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.UniformSectionsCompact
import Mathlib.Algebra.Group.Action.Basic

/-!
# Sections of a fixed size over a set that is compact up to symmetry

`uniform_sections_of_isCompact` gives sections of one size `c` through the points of a
compact `K`. This module extends that to every point that a symmetry moves into `K`.
Suppose a group `G` acts on `E` and on `X` by continuous maps. Suppose also that `p` is
equivariant and the neighbourhoods are invariant: `g y ∈ N c (g x) ↔ y ∈ N c x`. Then the
same size `c` works at every point `e` with `g • e ∈ K` for some `g`. The section through
`e` is the section through `g • e`, moved back by `g⁻¹`.

This module is used twice:
* with `G` the group of the face pairings, for the thick part of the developed tetrahedra;
* with `G` the translations round a cusp (P3a), for the cusp regions. There `K` is a
  compact piece of finitely many prisms.

Archimedean step: T3 uniform_sections_of_cocompact

-- Ref: [ratcliffe] §8.5, §11.2; [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology

/-- **Fixed-size sections, compact up to symmetry.** Suppose `G` acts continuously on `E`
and `X`, `p` is equivariant and the neighbourhoods `N c` are invariant. Then sections of
one size `c > 0` exist through every point that `G` moves into the compact set `K`. -/
theorem uniform_sections_of_cocompact {G E X : Type*} [Group G] [MulAction G E]
    [MulAction G X] [TopologicalSpace E] [TopologicalSpace X]
    (hGE : ∀ g : G, Continuous fun e : E => g • e) (hGX : ∀ g : G, Continuous fun x : X => g • x)
    {p : E → X} (hp : IsLocalHomeomorph p) (hpeq : ∀ (g : G) e, p (g • e) = g • p e)
    (N : ℝ → X → Set X) (hmono : ∀ c c' x, 0 < c → c ≤ c' → N c x ⊆ N c' x)
    (hshrink : ∀ x, ∀ V ∈ 𝓝 x, ∃ c, 0 < c ∧ ∀ᶠ y in 𝓝 x, N c y ⊆ V)
    (hNinv : ∀ c (g : G) x y, g • y ∈ N c (g • x) ↔ y ∈ N c x)
    {K : Set E} (hK : IsCompact K) {S : Set E} (hS : ∀ e ∈ S, ∃ g : G, g • e ∈ K) :
    ∃ c, 0 < c ∧ ∀ e ∈ S, ∃ s : X → E, ContinuousOn s (N c (p e)) ∧ s (p e) = e ∧
      ∀ y ∈ N c (p e), p (s y) = y := by
  obtain ⟨c, hc, hK'⟩ := uniform_sections_of_isCompact hp N hmono hshrink hK
  refine ⟨c, hc, fun e he => ?_⟩
  obtain ⟨g, hgK⟩ := hS e he
  obtain ⟨s', hs'c, hs'e, hs'p⟩ := hK' _ hgK
  have hmaps : ∀ y ∈ N c (p e), g • y ∈ N c (p (g • e)) := fun y hy => by
    rw [hpeq]; exact (hNinv c g (p e) y).2 hy
  refine ⟨fun y => g⁻¹ • s' (g • y), ?_, ?_, fun y hy => ?_⟩
  · exact (hGE g⁻¹).comp_continuousOn (hs'c.comp (hGX g).continuousOn hmaps)
  · simp only
    rw [← hpeq, hs'e, inv_smul_smul]
  · simp only
    rw [hpeq, hs'p _ (hmaps y hy), inv_smul_smul]

end QOU.Archimedean.IdealPoincareGlobalStep
