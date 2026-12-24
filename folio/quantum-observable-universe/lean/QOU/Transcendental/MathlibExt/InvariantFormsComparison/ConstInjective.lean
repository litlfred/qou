import QOU.Transcendental.MathlibExt.InvariantFormsComparison.ConstApply

/-!
# Group cohomology as the cohomology of invariant forms, step 2 of 8: `const_injective`

The overview is in `QOU.Transcendental.MathlibExt.InvariantFormsComparison`.

Archimedean step: T3 `SmoothForms.const_injective`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

section

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E}

theorem const_injective (hU : (U : Set E).Nonempty) :
    Function.Injective (const U : F →ₗ[ℝ] smoothForms F U 0) := by
  obtain ⟨x, hx⟩ := hU
  intro v w h
  have h₁ := congrArg (fun η : smoothForms F U 0 => η.1 x 0) h
  simpa only [const_apply _ hx, ContinuousAlternatingMap.constOfIsEmpty_apply] using h₁

end

end MathlibExt.SmoothForms
