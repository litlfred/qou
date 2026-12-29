import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarInv

/-!
# The variation of the angle along a curve in the circle: `IsVar.const`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.const
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

lemma IsVar.const (c : Circle) (s t : ℝ) : IsVar (fun _ => c) s t 0 := by
  obtain ⟨θ, hθ⟩ := exp_surj c
  exact ⟨fun _ => θ, continuousOn_const, fun _ _ => hθ.symm, sub_self _⟩

end MathlibExt.KhesinClosed
