import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarUnique

/-!
# The variation of the angle along a curve in the circle: `IsVar.congr`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.congr
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma IsVar.congr (h : IsVar f s t w) (hfg : ∀ u ∈ Icc s t, g u = f u) : IsVar g s t w := by
  obtain ⟨θ, h1, h2, h3⟩ := h
  exact ⟨θ, h1, fun u hu => (hfg u hu).trans (h2 u hu), h3⟩

end MathlibExt.KhesinClosed
