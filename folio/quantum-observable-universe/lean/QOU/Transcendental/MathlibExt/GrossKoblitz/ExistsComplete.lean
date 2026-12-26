import QOU.Transcendental.MathlibExt.GrossKoblitz.GaussSumEqOfNormed

/-!
# Gross–Koblitz formula: `exists_complete`

One analytic step of the proof of the Gross–Koblitz formula (`QOU.Transcendental.MathlibExt.GrossKoblitz`).

Archimedean step: T2 exists_complete
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]

/-- The completion of an ultrametric field over `ℚ_p`. -/
theorem exists_complete {A : Type} [NormedField A] [NormedAlgebra ℚ_[p] A] [IsUltrametricDist A] :
    ∃ (E : Type) (_ : NormedField E) (_ : NormedAlgebra ℚ_[p] E) (_ : CompleteSpace E)
      (_ : IsUltrametricDist E) (i : A →+* E), ∀ x, i (algebraMap ℚ_[p] A x) = algebraMap ℚ_[p] E x := by
  refine ⟨UniformSpace.Completion A, inferInstance, inferInstance, inferInstance, ?_,
    UniformSpace.Completion.coeRingHom, fun x => rfl⟩
  refine IsUltrametricDist.isUltrametricDist_of_forall_norm_add_le_max_norm fun x y => ?_
  induction x, y using UniformSpace.Completion.induction_on₂ with
  | hp => exact isClosed_le (by fun_prop) (by fun_prop)
  | ih x y =>
    rw [← UniformSpace.Completion.coe_add]
    simp only [UniformSpace.Completion.norm_coe]
    exact IsUltrametricDist.norm_add_le_max x y

end MoritaGamma
