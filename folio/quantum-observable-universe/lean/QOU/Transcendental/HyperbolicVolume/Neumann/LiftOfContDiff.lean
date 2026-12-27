import QOU.Transcendental.HyperbolicVolume.Neumann.Lift

/-!
# A smooth map is a lift of itself

Archimedean step: T1 IsLift.of_contDiffAt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.QuaternionPoincare (SL2C)

/-- A smooth map to `SL(2, ℂ)` is a lift of itself. -/
theorem IsLift.of_contDiffAt {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) : IsLift β p β :=
  ⟨h, Filter.Eventually.of_forall fun _ => Or.inl rfl⟩

end QOU.HyperbolicVolume.Neumann
