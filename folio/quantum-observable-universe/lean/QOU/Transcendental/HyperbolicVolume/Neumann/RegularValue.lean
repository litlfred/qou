import QOU.Transcendental.HyperbolicVolume.Neumann.GnomonDet
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftConst
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.RadialIntegral
import Mathlib.MeasureTheory.Function.Jacobian
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue.ExistsRegularValueFamily

/-!
# A map from `ℍ³` to the rotation group has a regular value

This is the theorem of Sard in equal dimensions, in the coordinates `xᵢ / x₀`.

Archimedean step: T3 exists_regularValue
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.SphereForm QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm

/-- **A regular value**, which is not in a given finite set. -/
theorem exists_regularValue {u : (Fin 3 → ℝ) → SL2C} (hlift : ∀ p ∈ upperHalfSpace, ∃ β, IsLift u p β)
    (hu : ∀ p ∈ upperHalfSpace, IsUnitary (u p)) {E : Set SL2C} (hE : E.Finite) : ∃ e₀, IsUnitary e₀ ∧
      (∀ p ∈ upperHalfSpace, SameFrame (u p) e₀ → ∀ β, IsLift u p β → density β p ≠ 0) ∧ ∀ e ∈ E, ¬ SameFrame e e₀ := by
  have hopen : IsOpen upperHalfSpace := isOpen_lt continuous_const (continuous_apply 2)
  haveI := hE.to_subtype
  let E' : Set SL2C := {e | e ∈ E ∧ IsUnitary e}
  haveI : Countable E' := (hE.subset fun e he => he.1).to_subtype.to_countable
  obtain ⟨e₀, he, h⟩ := exists_regularValue_family (ι := Option E') (Ω := fun _ => upperHalfSpace) (u := fun i => i.elim u fun e _ => e)
    (fun _ => hopen) (fun i p hp => by
      cases i with
      | none => exact hlift p hp
      | some e => exact ⟨_, IsLift.const (Eventually.of_forall fun _ => Or.inl rfl)⟩) fun i p hp => by
        cases i with
        | none => exact hu p hp
        | some e => exact e.2.2
  refine ⟨e₀, he, h none, fun e h1 h2 => ?_⟩
  have ho : origin ∈ upperHalfSpace := by simp [origin, upperHalfSpace]
  refine h (some ⟨e, h1, he.of_sameFrame h2⟩) origin ho h2 (fun _ => e) (IsLift.const (Eventually.of_forall fun _ => Or.inl rfl)) ?_
  rw [density_eq_tri, logDeriv_const]
  simp [tri]

end QOU.HyperbolicVolume.Neumann
