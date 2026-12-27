import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarEqZero

/-!
# The variation of the angle along a curve in the circle: `IsVar.eq_of_ne_neg`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.eq_of_ne_neg
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- Two closed curves that are never opposite have the same variation. -/
lemma IsVar.eq_of_ne_neg (hst : s ≤ t) (h : IsVar f s t w) (h' : IsVar g s t w')
    (hf : ContinuousOn f (Icc s t)) (hg : ContinuousOn g (Icc s t)) (hcf : f t = f s)
    (hcg : g t = g s) (hn : ∀ u ∈ Icc s t, (f u : ℂ) ≠ -(g u : ℂ)) : w = w' := by
  have h1 := (h.mul h'.inv).eq_zero hst (hf.mul hg.inv) (by rw [hcf, hcg])
    fun u hu h2 => hn u hu (by
      rw [Circle.coe_mul, Circle.coe_inv, ← div_eq_mul_inv, div_eq_iff (g u).coe_ne_zero] at h2
      rw [h2]; ring)
  linarith

end MathlibExt.KhesinClosed
