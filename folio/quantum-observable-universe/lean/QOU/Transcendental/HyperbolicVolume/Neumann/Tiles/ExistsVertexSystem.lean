import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexStabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexSystemOfStabilizers

/-!
# The vertices, edges and faces of an ideal triangulation

Archimedean step: T3 exists_vertexSystem
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.AngledGluing Equiv
open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C}

/-- **The vertices, edges and faces of an ideal triangulation.** Let the ideal vertices `U i a` of tetrahedra with the cross ratios `Z` be glued across the
faces by elements of a group that acts freely with a fundamental domain. If the absolute values of the cross ratios multiply to `1` around the edges, then
the vertices, edges and faces are developed with the group, and every orbit of vertices has a finite representative with a nontrivial stabilizer. -/
theorem exists_vertexSystem (h : G.WellFormed) [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {ψ : Γ →* SL2} (hψ : ∀ γ, toSL2C (ψ γ) = γ) {U : Fin n → Fin 4 → Fin 2 → ℂ}
    (h0 : ∀ i a b, a ≠ b → br (U i a) (U i b) ≠ 0) {γ : Fin n → Fin 4 → Γ} {e : Fin n → Fin 4 → Fin 4 → ℂ}
    (hγ : ∀ i k a, a ≠ k → act (γ i k : SL2C) (U i a) = e i k a • U (G.partner i k).1 (G.perm i k a)) {Z : Fin n × Fin 3 → ℂ} (hZ : ∀ x, 0 < (Z x).im)
    (hz : ∀ i, ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → Z (edgeKey (edgeFlag (i, σ))) * (br (U i (σ 1)) (U i (σ 2)) * br (U i (σ 0)) (U i (σ 3))) =
      br (U i (σ 1)) (U i (σ 3)) * br (U i (σ 0)) (U i (σ 2)))
    (hs : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (fun x => Real.log ‖Z x‖) φ = 0) :
    ∃ (V J : Type) (_ : MulAction Γ V) (_ : Finite J) (pt : V → Option ℂ) (Y : VertexSystem h Γ V J) (z : J → ℂ), Function.Injective pt ∧
      (∀ (g : Γ) c, pt (g • c) = smulB (ψ g) (pt c)) ∧ (∀ j, pt (Y.b j) = some (z j)) ∧ Y.γ = γ ∧ (∀ i a, pt (Y.v i a) = idealOf (U i a)) ∧
      ∀ j, ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) ![z j, 1] = c • ![z j, 1] :=
  exists_vertexSystem_of_stabilizers h hD hfree hψ h0 hγ (exists_vertex_stabilizer h h0 hγ fun i σ hσ => ⟨_, hZ _, hz i σ hσ⟩) hz hs

end QOU.HyperbolicVolume.Neumann
