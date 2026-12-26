import QOU.Transcendental.MathlibExt.InvariantFormsComparison.ExistsDEq

/-!
# Group cohomology as the cohomology of invariant forms, step 5 of 8: `exists_const_eq`

The overview is in `QOU.Transcendental.MathlibExt.InvariantFormsComparison`.

Archimedean step: T3 `SmoothForms.exists_const_eq`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

section

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E}

variable [CompleteSpace F] {p : E}

/-- A closed form of degree zero on a star-shaped open set is constant. -/
theorem exists_const_eq (hp : StarConvex ℝ p (U : Set E)) (η : smoothForms F U 0)
    (h : d η = 0) : ∃ v : F, const U v = η := by
  refine ⟨η.1 p 0, ext fun x hx => ?_⟩
  rw [const_apply _ hx, Poincare.eq_of_extDeriv_eq_zero U.isOpen hp
    (η.2.1.of_le (by simp)) (fun x hx => by rw [← d_apply η hx, h]; rfl) hx]
  ext v
  rw [ContinuousAlternatingMap.constOfIsEmpty_apply, Subsingleton.elim v 0]

end

end MathlibExt.SmoothForms
