import QOU.Transcendental.MathlibExt.StateAxis.Defs
import QOU.Transcendental.MathlibExt.StateHeight.HeightDilog
import QOU.Transcendental.MathlibExt.StateHeight.HeightSymm
import QOU.Transcendental.QCalculus.ComplexDilogarithmBoundary

/-!
# The exponents and the action on the strip

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 upper_eq_action
-/

set_option autoImplicit false

namespace Complex.StateAxis

open MeasureTheory Filter Topology Set

open QOU.MathlibExt Complex.StateHeight in
/-- On the strip `|Re z| < 1` both exponents are `Re(−i action(z))` up to one constant: `upper` above and `lower` below the real
axis. -/
theorem upper_eq_action {A D : ℕ} (hAD : A + D = 3) (m : ℝ) {z : ℂ} (hz : |z.re| < 1) :
    (0 ≤ z.im → upper A m z = (-I * action A D m z).re + (A * Real.pi / 4 + Real.pi * m - Real.pi / 8)) ∧
    (z.im ≤ 0 → lower D m z = (-I * action A D m z).re + (A * Real.pi / 4 + Real.pi * m - Real.pi / 8)) := by
  have pi := Real.pi_pos
  have pc : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast pi.ne'
  have hA : (A : ℝ) = 3 - D := by have : (A : ℝ) + D = 3 := by exact_mod_cast hAD
                                  linarith
  have hA' : (A : ℂ) = 3 - D := by exact_mod_cast congrArg (fun x : ℝ => (x : ℂ)) hA
  -- the series and the integral agree on the closed disc off the cut
  have ext : ∀ z : ℂ, |z.re| < 1 → 0 ≤ z.im → cLiTwoExt (-exp (Real.pi * I * z)) = cLiTwo (-exp (Real.pi * I * z)) := by
    intro z hz hy
    have x := abs_lt.1 hz
    have e : (Real.pi * I * z : ℂ) = ((-(Real.pi * z.im) : ℝ) : ℂ) + ((Real.pi * z.re : ℝ) : ℂ) * I := by
      conv_lhs => rw [← re_add_im z]
      push_cast; linear_combination Real.pi * z.im * I_sq
    have n : ‖-exp (Real.pi * I * z)‖ ≤ 1 := by
      rw [norm_neg, norm_exp, e, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero, Real.exp_le_one_iff]
      nlinarith
    refine cLiTwoExt_eq_cLiTwo_of_norm_le_one n ?_
    by_cases c : z.re = 0
    · refine Or.inr ?_
      rw [e, c, mul_zero, ofReal_zero, zero_mul, add_zero, ← ofReal_exp, neg_re, ofReal_re]
      linarith [Real.exp_pos (-(Real.pi * z.im))]
    · refine Or.inl ?_
      rw [e, exp_add, ← ofReal_exp, neg_im, im_ofReal_mul, exp_ofReal_mul_I_im]
      refine neg_ne_zero.2 (mul_ne_zero (Real.exp_pos _).ne' fun h => c ?_)
      have := (Real.sin_eq_zero_iff_of_lt_of_lt (by nlinarith) (by nlinarith)).1 h
      exact (mul_eq_zero.1 this).resolve_left pi.ne'
  have re3 : ∀ (r s u k : ℝ) (L Z z : ℂ), ((r : ℂ) * L + (s : ℂ) * Z + (u : ℂ) * z + (k : ℂ)).re =
      r * L.re + s * Z.re + u * z.re + k := fun r s u k L Z z => by
    rw [add_re, add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul, ofReal_re]
  constructor
  · intro hy
    rw [action, height_dilog hz, ext z hz hy, upper]
    generalize cLiTwo (-exp (Real.pi * I * z)) = L
    rw [show -I * ((A + D : ℂ) / 2 * (-(Real.pi * I / 4 * z ^ 2) + Real.pi * I / 12 + I / Real.pi *
      L) - Real.pi * I * (A - D) / 8 * z ^ 2 + Real.pi * I * m * z) =
        ((3 / (2 * Real.pi) : ℝ) : ℂ) * L + ((-(A * Real.pi / 4) : ℝ) : ℂ) * z ^ 2 +
          ((Real.pi * m : ℝ) : ℂ) * z + ((Real.pi / 8 : ℝ) : ℂ) by
        push_cast; rw [hA']; field_simp; linear_combination (-96 * (12 * L +
          Real.pi ^ 2 + 8 * Real.pi ^ 2 * m * z - 6 * Real.pi ^ 2 * z ^ 2 + 2 * D * Real.pi ^ 2 * z ^ 2)) * I_sq, re3]
    ring
  · intro hy
    have h' : |(-z).re| < 1 := by rwa [neg_re, abs_neg]
    have o : height z = -height (-z) := by rw [(height_symm hz).1, neg_neg]
    rw [action, o, height_dilog h', ext (-z) h' (by simpa using hy), lower,
      show Real.pi * I * -z = -(Real.pi * I * z) by ring]
    generalize cLiTwo (-exp (-(Real.pi * I * z))) = L
    rw [show -I * ((A + D : ℂ) / 2 * -(-(Real.pi * I / 4 * (-z) ^ 2) + Real.pi * I / 12 + I / Real.pi *
      L) - Real.pi * I * (A - D) / 8 * z ^ 2 + Real.pi * I * m * z) =
        ((-(3 / (2 * Real.pi)) : ℝ) : ℂ) * L + ((D * Real.pi / 4 : ℝ) : ℂ) * z ^ 2 +
          ((Real.pi * m : ℝ) : ℂ) * z + ((-(Real.pi / 8) : ℝ) : ℂ) by
        push_cast; rw [hA']; field_simp; linear_combination (-96 * (-(12 * L) -
          Real.pi ^ 2 + 8 * Real.pi ^ 2 * m * z + 2 * D * Real.pi ^ 2 * z ^ 2)) * I_sq, re3, hA]
    ring

end Complex.StateAxis
