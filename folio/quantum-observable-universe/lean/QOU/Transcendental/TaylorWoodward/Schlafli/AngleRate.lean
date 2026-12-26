/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.MassCoshesDeriv

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `angle_rate`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

/-! ### The rates of the angles -/

/-- the derivative of an angle given by a quotient -/
theorem angle_rate {N Q : ℝ → ℝ} {N' Q' R S s g : ℝ} (hN : HasDerivAt N N' 0) (hQ : HasDerivAt Q Q' 0) (q0 : 0 < Q 0) (s0 : 0 < s)
    (g0 : 0 < g) (j : Q 0 = N 0 ^ 2 + s ^ 2 * g) (r : -(N' * Q 0 - N 0 * Q' / 2) = S * R * Q 0) :
    HasDerivAt (fun t => Real.arccos (N t / √(Q t))) (S * R / (s * √g)) 0 := by
  have rq := Real.sqrt_pos.2 q0
  have rg := Real.sqrt_pos.2 g0
  have sq : √(Q 0) ^ 2 = Q 0 := Real.sq_sqrt q0.le
  have sg : √g ^ 2 = g := Real.sq_sqrt g0.le
  have e : √(1 - (N 0 / √(Q 0)) ^ 2) = s * √g / √(Q 0) := by
    rw [Real.sqrt_eq_iff_mul_self_eq_of_pos (by positivity)]
    field_simp
    rw [sq, sg]; linarith
  have p : 0 < 1 - (N 0 / √(Q 0)) ^ 2 := by
    by_contra q
    rw [Real.sqrt_eq_zero_of_nonpos (not_lt.1 q)] at e
    have : 0 < s * √g / √(Q 0) := by positivity
    linarith
  have b := abs_lt.1 ((sq_lt_one_iff_abs_lt_one (N 0 / √(Q 0))).1 (by linarith))
  have d := hN.div (hQ.sqrt q0.ne') rq.ne'
  have := (Real.hasDerivAt_arccos b.1.ne' b.2.ne).comp (0 : ℝ) d
  refine this.congr_deriv ?_
  rw [e]
  have r' : N' * Q 0 - N 0 * Q' / 2 = -(S * R * Q 0) := by linarith
  have k : (N' * √(Q 0) - N 0 * (Q' / (2 * √(Q 0)))) / √(Q 0) ^ 2 = (N' * Q 0 - N 0 * Q' / 2) / (Q 0 * √(Q 0)) := by
    rw [sq]
    field_simp
    rw [sq]; ring
  rw [k, r']
  field_simp

end EdgeSpace

end

end QOU.TaylorWoodward
