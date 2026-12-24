import Mathlib.Analysis.MellinTransform
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The Mellin transform of `max(t - 1, 0)`

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 hasMellin_max
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- For `Re s > 1` the integral converges and equals `1/(s - 1) - 1/s`. -/
theorem hasMellin_max {s : ℂ} (hs : 1 < s.re) :
    MeasureTheory.IntegrableOn (fun t : ℝ => (t : ℂ) ^ (-s - 1) • ((max (t - 1) 0 : ℝ) : ℂ)) (Ioi 0) ∧
      ∫ t : ℝ in Ioi 0, (t : ℂ) ^ (-s - 1) • ((max (t - 1) 0 : ℝ) : ℂ) = 1 / (s - 1) - 1 / s := by
  set G : ℝ → ℂ := fun t => (t : ℂ) ^ (-s) - (t : ℂ) ^ (-s - 1)
  have hG1 : IntegrableOn (fun t : ℝ => (t : ℂ) ^ (-s)) (Ioi 1) :=
    integrableOn_Ioi_cpow_of_lt (by simpa) one_pos
  have hG2 : IntegrableOn (fun t : ℝ => (t : ℂ) ^ (-s - 1)) (Ioi 1) :=
    integrableOn_Ioi_cpow_of_lt (by simp; linarith) one_pos
  have hcongr : EqOn (fun t : ℝ => (t : ℂ) ^ (-s - 1) • ((max (t - 1) 0 : ℝ) : ℂ))
      ((Ioi 1).indicator G) (Ioi 0) := fun t ht => by
    have ht0 : (t : ℂ) ≠ 0 := by exact_mod_cast (show t ≠ 0 from (ne_of_gt ht))
    rcases lt_or_ge 1 t with h | h
    · rw [indicator_of_mem (show t ∈ Ioi 1 from h)]
      simp only [G, smul_eq_mul, max_eq_left (sub_nonneg.2 h.le)]
      rw [cpow_sub _ _ ht0, cpow_one]; push_cast; field_simp
    · rw [indicator_of_notMem (by simpa using h)]
      simp [max_eq_right (sub_nonpos.2 h)]
  have h0 : s ≠ 0 := fun h => by simp [h] at hs; linarith
  have h1 : s - 1 ≠ 0 := fun h => by rw [sub_eq_zero.1 h] at hs; simp at hs
  constructor
  · exact ((integrable_indicator_iff measurableSet_Ioi).2 (hG1.sub hG2)).integrableOn.congr_fun
      hcongr.symm measurableSet_Ioi
  · rw [setIntegral_congr_fun measurableSet_Ioi hcongr,
      setIntegral_indicator measurableSet_Ioi, inter_eq_right.2 (Ioi_subset_Ioi zero_le_one),
      integral_sub hG1 hG2, integral_Ioi_cpow_of_lt (by simpa) one_pos,
      integral_Ioi_cpow_of_lt (by simp; linarith) one_pos]
    have h2 : -s + 1 ≠ 0 := fun h => h1 (by linear_combination -h)
    simp only [ofReal_one, one_cpow, sub_add_cancel]
    field_simp; ring

end SummatoryContinuation
