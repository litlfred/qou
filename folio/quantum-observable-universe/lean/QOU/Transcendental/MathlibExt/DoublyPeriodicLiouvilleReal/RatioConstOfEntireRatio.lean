import QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal.RatioConstOfDoublyPeriodic
import Mathlib.Analysis.Complex.Liouville
import Mathlib.LinearAlgebra.Basis.Defs
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Algebra.Order.Floor.Defs
import MathlibExt.DoublyPeriodicLiouville

/-!
# `DoublyPeriodicLiouvilleReal`, step 3 of 4: `ratio_const_of_entire_ratio`

Split from `QOU.Transcendental.MathlibExt.DoublyPeriodicLiouvilleReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 ratio_const_of_entire_ratio
-/

set_option autoImplicit false


namespace DoublyPeriodicLiouville

open Complex Bornology Submodule Module
variable {f : ℂ → ℂ}


/-- **Rigidity bridge, divisor form — the shape the Faddeev application actually
has.** `ratio_const_of_doublyPeriodic` above requires `Φ` to be *nowhere zero*.
Faddeev's quantum dilogarithm `Φ_b` does **not** satisfy that: it is meromorphic
with a genuine zero/pole lattice (poles at `c_b + i(mb + nb⁻¹)`, zeros at the
reflected lattice), so the bridge as stated does not apply to it directly — a
hypothesis/application mismatch worth naming rather than working around.

What the open input `hratio` (bean `qou-cons`) actually delivers is weaker and
better matched: two `FaddeevPhi` solutions **share** their divisor, so the
*ratio* is entire even though neither factor is zero-free. This variant takes
exactly that as its hypothesis, and is therefore the form a discharged `hratio`
plugs into. Together with `hibinv` (bean `qou-rp5f`, supplying `hper` off the
dual pole lattice) it yields constancy of the ratio.

Strictly weaker than `ratio_const_of_doublyPeriodic`: it assumes nothing about
the zeros of `Φ`, and correspondingly concludes about the ratio rather than
about `Ψ` pointwise (see `eq_const_mul_of_entire_ratio` for the pointwise form
away from the divisor). -/
theorem ratio_const_of_entire_ratio {Φ Ψ : ℂ → ℂ} {b : Basis (Fin 2) ℝ ℂ}
    (hr : Differentiable ℂ (fun z => Ψ z / Φ z))
    (hper : ∀ i, ∀ z, Ψ (z + b i) / Φ (z + b i) = Ψ z / Φ z) :
    ∃ c, ∀ z, Ψ z / Φ z = c :=
  const_of_doublyPeriodic hr hper


end DoublyPeriodicLiouville
