import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtPot
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.LhsLogDerivPos
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.OneSubExpnegPos
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveHasDerivAt

/-! Step of `QOU.Transcendental.MathlibExt.TwoPowerCurveArea`: `IsPowerCurve.hasDerivAt_pot`. -/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- `n G(a, b) - G(na, nb)` is a primitive of `(n² - n) b` along the curve. -/
theorem IsPowerCurve.hasDerivAt_pot {n : ℝ} (hn : 1 < n) {b : ℝ → ℝ} (h : IsPowerCurve n b) {a : ℝ}
    (ha : 0 < a) :
    HasDerivAt (fun s => n * pot s (b s) - pot (n * s) (n * b s)) ((n ^ 2 - n) * b a) a := by
  -- `dG = (a + κ b) dκ/(κ(1-κ)) - b da`, with `T = e^{-a}`, `Z = e^{-b}`, `κ = (1-T)Z/(1+Z)`
  have pot_algebra : ∀ {T Z κ : ℝ}, 1 - T ≠ 0 → 1 + Z ≠ 0 → 1 + T * Z ≠ 0 →
      κ * (1 + Z) = (1 - T) * Z → ∀ a b b' : ℝ,
      a * T / (1 - T) - b * Z / (1 + Z) * b' + (a + b) * (T * Z) / (1 + T * Z) * (1 + b')
          - (b + a * b')
        = (a + κ * b) * (T / (1 - T) - b' / (1 + Z)) / (1 - κ) - b := by
    intro T Z κ hT hZ hTZ hκ a b b'
    have h : κ = (1 - T) * Z / (1 + Z) := by rw [eq_div_iff hZ, hκ]
    have h1 : 1 - κ = (1 + T * Z) / (1 + Z) := by rw [h]; field_simp; ring
    rw [h1, h]
    field_simp
    ring
  obtain ⟨hb0, hrel⟩ := h a ha
  have hn0 : 0 < n := zero_lt_one.trans hn
  have hd := h.hasDerivAt hn ha
  have hne := (lhsLog_deriv_pos hn hb0.le).ne'
  set b' := (n / (1 + exp (-(n * b a))) - 1 / (1 + exp (-b a)))⁻¹
      * (n * exp (-(n * a)) / (1 - exp (-(n * a))) - exp (-a) / (1 - exp (-a))) with hb'
  have hL : n * (exp (-(n * a)) / (1 - exp (-(n * a))) - b' / (1 + exp (-(n * b a))))
      = exp (-a) / (1 - exp (-a)) - b' / (1 + exp (-b a)) := by
    have : (n / (1 + exp (-(n * b a))) - 1 / (1 + exp (-b a))) * b'
        = n * exp (-(n * a)) / (1 - exp (-(n * a))) - exp (-a) / (1 - exp (-a)) := by
      rw [hb', mul_inv_cancel_left₀ hne]
    linear_combination -this
  have d1 := _root_.TwoPowerCurve.hasDerivAt_pot one_pos ha hb0 hd
  have d2 := _root_.TwoPowerCurve.hasDerivAt_pot hn0 ha hb0 hd
  simp only [one_mul] at d1
  refine ((d1.const_mul n).sub d2).congr_deriv ?_
  have h1 := one_sub_expneg_pos ha
  have h2 := one_sub_expneg_pos (mul_pos hn0 ha)
  have z1 := exp_pos (-b a)
  have z2 := exp_pos (-(n * b a))
  have t1 := exp_pos (-a)
  have t2 := exp_pos (-(n * a))
  have e1 : exp (-(a + b a)) = exp (-a) * exp (-b a) := by rw [← exp_add]; ring_nf
  have e2 : exp (-(n * a + n * b a)) = exp (-(n * a)) * exp (-(n * b a)) := by
    rw [← exp_add]; ring_nf
  have y1 : exp (b a) = (exp (-b a))⁻¹ := by rw [exp_neg, inv_inv]
  have y2 : exp (n * b a) = (exp (-(n * b a)))⁻¹ := by rw [exp_neg, inv_inv]
  rw [y1, y2] at hrel
  rw [e1, e2]
  generalize exp (-b a) = Z at *
  generalize exp (-(n * b a)) = Z' at *
  generalize exp (-a) = T at *
  generalize exp (-(n * a)) = T' at *
  clear_value b'
  set κ := (1 - T) * Z / (1 + Z) with hκ
  have k1 : κ * (1 + Z) = (1 - T) * Z := by rw [hκ]; field_simp
  have k2 : κ * (1 + Z') = (1 - T') * Z' := by
    rw [hκ]; field_simp at hrel ⊢; linear_combination hrel
  have p1 := pot_algebra h1.ne' (by positivity) (by positivity) k1 a (b a) b'
  have p2' : n * a * T' / (1 - T') - n * b a * Z' / (1 + Z') * b'
      + (n * a + n * b a) * (T' * Z') / (1 + T' * Z') * (1 + b') - n * (b a + a * b')
      = (a + κ * b a) * (T / (1 - T) - b' / (1 + Z)) / (1 - κ) - n * b a := by
    have q := pot_algebra h2.ne' (by positivity) (by positivity) k2 (n * a) (n * b a) b'
    rw [← hL]
    linear_combination q
  rw [p2']
  linear_combination n * p1

end TwoPowerCurve
