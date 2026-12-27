import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss
import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential
import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums

/-!
# The turn of the flat angle along a path: `cflat_exp`

One step towards `flatTurn_le`; see `FlatTurn.lean`.

Archimedean step: T1 cflat_exp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The flat angle as a map of the circle. -/
def cflat (z : Circle) : Circle := Circle.exp (flat (Complex.arg z))

lemma cflat_exp (θ : ℝ) : cflat (Circle.exp θ) = Circle.exp (flat θ) := by
  have h1 : Circle.exp (Complex.arg (Circle.exp θ)) = Circle.exp θ := Circle.exp_arg _
  obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 h1
  have h2 := flat_period θ n
  rw [cflat, hn]
  exact Circle.exp_eq_exp.2 ⟨n, by linarith⟩

end

end MathlibExt.KhesinClosed
