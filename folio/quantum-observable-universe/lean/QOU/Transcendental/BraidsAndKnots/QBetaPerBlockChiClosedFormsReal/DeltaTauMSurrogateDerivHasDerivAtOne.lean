import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateDerivEventuallyEq

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 4 of 14: `delta_tau_M_surrogate_deriv_hasDerivAt_one`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_surrogate_deriv_hasDerivAt_one
-/

namespace QOU.BraidKnot
open Topology

/-- **Theorem (order-2 / second derivative).** The explicit first-derivative
function has derivative `5/3` at `q = 1`:

  `g''(1) = 5/3`. -/
theorem delta_tau_M_surrogate_deriv_hasDerivAt_one :
    HasDerivAt delta_tau_M_surrogate_deriv (5/3) 1 := by
  unfold delta_tau_M_surrogate_deriv
  -- N(q) = 2q¹⁷-…-2 ;  N(1)=0, N'(1)=-10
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
  -- N'(q) = 34q¹⁶-… ;  N'(1)=-10, N''(1)=-160
  have hNp : HasDerivAt
      (fun q : ℝ => 34*q^16 - 32*q^15 - 75*q^14 + 56*q^13 + 104*q^12 - 108*q^11 - 88*q^10 + 90*q^9 + 99*q^8 - 88*q^7 - 63*q^6 + 48*q^5 + 45*q^4 - 32*q^3 - 12*q^2 + 10*q + 2)
      (-160 : ℝ) 1 := by
    have d0 := (hasDerivAt_pow 16 (1 : ℝ)).const_mul (34 : ℝ)
    have d1 := (hasDerivAt_pow 15 (1 : ℝ)).const_mul (-32 : ℝ)
    have d2 := (hasDerivAt_pow 14 (1 : ℝ)).const_mul (-75 : ℝ)
    have d3 := (hasDerivAt_pow 13 (1 : ℝ)).const_mul (56 : ℝ)
    have d4 := (hasDerivAt_pow 12 (1 : ℝ)).const_mul (104 : ℝ)
    have d5 := (hasDerivAt_pow 11 (1 : ℝ)).const_mul (-108 : ℝ)
    have d6 := (hasDerivAt_pow 10 (1 : ℝ)).const_mul (-88 : ℝ)
    have d7 := (hasDerivAt_pow 9 (1 : ℝ)).const_mul (90 : ℝ)
    have d8 := (hasDerivAt_pow 8 (1 : ℝ)).const_mul (99 : ℝ)
    have d9 := (hasDerivAt_pow 7 (1 : ℝ)).const_mul (-88 : ℝ)
    have d10 := (hasDerivAt_pow 6 (1 : ℝ)).const_mul (-63 : ℝ)
    have d11 := (hasDerivAt_pow 5 (1 : ℝ)).const_mul (48 : ℝ)
    have d12 := (hasDerivAt_pow 4 (1 : ℝ)).const_mul (45 : ℝ)
    have d13 := (hasDerivAt_pow 3 (1 : ℝ)).const_mul (-32 : ℝ)
    have d14 := (hasDerivAt_pow 2 (1 : ℝ)).const_mul (-12 : ℝ)
    have d15 := (hasDerivAt_pow 1 (1 : ℝ)).const_mul (10 : ℝ)
    have d16 : HasDerivAt (fun _ : ℝ => (2 : ℝ)) 0 (1 : ℝ) := hasDerivAt_const (1 : ℝ) (2 : ℝ)
    have hsum := ((((((((((((((((d0.add d1).add d2).add d3).add d4).add d5).add d6).add d7).add d8).add d9).add d10).add d11).add d12).add d13).add d14).add d15).add d16)
    convert hsum using 1 <;>
      first
        | (funext x; simp only [Pi.add_apply]; ring)
        | ring
  -- D(q) = 4q⁸(q²+q+1) ;  D(1)=12, D'(1)=108
  have hD : HasDerivAt (fun q : ℝ => 4 * q^8 * (q^2 + q + 1)) (108 : ℝ) 1 := by
    have h5  : HasDerivAt (fun q : ℝ => q^8) ((8 : ℝ) * 1^7) 1 := hasDerivAt_pow 8 1
    have h2  : HasDerivAt (fun q : ℝ => q^2) ((2 : ℝ) * 1^1) 1 := hasDerivAt_pow 2 1
    have h1  : HasDerivAt (fun q : ℝ => q) (1 : ℝ) 1 := hasDerivAt_id 1
    have h0  : HasDerivAt (fun _ : ℝ => (1 : ℝ)) 0 1 := hasDerivAt_const (1 : ℝ) (1 : ℝ)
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
  -- D'(q) = 40q⁹+36q⁸+32q⁷ ;  D'(1)=108, D''(1)=872
  have hDp : HasDerivAt
      (fun q : ℝ => 40*q^9 + 36*q^8 + 32*q^7) (872 : ℝ) 1 := by
    have h6 := (hasDerivAt_pow 9 (1 : ℝ)).const_mul 40
    have h5 := (hasDerivAt_pow 8 (1 : ℝ)).const_mul 36
    have h4 := (hasDerivAt_pow 7 (1 : ℝ)).const_mul 32
    have hsum := (h6.add h5).add h4
    convert hsum using 1
    norm_num
  -- num = N'·D − N·D' ;  num(1)=-120, num'(1)=N''·D−N·D'' at 1 = -160·12 − 0·872 = -1920
  have hnum := (hNp.mul hD).sub (hN.mul hDp)
  -- den = D·D ;  den(1)=144, den'(1)=2·D·D' at 1 = 2·12·108 = 2592
  have hden := hD.mul hD
  have hden_ne :
      (fun q : ℝ => 4 * q^8 * (q^2 + q + 1)) 1
        * (fun q : ℝ => 4 * q^8 * (q^2 + q + 1)) 1 ≠ 0 := by norm_num
  -- g''(1) = (num'·den − num·den')/den² = (-1920·144 − (-120)·2592)/144² = 34560/20736 = 5/3
  have hdiv := hnum.div hden hden_ne
  convert hdiv using 1
  norm_num

end QOU.BraidKnot
