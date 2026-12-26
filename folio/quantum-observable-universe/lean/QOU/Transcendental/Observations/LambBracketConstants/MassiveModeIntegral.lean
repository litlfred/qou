import QOU.Observations.LambBracketConstants
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The matching integral at every cutoff

The integral that compares a photon mass with a sharp cutoff.

Archimedean step: T2 massive_mode_integral
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.LambBracketConstants

open Real MeasureTheory intervalIntegral Set Filter Topology

/-- **The low-energy loop with a photon of mass `m`, exactly.** In `d` space dimensions the angular mean of the polarisation sum is `1 − k²/(dω²)`, longitudinal mode included, over `(d − 1)/d`; the integral up to `K` is closed. The real form of `matching_derivation`. -/
theorem massive_mode_integral {m K : ℝ} (hm : 0 < m) (d : ℝ) (hd : d ≠ 1) :
    ∫ k in (0:ℝ)..K, (d * k ^ 2 / √(m ^ 2 + k ^ 2) ^ 3 - k ^ 4 / √(m ^ 2 + k ^ 2) ^ 5) / (d - 1)
      = log ((K + √(m ^ 2 + K ^ 2)) / m) - K / √(m ^ 2 + K ^ 2) + (K / √(m ^ 2 + K ^ 2)) ^ 3 / (3 * (d - 1)) := by
  have hd' : d - 1 ≠ 0 := sub_ne_zero.2 hd
  have hw : ∀ k : ℝ, 0 < √(m ^ 2 + k ^ 2) := fun k => Real.sqrt_pos.2 (by positivity)
  have hw2 : ∀ k : ℝ, √(m ^ 2 + k ^ 2) ^ 2 = m ^ 2 + k ^ 2 := fun k => Real.sq_sqrt (by positivity)
  have hder : ∀ k ∈ uIcc (0:ℝ) K, HasDerivAt
      (fun k => log ((k + √(m ^ 2 + k ^ 2)) / m) - k / √(m ^ 2 + k ^ 2) + (k / √(m ^ 2 + k ^ 2)) ^ 3 / (3 * (d - 1)))
      ((d * k ^ 2 / √(m ^ 2 + k ^ 2) ^ 3 - k ^ 4 / √(m ^ 2 + k ^ 2) ^ 5) / (d - 1)) k := by
    intro k _
    have hq : HasDerivAt (fun k : ℝ => m ^ 2 + k ^ 2) (2 * k) k := by
      simpa using (hasDerivAt_pow 2 k).const_add (m ^ 2)
    have hs := hq.sqrt (by positivity : m ^ 2 + k ^ 2 ≠ 0)
    have hv := (hasDerivAt_id k).div hs (hw k).ne'
    have hpos : 0 < k + √(m ^ 2 + k ^ 2) := by
      have : |k| < √(m ^ 2 + k ^ 2) := by
        rw [← Real.sqrt_sq_eq_abs]; exact Real.sqrt_lt_sqrt (sq_nonneg _) (by nlinarith)
      linarith [neg_abs_le k]
    have ha := (((hasDerivAt_id k).add hs).div_const m).log (div_pos hpos hm).ne'
    have h := (ha.sub hv).add ((hv.pow 3).div_const (3 * (d - 1)))
    refine h.congr_deriv ?_
    have h2 := hw2 k
    have h0 := (hw k).ne'
    simp only [id, Pi.div_apply, Pi.add_apply, show 3 - 1 = 2 from rfl, Nat.cast_ofNat]
    have hp0 := hpos.ne'
    rw [add_comm] at hp0
    generalize √(m ^ 2 + k ^ 2) = w at *
    have hm2 : m ^ 2 = w ^ 2 - k ^ 2 := by linarith
    have e1 : (1 + 2 * k / (2 * w)) / m / ((k + w) / m) = 1 / w := by
      rw [add_comm] at hp0; field_simp; ring
    have e2 : (1 * w - k * (2 * k / (2 * w))) / w ^ 2 = 1 / w - k ^ 2 / w ^ 3 := by
      field_simp
    rw [e1, e2]
    field_simp
    ring
  rw [integral_eq_sub_of_hasDerivAt hder ?_]
  · simp [Real.sqrt_sq hm.le, div_self hm.ne']
  · refine Continuous.intervalIntegrable ?_ _ _
    refine Continuous.div_const (Continuous.sub ?_ ?_) _
    · exact Continuous.div (by fun_prop) (by fun_prop) fun k => (pow_pos (hw k) 3).ne'
    · exact Continuous.div (by fun_prop) (by fun_prop) fun k => (pow_pos (hw k) 5).ne'

end QOU.Observations.LambBracketConstants
