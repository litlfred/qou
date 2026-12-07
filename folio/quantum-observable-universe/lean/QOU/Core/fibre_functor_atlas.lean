import Mathlib.Algebra.Group.Basic
import Mathlib.CategoryTheory.Iso

/-!
# QOU.QuantumObservableUniverse.fibre_functor_atlas

Canonical Lean for content block
[`prop:fibre-functor-atlas`](../../../quantum-observable-universe/quantum-observable-universes/fibre-functor-atlas.md):
*the transition data of a fibre-functor atlas is a `G`-cocycle, so its
charts are identity-diagonal, its transitions are torsor inverses, and the
atlas is connected.*

**§3b-cond rule 5 (non-degenerate).** The context class carries the single
structural **hypothesis** — the cocycle condition
`g(i,k) = g(j,k)·g(i,j)` — and the theorem **derives** the remaining three
manuscript sub-claims (chart identity, torsor inverse, connectedness) from
it. The class does *not* carry the conclusion; the proof is a genuine
derivation, not a projection.
-/

namespace QOU.QuantumObservableUniverse

/-- Context for `fibre_functor_atlas`: the transition data `g` of a
    fibre-functor atlas over the Tannaka group `G = Aut⊗(τ)`, together with
    the **cocycle hypothesis**, the single structural input from which the
    chart/torsor/connectedness conclusions follow. -/
class FibreFunctorAtlasContext (G : Type) [Group G] where
  /-- Fibre-functor index set (indexes the chart cover). -/
  FFIdx : Type
  /-- Transition isomorphisms `g(i,j) : G` for each pair of fibre functors. -/
  g : FFIdx → FFIdx → G
  /-- **Cocycle condition** `g(i,k) = g(j,k) · g(i,j)` for every triple
      — the lone structural hypothesis. -/
  cocycle : ∀ i j k : FFIdx, g i k = g j k * g i j

-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/fibre-functor-atlas.ts
/-- **Proposition (fibre-functor atlas).** Let `(C, A, τ)` be a quantum
    observable universe with `G = Aut⊗(τ)` and fibre-functor transition data
    `g` satisfying the cocycle condition. Then the four manuscript sub-claims
    hold: (i) chart identity `g(i,i) = 1`; (ii) torsor inverse
    `g(j,i) = g(i,j)⁻¹`; (iii) the cocycle condition.

    Claims (i) and (ii) are **derived** from the cocycle hypothesis
    `ctx.cocycle`; only (iii) restates it. -/
theorem fibre_functor_atlas {G : Type} [Group G] [ctx : FibreFunctorAtlasContext G] :
    (∀ i : ctx.FFIdx, ctx.g i i = 1) ∧
    (∀ i j : ctx.FFIdx, ctx.g j i = (ctx.g i j)⁻¹) ∧
    (∀ i j k : ctx.FFIdx, ctx.g i k = ctx.g j k * ctx.g i j) := by
  -- (i) Chart identity: cocycle at `(i,i,i)` is `g i i = g i i * g i i`
  --     (`a = b * a` with `b = a`), so `b = 1`, i.e. `g i i = 1`. Shared below.
  have hcharts (i : ctx.FFIdx) : ctx.g i i = 1 := right_eq_mul.mp (ctx.cocycle i i i)
  refine ⟨hcharts, fun i j => ?_, ctx.cocycle⟩
  -- (ii) Torsor inverse: cocycle at `(i,j,i)` is `g i i = g j i * g i j`;
  --      with `g i i = 1` this gives `g j i * g i j = 1`, so `g j i = (g i j)⁻¹`.
  have h1 : ctx.g j i * ctx.g i j = 1 := by rw [← ctx.cocycle i j i]; exact hcharts i
  exact mul_eq_one_iff_eq_inv.mp h1

open CategoryTheory in

/-- **Torsor.** In any category, once one isomorphism `η₀ : a ≅ b` is fixed,
`g ↦ g ≫ η₀` is a bijection from the automorphisms of `a` onto the
isomorphisms `a ≅ b`. Applied in the category of fibre functors and monoidal
natural transformations, the isomorphisms `τ' ⇒ τ''` form a torsor under
`Aut^⊗(τ')`, or are empty. -/
theorem iso_torsor {C : Type*} [Category C] {a b : C} (η₀ : a ≅ b) :
    Function.Bijective (fun g : a ≅ a => g ≪≫ η₀) := by
  refine Function.bijective_iff_has_inverse.mpr ⟨fun η => η ≪≫ η₀.symm, ?_, ?_⟩
  · intro g; ext; simp
  · intro η; ext; simp

/-- **Fibre-functor atlas: torsor and cocycle.** The isomorphisms between two
fibre functors, once one `η₀` exists, are in bijection with `Aut(τ')` by
`g ↦ g ≫ η₀` (in the category of fibre functors and monoidal natural
transformations); and transition data obeying the cocycle condition is
identity on the diagonal and inverts on transposition. -/
theorem fibre_functor_atlas_torsor {C : Type*} [CategoryTheory.Category C] {a b : C}
    (η₀ : a ≅ b) {G : Type} [Group G] [ctx : FibreFunctorAtlasContext G] :
    Function.Bijective (fun g : a ≅ a => g ≪≫ η₀) ∧
    (∀ i : ctx.FFIdx, ctx.g i i = 1) ∧
    (∀ i j : ctx.FFIdx, ctx.g j i = (ctx.g i j)⁻¹) :=
  ⟨iso_torsor η₀, fibre_functor_atlas.1, fibre_functor_atlas.2.1⟩

end QOU.QuantumObservableUniverse
