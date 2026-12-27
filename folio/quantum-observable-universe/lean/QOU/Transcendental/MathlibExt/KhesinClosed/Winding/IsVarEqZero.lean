import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.SlitOfNe

/-!
# The variation of the angle along a curve in the circle: `IsVar.eq_zero`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.eq_zero
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- A closed curve that misses `-1` has no variation. -/
lemma IsVar.eq_zero (hst : s ≤ t) (h : IsVar f s t w) (hf : ContinuousOn f (Icc s t))
    (hc : f t = f s) (h1 : ∀ u ∈ Icc s t, (f u : ℂ) ≠ -1) : w = 0 := by
  refine h.unique hst ⟨fun u => Complex.arg (f u), fun u hu => ?_,
    fun u _ => (Circle.exp_arg _).symm, by beta_reduce; rw [hc, sub_self]⟩
  exact (Complex.continuousAt_arg (slit_of_ne (h1 u hu))).comp_continuousWithinAt
    (f := fun u => (f u : ℂ)) (continuous_subtype_val.continuousAt.comp_continuousWithinAt
        (hf u hu))

end MathlibExt.KhesinClosed
