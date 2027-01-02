import QOU.Transcendental.MathlibExt.StraightClass.ListIntegralPull

/-!
# The class of an invariant form given by straight simplices, step 4 of 11: `value_bdryList_listIntegral`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.SmoothForms.value_bdryList_listIntegral`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open OrderedClique Set TopologicalSpace

open scoped ContDiff

variable {E E' : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] {V : Opens E'}

/-- Stokes' formula: the integrals of a closed form are zero on boundaries. -/
theorem value_bdryList_listIntegral (hU : Convex ℝ (U : Set E)) (q : ℕ) (η : smoothForms ℝ U q) (hη : d η = 0)
    (l : List U) (hl : l.length = q + 2) : value ℚ (listIntegral hU q η) (bdryList ℚ l) = 0 := by
  obtain ⟨p, rfl⟩ : ∃ p : Fin (q + 2) → U, l = List.ofFn p :=
    ⟨fun i => l.get (i.cast hl.symm), by
      refine List.ext_get (by simp [hl]) fun j h₁ h₂ => ?_
      rw [List.get_eq_getElem, List.get_eq_getElem, List.getElem_ofFn]; rfl⟩
  have h := simplexIntegral_d hU q p η
  rw [hη, map_zero] at h
  rw [value, value_bdryList_ofFn, h]
  exact Finset.sum_congr rfl fun i _ => congrArg _ (listIntegral_ofFn hU q η _)

end MathlibExt.SmoothForms
