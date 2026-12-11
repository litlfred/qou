import QOU.Transcendental.Zeta.CarlsonReduction
import Mathlib.NumberTheory.LSeries.SumCoeff
import Mathlib.NumberTheory.LSeries.Dirichlet
import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Real.Pi.Bounds
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBoundOfOneLt
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaSubBound
import QOU.Transcendental.Zeta.ZetaGrowth.NormCosLeExpAbsIm
import QOU.Transcendental.Zeta.ZetaGrowth.NormZetaOneAddLe
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonEq
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonHasType
import QOU.Transcendental.Zeta.ZetaGrowth.ZetaCarlsonType

/-!
# Growth of `ζ(−s)/Γ(1+s)`: the Carlson type bound, proved

This file discharges `ZetaCarlsonType`, the one growth hypothesis left in
`QOU.Transcendental.Zeta.CarlsonReduction`, and so makes the Carlson route unconditional.

* `zeta_sub_bound_of_one_lt`: for `Re w > 1`, `‖ζ(w) − w/(w−1)‖ ≤ ‖w‖/Re w`. Abel summation of
  the Dirichlet series (Mathlib `LSeries_eq_mul_integral'`) writes
  `ζ(w) − w/(w−1) = w ∫₁^∞ (⌊t⌋ − t) t^{−w−1} dt`, and `|⌊t⌋ − t| ≤ 1`.
* `zeta_sub_bound`: the same bound on `Re w ≥ 1`, `w ≠ 1`, by continuity of `ζ` off its pole.
* `norm_zeta_one_add_le`: `‖ζ(1+s)‖ ≤ 2(1 + ‖s‖)` for `Re s ≥ 0`, `‖s‖ ≥ 1`.
* `zetaCarlson_eq`: the functional equation (Mathlib `riemannZeta_one_sub`) gives
  `ζ(−s)/Γ(1+s) = 2 (2π)^{−(1+s)} cos(π(1+s)/2) ζ(1+s)` for `Re s ≥ 0`, `s ≠ 0`.
* `zetaCarlson_hasType`: with `‖cos z‖ ≤ e^{|Im z|}` and `1 + x ≤ eˣ`,
  `‖ζ(−s)/Γ(1+s)‖ ≤ 4 e^{(π/2+1)‖s‖}` for `‖s‖ ≥ 1`; the disc `‖s‖ ≤ 1` (which contains the pole
  of `ζ(1+s)` at `s = 0`, where `ζ(−s)/Γ(1+s)` is continuous) is handled by compactness.
  The type is `π/2 + 1 < π`.
* `zetaCarlsonType : ZetaCarlsonType`, and `zeta_neg_eq_of_interpolation'`, the Carlson
  reduction with no hypothesis on `ζ`: for any `G` holomorphic on `Re s > 0`, continuous on
  `Re s ≥ 0`, of type `< π`, with `G(n) = (−1)ⁿ B_{n+1}/((n+1)·n!)`, `ζ(−s) = Γ(1+s)·G(s)` on
  `Re s ≥ 0`.

The bound is crude (polynomial growth of `ζ(1+s)` on `Re s ≥ 0`), but Carlson only needs a type
below `π`, and the functional-equation factor already contributes `π/2`. No measured value enters.

Archimedean step: T1 zeta_neg_eq_of_interpolation' (proved; growth input to Carlson index continuation)
(the Abel-summation integral for `ζ` on `Re w ≥ 1` and the functional equation; proved,
unconditional).

Sorry-free, axiom-free (`#print axioms zeta_neg_eq_of_interpolation'`: `propext`,
`Classical.choice`, `Quot.sound`).

The earlier statements of this file are a chain of modules under
`ZetaGrowth/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

open Complex Filter Topology MeasureTheory Set

namespace QOU.Transcendental.Zeta.ZetaGrowth

open QOU.Transcendental.Zeta.CarlsonReduction

/-- **`ζ` at the non-positive reals from its values at the negative integers, unconditionally.**
If `G` is holomorphic on `Re s > 0`, continuous on `Re s ≥ 0`, of exponential type `< π` there,
and takes the rational values `(-1)^n B_{n+1} / ((n+1) n!)` at `n ∈ ℕ`, then
`ζ(−s) = Γ(1+s) G(s)` on `Re s ≥ 0`. -/
theorem zeta_neg_eq_of_interpolation' {G : ℂ → ℂ} {σ : ℝ} (hσ : σ < Real.pi)
    (hGd : DifferentiableOn ℂ G {z | 0 < z.re}) (hGc : ContinuousOn G {z | 0 ≤ z.re})
    (hG : HasTypeOnRight G σ)
    (hval : ∀ n : ℕ, G n = ((-1 : ℚ) ^ n * bernoulli (n + 1) / ((n + 1) * n.factorial) : ℚ)) :
    ∀ s : ℂ, 0 ≤ s.re → riemannZeta (-s) = Gamma (1 + s) * G s :=
  zeta_neg_eq_of_interpolation zetaCarlsonType hσ hGd hGc hG hval

end QOU.Transcendental.Zeta.ZetaGrowth
