import QOU.Core.RowEdges
import QOU.Transcendental.SimplexGluing.OpenFixed
import QOU.Transcendental.SimplexGluing.OpenPair

/-!
# SimplexGluing: opening the pinched edges at one end of a folded product

* `exists_open_end`: let the bottom of a folded product over a surface of four triangles be folded such that two
  edges are exchanged and a third one is fixed. If the height is positive inside the triangles and on the second
  edge, it can be raised to be positive on the first and on the third edge too, without changing the space.

Archimedean step: T3 `exists_open_end`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

open Point

/-- **Two pinched edges are opened at one end.** -/
theorem exists_open_end {Z : Type*} [TopologicalSpace Z] {E : Glue (Fin 4) (Fin 3)} (hS : E.IsSurf)
    {μ : Fin 4 → Point (Fin 3) ℝ 2 → Z} (hμ : IsMarked μ) (hE : Respects ℝ E μ) (hp : ∀ s, IsProperMap (μ s))
    {φ : Fin 4 → Fin 4} {τ : Fin 4 → Equiv.Perm (Fin 3)} {low high mid : (Fin 4 × Fin 3) × (Fin 4 × Fin 3)}
    (hφ : FoldEdges E φ τ low high mid) {h : Z → ℝ} (ch : Continuous h) (h0 : ∀ z, 0 ≤ h z)
    (hin : ∀ s, InnerIn (fun z => 0 < h z) μ s) (hhigh : Both (fun z => 0 < h z) μ high) (r : Z → Z → Prop) :
    ∃ h' : Z → ℝ, Continuous h' ∧ (∀ z, h z ≤ h' z) ∧ Both (fun z => 0 < h' z) μ low ∧
      Both (fun z => 0 < h' z) μ mid ∧
      ∃ e : Folded h (foldOf μ φ fun s a => a.map (τ s)) r ≃ Folded h' (foldOf μ φ fun s a => a.map (τ s)) r,
        Continuous e ∧ Continuous e.symm := by
  obtain ⟨h1, ⟨s₀, k₀, s₁, σ, rfl, h2, h3, h4, h5, h6⟩, s, k, rfl, h7, h8⟩ := hφ
  have hh : EdgeIn (fun z => 0 < h z) μ (φ s₀, τ s₀ k₀) := by
    rcases h6 with e | e
    · rw [← e]; exact hhigh.1
    · rw [← e]; exact hhigh.2
  obtain ⟨g, cg, g1, g2, e₁, a1, a2⟩ := exists_open_pair hS hμ hE hp h1 h2 h3 h4 h5 ch h0 hin hh r
  have g0 : ∀ z, 0 ≤ g z := fun z => (h0 z).trans (g1 z)
  obtain ⟨f, cf, f1, f2, e₂, b1, b2⟩ := exists_open_fixed hS hμ hE hp h1 h7 h8 cg g0
    (fun s a ha => (hin s a ha).trans_le (g1 _)) r
  have l : EdgeIn (fun z => 0 < f z) μ (s₀, k₀) := fun a ha hi => (g2 a ha hi).trans_le (f1 _)
  have m : EdgeIn (fun z => 0 < f z) μ (s, k) := fun a ha hi => f2 a ha hi
  exact ⟨f, cf, fun z => (g1 z).trans (f1 z), ⟨l, (edgeIn_glue hE h3).1 l⟩, ⟨m, (edgeIn_glue hE h8).1 m⟩,
    e₁.trans e₂, b1.comp a1, a2.comp b2⟩

end QOU.Core.SimplexGluing
