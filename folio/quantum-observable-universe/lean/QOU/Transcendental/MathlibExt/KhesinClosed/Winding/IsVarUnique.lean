import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarSubInt

/-!
# The variation of the angle along a curve in the circle: `IsVar.unique`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.unique
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- The variation is unique. -/
lemma IsVar.unique (hst : s ≤ t) (h : IsVar f s t w) (h' : IsVar f s t w') : w = w' := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  obtain ⟨θ', h3, h4, rfl⟩ := h'
  exact IsVar.sub_int hst h1 h3 fun u hu => (h2 u hu).symm.trans (h4 u hu)

end MathlibExt.KhesinClosed
