import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarMul

/-!
# The variation of the angle along a curve in the circle: `IsVar.inv`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.inv
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma IsVar.inv (h : IsVar f s t w) : IsVar (fun u => (f u)⁻¹) s t (-w) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  exact ⟨fun u => -θ u, h1.neg, fun u hu => by
    beta_reduce; rw [h2 u hu, Circle.exp_neg], by ring⟩

end MathlibExt.KhesinClosed
