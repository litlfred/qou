import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.Halve1
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes
import QOU.Transcendental.BraidKnotOctonion.CechSphereBoxes.HemiCoreBijective

/-!
# `CechSphereFine`, step 17 of 18: `exists_round`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereFine` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_round
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable {G}

/-- `k` rounds of halving: all sides `≤ 6 (3/4)^k`. -/
theorem exists_round (k : ℕ) :
    ∃ (κ : Type) (_ : Fintype κ) (_ : DecidableEq κ) (D : BoxData κ),
      Reach G D.fam ∧ Covers D.fam ∧
      (∀ j, D.b j - D.a j ≤ 6 * (3 / 4) ^ k) ∧ (∀ j, D.d j - D.c j ≤ 6 * (3 / 4) ^ k) := by
  induction k with
  | zero =>
    refine ⟨Fin 4, inferInstance, inferInstance, coreData, reach_core, covers_core,
      fun _ => ?_, fun _ => ?_⟩ <;> simp [coreData] <;> norm_num
  | succ k ih =>
    obtain ⟨κ, _, _, D, h, hc, hL, hM⟩ := ih
    obtain ⟨κ₁, _, _, D₁, h₁, hc₁, hL₁, hM₁⟩ :=
      halve0 (G := G) _ _ _ κ D h hc hL hM le_rfl
    obtain ⟨κ₂, _, _, D₂, h₂, hc₂, hL₂, hM₂⟩ :=
      halve1 (G := G) _ _ _ κ₁ D₁ h₁ hc₁ hL₁ hM₁ le_rfl
    refine ⟨κ₂, inferInstance, inferInstance, D₂, h₂, hc₂, fun j => ?_, fun j => ?_⟩
    · have := hL₂ j; rw [pow_succ]; linarith
    · have := hM₂ j; rw [pow_succ]; linarith
end CentralExtension.Cech
