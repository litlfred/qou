import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarCompNeg

/-!
# The variation of the angle along a curve in the circle: `IsVar.exists_int`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.exists_int
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- The variation along a closed curve is a multiple of `2π`. -/
lemma IsVar.exists_int (hst : s ≤ t) (h : IsVar f s t w) (hc : f t = f s) :
    ∃ n : ℤ, w = n * (2 * π) := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  rw [h2 t ⟨hst, le_rfl⟩, h2 s ⟨le_rfl, hst⟩] at hc
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 hc
  exact ⟨n, by rw [hn]; ring⟩

end MathlibExt.KhesinClosed
