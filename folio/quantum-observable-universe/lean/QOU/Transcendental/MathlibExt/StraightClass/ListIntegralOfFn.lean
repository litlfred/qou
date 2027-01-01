import MathlibExt.ConfigurationNaturality
import QOU.Transcendental.MathlibExt.TraceClass
import QOU.Transcendental.MathlibExt.InvariantPrimitive
import QOU.Transcendental.MathlibExt.GeneralLinearComparison

/-!
# The class of an invariant form given by straight simplices, step 1 of 11: `listIntegral_ofFn`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.SmoothForms.listIntegral_ofFn`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open OrderedClique Set TopologicalSpace

open scoped ContDiff

variable {E E' : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] {V : Opens E'}

/-- The integral of a form of degree `q` over the straight simplex with the points of a list as vertices. -/
noncomputable def listIntegral (hU : Convex ℝ (U : Set E)) (q : ℕ) (η : smoothForms ℝ U q) (l : List U) : ℝ :=
  if h : l.length = q + 1 then simplexIntegral hU q (fun i => l.get (i.cast h.symm)) η else 0

/-- The integral over a list of vertices is the integral over the straight simplex. -/
theorem listIntegral_ofFn (hU : Convex ℝ (U : Set E)) (q : ℕ) (η : smoothForms ℝ U q) (p : Fin (q + 1) → U) :
    listIntegral hU q η (List.ofFn p) = simplexIntegral hU q p η := by
  rw [listIntegral, dif_pos (List.length_ofFn)]
  exact congrArg (fun p => simplexIntegral hU q p η) (funext fun i => by
    rw [List.get_eq_getElem, List.getElem_ofFn]; rfl)

end MathlibExt.SmoothForms
