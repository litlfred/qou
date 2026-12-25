import QOU.Transcendental.MathlibExt.MahlerJensen.OneLeSumNormCoeffMapInt
import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Analysis.SpecialFunctions.Integrals.PosLogEqCircleAverage
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset

/-!
# `MahlerJensen`, step 12 of 12: `mahlerMeasure_le_sum_int`

Split from `QOU.Transcendental.MathlibExt.MahlerJensen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mahlerMeasure_le_sum_int
-/


open Real Finset

namespace Polynomial


/-- **The coefficient bound over `ℤ`.**  For a non-zero integer polynomial, the Mahler
measure of its complex image is at most the sum of the absolute values of its coefficients.

This is the form the Roth's-lemma height bookkeeping consumes: over `ℤ` the `max 1` of
`mahlerMeasure_le_max_one_sum_norm_coeff` disappears.  ⚠ Still not Landau — see the
module header. -/
theorem mahlerMeasure_le_sum_int {q : ℤ[X]} (hq : q ≠ 0) :
    (q.map (Int.castRingHom ℂ)).mahlerMeasure
      ≤ ∑ i ∈ range ((q.map (Int.castRingHom ℂ)).natDegree + 1),
        ‖(q.map (Int.castRingHom ℂ)).coeff i‖ :=
  mahlerMeasure_le_sum_norm_coeff (one_le_sum_norm_coeff_map_int hq)

/-! ### Next

**Gelfond's inequality** `∏ₖ H(pₖ) ≤ 2^{deg p}(deg p + 1) · H(p)` for `p = ∏ₖ pₖ` over `ℤ`,
and then the height control on the factors `φₖ, ψₖ` that the induction step of Roth's lemma
needs.  Every ingredient is now in this file or in Mathlib:

* `mahlerMeasure_mul` / `prod_mahlerMeasure_eq_mahlerMeasure_prod` — `M` is multiplicative,
  so `∏ₖ M(pₖ) = M(p)` exactly.  This is what makes the argument work at all: heights are not
  multiplicative, Mahler measures are.
* `norm_coeff_le_two_pow_mul_mahlerMeasure` — up from each `M(pₖ)` to `H(pₖ)`.
* `mahlerMeasure_le_sum_int` — down from `H(p)` to `M(p)`.

⚠ The remaining work is genuinely bookkeeping, but it is not nothing: it has to move between
`ℤ[X]` and `ℂ[X]` along `Polynomial.map (Int.castRingHom ℂ)`, and `natDegree` and `coeff`
must be tracked across that map.  `natDegree_map_eq_of_injective` is the lemma that makes it
routine; `one_le_sum_norm_coeff_map_int` above is a worked example of the pattern.

Sharpening `mahlerMeasure_le_max_one_sum_norm_coeff` to Landau proper (`M(p) ≤ ‖p‖₂`, via
Parseval and Jensen's inequality for `exp`) is optional: the lost `√(deg+1)` is invisible
downstream, so this is worth doing only as an upstream contribution. -/


end Polynomial
