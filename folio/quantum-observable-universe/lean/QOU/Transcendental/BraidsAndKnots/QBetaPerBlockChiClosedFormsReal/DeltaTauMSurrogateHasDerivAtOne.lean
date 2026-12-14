import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Calculus.ContDiff.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import QOU.BraidsAndKnots.QBetaPerBlockChiClosedForms
import QOU.BraidsAndKnots.QBetaCanonicalMarkovWeightsInstance

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 1 of 14: `delta_tau_M_surrogate_hasDerivAt_one`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_surrogate_hasDerivAt_one
-/

namespace QOU.BraidKnot

open Topology

/-- **Theorem (order-1 Taylor coefficient = −5/6).** The first derivative
of `delta_tau_M_surrogate` at `q = 1` equals `−5/6`.

Per the script's order-1 print: `Order 1:  -5/6`.

**Status**: sorry-free. Standard quotient-rule derivative via
`hasDerivAt_pow`, `HasDerivAt.add`, `HasDerivAt.sub`, `HasDerivAt.mul`,
`HasDerivAt.div`, then `convert ... ; ring` + `norm_num` for the
final numerical identity. -/
theorem delta_tau_M_surrogate_hasDerivAt_one :
    HasDerivAt delta_tau_M_surrogate (-5/6) 1 := by
  unfold delta_tau_M_surrogate
  have hden_ne : (4 : ℝ) * (1 : ℝ)^8 * ((1 : ℝ)^2 + 1 + 1) ≠ 0 := by norm_num
  -- Numerator: 2q¹⁷ − 2q¹⁶ − 5q¹⁵ + … + 5q² + 2q − 2
  -- N(1) = 0, N'(1) = -10.
  have hN : HasDerivAt
      (fun q : ℝ => 2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10 + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2)
      (-10 : ℝ) 1 := by
    have d0 := (hasDerivAt_pow 17 (1 : ℝ)).const_mul (2 : ℝ)
    have d1 := (hasDerivAt_pow 16 (1 : ℝ)).const_mul (-2 : ℝ)
    have d2 := (hasDerivAt_pow 15 (1 : ℝ)).const_mul (-5 : ℝ)
    have d3 := (hasDerivAt_pow 14 (1 : ℝ)).const_mul (4 : ℝ)
    have d4 := (hasDerivAt_pow 13 (1 : ℝ)).const_mul (8 : ℝ)
    have d5 := (hasDerivAt_pow 12 (1 : ℝ)).const_mul (-9 : ℝ)
    have d6 := (hasDerivAt_pow 11 (1 : ℝ)).const_mul (-8 : ℝ)
    have d7 := (hasDerivAt_pow 10 (1 : ℝ)).const_mul (9 : ℝ)
    have d8 := (hasDerivAt_pow 9 (1 : ℝ)).const_mul (11 : ℝ)
    have d9 := (hasDerivAt_pow 8 (1 : ℝ)).const_mul (-11 : ℝ)
    have d10 := (hasDerivAt_pow 7 (1 : ℝ)).const_mul (-9 : ℝ)
    have d11 := (hasDerivAt_pow 6 (1 : ℝ)).const_mul (8 : ℝ)
    have d12 := (hasDerivAt_pow 5 (1 : ℝ)).const_mul (9 : ℝ)
    have d13 := (hasDerivAt_pow 4 (1 : ℝ)).const_mul (-8 : ℝ)
    have d14 := (hasDerivAt_pow 3 (1 : ℝ)).const_mul (-4 : ℝ)
    have d15 := (hasDerivAt_pow 2 (1 : ℝ)).const_mul (5 : ℝ)
    have d16 := (hasDerivAt_pow 1 (1 : ℝ)).const_mul (2 : ℝ)
    have d17 : HasDerivAt (fun _ : ℝ => (-2 : ℝ)) 0 (1 : ℝ) := hasDerivAt_const (1 : ℝ) (-2 : ℝ)
    have hsum := (((((((((((((((((d0.add d1).add d2).add d3).add d4).add d5).add d6).add d7).add d8).add d9).add d10).add d11).add d12).add d13).add d14).add d15).add d16).add d17)
    convert hsum using 1 <;>
      first
        | (funext x; simp only [Pi.add_apply]; ring)
        | norm_num
  -- Denominator: 4 q^8 (q² + q + 1)
  -- D(1) = 12, D'(1) = 4·(8·3 + 1·3) = 4·27 = 108.
  have hD : HasDerivAt (fun q : ℝ => 4 * q^8 * (q^2 + q + 1)) (108 : ℝ) 1 := by
    have h5  : HasDerivAt (fun q : ℝ => q^8) ((8 : ℝ) * 1^7) 1 := hasDerivAt_pow 8 1
    have h2  : HasDerivAt (fun q : ℝ => q^2) ((2 : ℝ) * 1^1) 1 := hasDerivAt_pow 2 1
    have h1  : HasDerivAt (fun q : ℝ => q) (1 : ℝ) 1 := hasDerivAt_id 1
    have h0  : HasDerivAt (fun _ : ℝ => (1 : ℝ)) 0 1 := hasDerivAt_const 1 1
    have hquad : HasDerivAt (fun q : ℝ => q^2 + q + 1) (3 : ℝ) 1 := by
      have := (h2.add h1).add h0
      convert this using 1
      norm_num
    have hprod : HasDerivAt (fun q : ℝ => q^8 * (q^2 + q + 1)) (27 : ℝ) 1 := by
      have := h5.mul hquad
      convert this using 1
      norm_num
    have := hprod.const_mul 4
    convert this using 1
    · funext q; ring
    · norm_num
  -- Quotient: (N'·D − N·D')/D² = (-10·12 − 0·72)/144 = -120/144 = -5/6
  have hdiv := hN.div hD hden_ne
  convert hdiv using 1
  norm_num

end QOU.BraidKnot
