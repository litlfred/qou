import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.CdensMem

/-!
# The flat angle has the weak derivative of a potential: `cper_exp`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 cper_exp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The flat angle minus the angle, as a function on the circle. -/
def cper (z : Circle) : ℝ := (flat (Complex.arg z) - Complex.arg z) / (2 * Real.pi)

lemma cper_exp (θ : ℝ) : cper (Circle.exp θ) = (flat θ - θ) / (2 * Real.pi) := by
  have h1 : Circle.exp (Complex.arg (Circle.exp θ)) = Circle.exp θ := Circle.exp_arg _
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 h1
  have h2 := flat_period θ n
  rw [cper, hn]
  congr 1; linarith

end

end MathlibExt.KhesinClosed
