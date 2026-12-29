import QOU.Transcendental.HyperbolicVolume.TopologicalGluing.Defs
import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsIsometryEquiv

/-!
# Glued ideal tetrahedra as topological spaces: `exists_simplex_lift`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.TopologicalGluing`.

Archimedean step: T3 `exists_simplex_lift`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

open TopologicalGluing QOU.Core.IdealGluingCombinatorics

/-- Each tetrahedron of a glued space lifts to every covering space, with a prescribed value at one point. -/
theorem exists_simplex_lift {Y : Type*} [TopologicalSpace Y] {n : ℕ} {G : Gluing n} {q : Y → GluedSimplices G}
    (hq : IsCoveringMap q) (i : Fin n) (x₀ : IdealSimplex) (y₀ : Y) (h : q y₀ = Quot.mk _ (i, x₀)) :
    ∃ s : IdealSimplex → Y, Continuous s ∧ s x₀ = y₀ ∧ ∀ x, q (s x) = Quot.mk _ (i, x) := by
  let S : Set (Fin 4 → ℝ) := {x | x ∈ stdSimplex ℝ (Fin 4) ∧ ∀ k, x k ≠ 1}
  have hle : ∀ x ∈ stdSimplex ℝ (Fin 4), ∀ m, x m ≤ 1 := fun x hx m => by
    rw [← hx.2]; exact Finset.single_le_sum (fun j _ => hx.1 j) (Finset.mem_univ m)
  have hS : Convex ℝ S := by
    rintro x ⟨hx, hx1⟩ y ⟨hy, hy1⟩ a b ha hb hab
    refine ⟨convex_stdSimplex ℝ (Fin 4) hx hy ha hb hab, fun m hm => ?_⟩
    have h3 : x m < 1 := lt_of_le_of_ne (hle x hx m) (hx1 m)
    have h4 : y m < 1 := lt_of_le_of_ne (hle y hy m) (hy1 m)
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hm
    rcases ha.eq_or_lt with h | h
    · subst h; rw [zero_add] at hab; subst hab; linarith
    · nlinarith
  haveI : ContractibleSpace IdealSimplex := hS.contractibleSpace ⟨x₀.1, x₀.2⟩
  haveI : LocallyPathConnectedSpace IdealSimplex := hS.locPathConnectedSpace
  obtain ⟨s, ⟨h0, h1⟩, -⟩ := hq.existsUnique_continuousMap_lifts
    ⟨fun x : IdealSimplex => (Quot.mk _ (i, x) : GluedSimplices G), continuous_quot_mk.comp (by fun_prop)⟩ x₀ y₀ h
  exact ⟨s, s.continuous, h0, congrFun h1⟩

end QOU.HyperbolicVolume
