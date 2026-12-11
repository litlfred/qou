import QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal.DeltaTauMSurrogateTaylorCoeff2

/-!
# `QBetaPerBlockChiClosedFormsReal`, step 6 of 14: `delta_tau_M_surrogate_deriv_hasDerivAt2`

Split from `QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QBetaPerBlockChiClosedFormsReal.lean`.

Archimedean step: T3 delta_tau_M_surrogate_deriv_hasDerivAt2
-/

namespace QOU.BraidKnot
open Topology

set_option maxHeartbeats 1000000 in
/-- **Theorem (surrogate Δτ_M second derivative).** For all `q > 0`, the
derivative of `delta_tau_M_surrogate_deriv` at `q` equals
`delta_tau_M_surrogate_deriv2 q`. -/
theorem delta_tau_M_surrogate_deriv_hasDerivAt2 (q : ℝ) (hq : 0 < q) :
    HasDerivAt delta_tau_M_surrogate_deriv (delta_tau_M_surrogate_deriv2 q) q := by
  have hden_pos : 0 < 4 * q^8 * (q^2 + q + 1) := by
    have hq5 : 0 < q^5 := pow_pos hq 5
    have hquad : 0 < q^2 + q + 1 := by
      convert one_plus_q_plus_q_sq_pos q using 1; ring
    positivity
  have hden_ne : 4 * q^8 * (q^2 + q + 1) ≠ 0 := ne_of_gt hden_pos
  have hVne : (4 * q^8 * (q^2 + q + 1)) * (4 * q^8 * (q^2 + q + 1)) ≠ 0 :=
    mul_ne_zero hden_ne hden_ne
  -- N and its first derivative N'
  have hN : HasDerivAt
      (fun q : ℝ => 2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10 + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2)
      (34*q^16 - 32*q^15 - 75*q^14 + 56*q^13 + 104*q^12 - 108*q^11 - 88*q^10 + 90*q^9 + 99*q^8 - 88*q^7 - 63*q^6 + 48*q^5 + 45*q^4 - 32*q^3 - 12*q^2 + 10*q + 2) q := by
    have d0 := (hasDerivAt_pow 17 q).const_mul (2 : ℝ)
    have d1 := (hasDerivAt_pow 16 q).const_mul (-2 : ℝ)
    have d2 := (hasDerivAt_pow 15 q).const_mul (-5 : ℝ)
    have d3 := (hasDerivAt_pow 14 q).const_mul (4 : ℝ)
    have d4 := (hasDerivAt_pow 13 q).const_mul (8 : ℝ)
    have d5 := (hasDerivAt_pow 12 q).const_mul (-9 : ℝ)
    have d6 := (hasDerivAt_pow 11 q).const_mul (-8 : ℝ)
    have d7 := (hasDerivAt_pow 10 q).const_mul (9 : ℝ)
    have d8 := (hasDerivAt_pow 9 q).const_mul (11 : ℝ)
    have d9 := (hasDerivAt_pow 8 q).const_mul (-11 : ℝ)
    have d10 := (hasDerivAt_pow 7 q).const_mul (-9 : ℝ)
    have d11 := (hasDerivAt_pow 6 q).const_mul (8 : ℝ)
    have d12 := (hasDerivAt_pow 5 q).const_mul (9 : ℝ)
    have d13 := (hasDerivAt_pow 4 q).const_mul (-8 : ℝ)
    have d14 := (hasDerivAt_pow 3 q).const_mul (-4 : ℝ)
    have d15 := (hasDerivAt_pow 2 q).const_mul (5 : ℝ)
    have d16 := (hasDerivAt_pow 1 q).const_mul (2 : ℝ)
    have d17 : HasDerivAt (fun _ : ℝ => (-2 : ℝ)) 0 q := hasDerivAt_const q (-2 : ℝ)
    have hsum := (((((((((((((((((d0.add d1).add d2).add d3).add d4).add d5).add d6).add d7).add d8).add d9).add d10).add d11).add d12).add d13).add d14).add d15).add d16).add d17)
    convert hsum using 1 <;>
      first
        | (funext x; simp only [Pi.add_apply]; ring)
        | ring
  -- N' and its derivative N''
  have hN' : HasDerivAt
      (fun q : ℝ => 34*q^16 - 32*q^15 - 75*q^14 + 56*q^13 + 104*q^12 - 108*q^11 - 88*q^10 + 90*q^9 + 99*q^8 - 88*q^7 - 63*q^6 + 48*q^5 + 45*q^4 - 32*q^3 - 12*q^2 + 10*q + 2)
      (544*q^15 - 480*q^14 - 1050*q^13 + 728*q^12 + 1248*q^11 - 1188*q^10 - 880*q^9 + 810*q^8 + 792*q^7 - 616*q^6 - 378*q^5 + 240*q^4 + 180*q^3 - 96*q^2 - 24*q + 10) q := by
    have d0 := (hasDerivAt_pow 16 q).const_mul (34 : ℝ)
    have d1 := (hasDerivAt_pow 15 q).const_mul (-32 : ℝ)
    have d2 := (hasDerivAt_pow 14 q).const_mul (-75 : ℝ)
    have d3 := (hasDerivAt_pow 13 q).const_mul (56 : ℝ)
    have d4 := (hasDerivAt_pow 12 q).const_mul (104 : ℝ)
    have d5 := (hasDerivAt_pow 11 q).const_mul (-108 : ℝ)
    have d6 := (hasDerivAt_pow 10 q).const_mul (-88 : ℝ)
    have d7 := (hasDerivAt_pow 9 q).const_mul (90 : ℝ)
    have d8 := (hasDerivAt_pow 8 q).const_mul (99 : ℝ)
    have d9 := (hasDerivAt_pow 7 q).const_mul (-88 : ℝ)
    have d10 := (hasDerivAt_pow 6 q).const_mul (-63 : ℝ)
    have d11 := (hasDerivAt_pow 5 q).const_mul (48 : ℝ)
    have d12 := (hasDerivAt_pow 4 q).const_mul (45 : ℝ)
    have d13 := (hasDerivAt_pow 3 q).const_mul (-32 : ℝ)
    have d14 := (hasDerivAt_pow 2 q).const_mul (-12 : ℝ)
    have d15 := (hasDerivAt_pow 1 q).const_mul (10 : ℝ)
    have d16 : HasDerivAt (fun _ : ℝ => (2 : ℝ)) 0 q := hasDerivAt_const q (2 : ℝ)
    have hsum := ((((((((((((((((d0.add d1).add d2).add d3).add d4).add d5).add d6).add d7).add d8).add d9).add d10).add d11).add d12).add d13).add d14).add d15).add d16)
    convert hsum using 1 <;>
      first
        | (funext x; simp only [Pi.add_apply]; ring)
        | ring
  -- D and its first derivative D'
  have hD : HasDerivAt (fun q : ℝ => 4 * q^8 * (q^2 + q + 1))
      (40*q^9 + 36*q^8 + 32*q^7) q := by
    have h5  : HasDerivAt (fun q : ℝ => q^8) (8 * q^7) q := hasDerivAt_pow 8 q
    have h2  : HasDerivAt (fun q : ℝ => q^2) (2 * q^1) q := hasDerivAt_pow 2 q
    have h1  : HasDerivAt (fun q : ℝ => q) (1 : ℝ) q := hasDerivAt_id q
    have h0  : HasDerivAt (fun _ : ℝ => (1 : ℝ)) 0 q := hasDerivAt_const q (1 : ℝ)
    have hquad : HasDerivAt (fun q : ℝ => q^2 + q + 1) (2 * q + 1) q := by
      have := (h2.add h1).add h0; convert this using 1; ring
    have hprod : HasDerivAt (fun q : ℝ => q^8 * (q^2 + q + 1))
        (8 * q^7 * (q^2 + q + 1) + q^8 * (2 * q + 1)) q := h5.mul hquad
    have := hprod.const_mul 4
    convert this using 1
    · funext q; ring
    · ring
  -- D' and its derivative D''
  have hD' : HasDerivAt (fun q : ℝ => 40*q^9 + 36*q^8 + 32*q^7)
      (360*q^8 + 288*q^7 + 224*q^6) q := by
    have d0 := (hasDerivAt_pow 9 q).const_mul (40 : ℝ)
    have d1 := (hasDerivAt_pow 8 q).const_mul (36 : ℝ)
    have d2 := (hasDerivAt_pow 7 q).const_mul (32 : ℝ)
    have d3 : HasDerivAt (fun _ : ℝ => (0 : ℝ)) 0 q := hasDerivAt_const q (0 : ℝ)
    have hsum := (((d0.add d1).add d2).add d3)
    convert hsum using 1 <;>
      first
        | (funext x; simp only [Pi.add_apply]; ring)
        | ring
  -- U = N'·D − N·D' (= numerator of g') ; V = D·D (= denominator of g')
  have hU := (hN'.mul hD).sub (hN.mul hD')
  have hV := hD.mul hD
  have hdiv := hU.div hV hVne
  unfold delta_tau_M_surrogate_deriv delta_tau_M_surrogate_deriv2
  convert hdiv using 1
  simp only [Pi.sub_apply, Pi.mul_apply]
  ring

end QOU.BraidKnot
