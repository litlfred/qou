import QOU.Transcendental.MathlibExt.StraightClass.ListIntegralAdd

/-!
# The class of an invariant form given by straight simplices, step 3 of 11: `listIntegral_pull`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.SmoothForms.listIntegral_pull`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open OrderedClique Set TopologicalSpace

open scoped ContDiff

variable {E E' : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] {V : Opens E'}

/-- The integral of a pullback under a linear map is the integral over the image simplex. -/
theorem listIntegral_pull (hU : Convex ℝ (U : Set E)) (hV : Convex ℝ (V : Set E')) (a : E →L[ℝ] E')
    (h : MapsTo a U V) (q : ℕ) (η : smoothForms ℝ V q) (l : List U) :
    listIntegral hU q (pull a a.contDiff.contDiffOn h η) l =
      listIntegral hV q η (l.map fun p : U => (⟨a p, h p.2⟩ : V)) := by
  unfold listIntegral
  by_cases hl : l.length = q + 1
  · rw [dif_pos hl, dif_pos (by rw [List.length_map]; exact hl), simplexIntegral_pull hU hV]
    exact congrArg (fun p => simplexIntegral hV q p η) (funext fun i => by simp)
  · rw [dif_neg hl, dif_neg (by rw [List.length_map]; exact hl)]

end MathlibExt.SmoothForms
