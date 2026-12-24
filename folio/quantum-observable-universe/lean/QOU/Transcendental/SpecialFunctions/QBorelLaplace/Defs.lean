import QOU.SpecialFunctions.QThetaTerm
import QOU.Transcendental.MathlibExt.QEulerSeries.Defs

/-!
# The theta function and the first `q`-Borel and `q`-Laplace transforms

`theta` is defined by its product; `hasSum_theta` is its series.
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A]

/-- The theta function `θ(x) = (q; q)_∞ (-x; q)_∞ (-q/x; q)_∞ = ∑_{n ∈ ℤ} q^{n(n-1)/2} xⁿ`
(`hasSum_theta`). -/
noncomputable def theta (q x : Aˣ) : A :=
  pochInf (q : A) q * pochInf (q : A) ((-x : Aˣ) : A) * pochInf (q : A) ((q * (-x)⁻¹ : Aˣ) : A)

/-- The function `θ(aξ) / ((q/a; q)_∞ (-ξ; q)_∞)`: the sum of the `q`-Borel transform of `₁ψ₀(a; -; q, x)`
for `‖ξ‖ < 1` (`hasSum_borel`), and its continuation to all `ξ` with `(-ξ; q)_∞ ≠ 0`. -/
noncomputable def borelSum (q a ξ : Aˣ) : A :=
  theta q (a * ξ) * Ring.inverse (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A) * pochInf (q : A) ((-ξ : Aˣ) : A))

/-- The `n`-th term `φ(λqⁿ) / θ(λqⁿ/x)` of the `q`-Laplace transform of the first kind. -/
noncomputable def laplaceTerm (q l : Aˣ) (φ : Aˣ → A) (x : Aˣ) (n : ℤ) : A :=
  φ (l * q ^ n) * Ring.inverse (theta q (l * q ^ n * x⁻¹))

end QOU.SpecialFunctions.QBorelLaplace
