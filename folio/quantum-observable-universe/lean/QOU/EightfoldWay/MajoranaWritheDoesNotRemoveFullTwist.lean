import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Defs

/-!
# A scalar writhe factor cannot remove the full twist (scope (b), nothing wired)

Bean `qou-mrsc`, step (iii).  In the two-strand Hecke algebra the full twist `Δ² = σ₁²` acts on the two
eigenlines of `σ₁` by `q²` and `q⁻²` (`QOU.StandardModel.MajoranaCondensateScale.full_twist_eigen_plus`
and `_minus`).  The framing correction of the mass identity multiplies by one scalar `c = q^(-2w)`.
If that scalar turned `Δ²` into the identity, it would have to do so on both eigenlines at once, which
forces `q⁴ = 1`.  So the writhe normalisation is a scalar rescaling of the trace and does not remove the
full twist; it removes only the scalar part of the twist.  The closure value is computed in the probe
`majorana_writhe_full_twist_probe.py`: the Hopf mass is `(q⁴+1)/(q⁴(q²+1))`, equal to `1` only at `q = 1`.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MajoranaWritheDoesNotRemoveFullTwist

variable {R : Type*} [CommRing R]

/-- One scalar `c` cannot turn both eigenvalues `q²` and `q⁻²` of the full twist into `1`, unless `q⁴ = 1`. -/
theorem no_scalar_removes_full_twist (q qi c : R) (hq : q * qi = 1)
    (h1 : c * q ^ 2 = 1) (h2 : c * qi ^ 2 = 1) : q ^ 4 = 1 := by
  linear_combination h1 - q ^ 4 * h2 + c * q ^ 2 * (q * qi + 1) * hq

/-- The scalar `q^(-4)` (writhe two) sends the eigenvalues `q²`, `q⁻²` to `q⁻²`, `q⁻⁶`. -/
theorem writhe_two_scaled_eigenvalues (q qi : R) (hq : q * qi = 1) :
    qi ^ 4 * q ^ 2 = qi ^ 2 ∧ qi ^ 4 * qi ^ 2 = qi ^ 6 := by
  refine ⟨?_, by ring⟩
  linear_combination qi ^ 2 * (q * qi + 1) * hq

end QOU.EightfoldWay.MajoranaWritheDoesNotRemoveFullTwist
