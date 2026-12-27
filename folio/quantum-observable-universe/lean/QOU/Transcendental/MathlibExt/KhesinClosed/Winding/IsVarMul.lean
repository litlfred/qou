import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarCongr

/-!
# The variation of the angle along a curve in the circle: `IsVar.mul`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.mul
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma IsVar.mul (h : IsVar f s t w) (h' : IsVar g s t w') :
    IsVar (fun u => f u * g u) s t (w + w') := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  obtain ⟨θ', h3, h4, rfl⟩ := h'
  exact ⟨fun u => θ u + θ' u, h1.add h3, fun u hu => by
    beta_reduce; rw [h2 u hu, h4 u hu, Circle.exp_add],
    by ring⟩

end MathlibExt.KhesinClosed
