/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.SinPiCut
import QOU.Core.LogCutOrder

/-!
# QOU.Core.LogSinCut — `log (2 sin (rπ))` as a located cut (B3)

B3 of the shared log/trig cut of the archimedean-rewrite plan, stacked on `SinPiCut`
(B1, B2). For `r ∈ [1/6, 5/6]` the cut `sinPiCut r` has a lower probe `3/10` and an upper
probe `2`. The map `x ↦ log (2x)` is monotone, positive-argument and `2`-Lipschitz-in-the-
argument on `[3/10, 2]`, so `logSinCut r` is `applyMono` of it over `sinPiCut r`
(`LogCutOrder.logComp_monoOn`, `logComp_uniformOn`), located by `applyMono_located`.

* `sinPiCutHalf_lower_threeTenths`, `sinPiCut_lower_threeTenths`: a positive lower probe of `sin(rπ)`.
* `sinPiCut_upper_two`: the upper probe `2`.
* `logSinCut`, `logSinCut_located`, `logSinCut_reflect`.

No `sorry`, no axiom, no empirical input; no real number appears.
-/

namespace QOU.Core.LogSinCut

open QOU.Core.LawvereCut QOU.Core.CutApply QOU.Core.SinPiCut QOU.Core.TrigStep
open QOU.Core.ExpStep QOU.Core.PeriodTranscendenceCuts QOU.Core.LogCutOrder QOU.Core.OddModulus

theorem dpow_zero_val (a : ℚ) : γ.dpow 0 a = 1 := γ.dpow_zero Submodule.mem_top

theorem dpow_two_val (a : ℚ) : γ.dpow 2 a = a ^ 2 / 2 := by
  have h1 := succ_mul_γ 0 a
  have h2 := succ_mul_γ 1 a
  rw [dpow_zero_val] at h1
  push_cast at h1 h2
  have e1 : γ.dpow 1 a = a := by linarith
  rw [e1] at h2
  have : γ.dpow 2 a = a * a / 2 := by linarith
  rw [this]; ring

theorem dpow_four_val (a : ℚ) : γ.dpow 4 a = a ^ 4 / 24 := by
  have h1 := succ_mul_γ 0 a
  have h2 := succ_mul_γ 1 a
  have h3 := succ_mul_γ 2 a
  have h4 := succ_mul_γ 3 a
  rw [dpow_zero_val] at h1
  push_cast at h1 h2 h3 h4
  have e1 : γ.dpow 1 a = a := by linarith
  rw [e1] at h2
  have e2 : γ.dpow 2 a = a * a / 2 := by linarith
  rw [e2] at h3
  have e3 : γ.dpow 3 a = a * (a * a / 2) / 3 := by linarith
  rw [e3] at h4
  have : γ.dpow 4 a = a * (a * (a * a / 2) / 3) / 4 := by linarith
  rw [this]; ring

/-- A lower probe of `cos x` at `0 ≤ x ≤ 16/15`. -/
theorem cos_lower_threeTenths {x : ℚ} (h0 : 0 ≤ x) (h1 : x ≤ 16 / 15) :
    (trigCut 0 x).lower (3 / 10) := by
  refine (trigCut 0 x).lower_down _ _ ?_ (lower_probe 0 x 2)
  have hx : 2 * |x| ≤ ((2 * 2 + 0 : ℕ) : ℚ) := by
    rw [abs_of_nonneg h0]; push_cast; linarith
  rw [expRate_of_le x hx, abs_of_nonneg h0, dpow_four_val]
  have hT : T 0 2 x = 1 - x ^ 2 / 2 := by
    simp [T, Finset.sum_range_succ, dpow_zero_val, dpow_two_val]
    ring
  rw [hT]
  have hx2 : x ^ 2 ≤ (16 / 15) ^ 2 := by nlinarith
  have hx4 : x ^ 4 ≤ (16 / 15) ^ 4 := by
    have := pow_le_pow_left₀ h0 h1 4; exact this
  nlinarith

/-- `sin (rπ) ≥ 3/10` (as a lower probe) for `1/6 ≤ r ≤ 1/2`. -/
theorem sinPiCutHalf_lower_threeTenths {r : ℚ} (h0 : 1 / 6 ≤ r) (hr : r ≤ 1 / 2) :
    (sinPiCutHalf r hr).lower (3 / 10) := by
  refine ⟨-((1 / 2 - r) * (16 / 5)), ?_, ?_, 3 / 10, ?_, le_rfl⟩
  · exact ⟨16 / 5, piCut_upper_sixteen_fifths, by linarith⟩
  · nlinarith
  · have := cos_lower_threeTenths (x := (1 / 2 - r) * (16 / 5)) (by nlinarith) (by nlinarith)
    simpa using this

theorem sinPiCut_lower_threeTenths {r : ℚ} (h0 : 1 / 6 ≤ r) (h1 : r ≤ 5 / 6) :
    (sinPiCut r).lower (3 / 10) := by
  unfold sinPiCut
  split_ifs with h
  · exact sinPiCutHalf_lower_threeTenths h0 h
  · exact sinPiCutHalf_lower_threeTenths (by linarith) _

/-- `sin (rπ) ≤ 2` (as an upper probe) for `0 ≤ r ≤ 1/2`. -/
theorem sinPiCutHalf_upper_two {r : ℚ} (h0 : 0 ≤ r) (hr : r ≤ 1 / 2) :
    (sinPiCutHalf r hr).upper 2 := by
  refine ⟨0, ?_, le_rfl, 2, ?_, le_rfl⟩
  · exact ⟨3, piCut_lower_three, by nlinarith⟩
  · have := upper_probe 0 (-0) 1
    refine (trigCut 0 (-0)).upper_up _ _ ?_ this
    have hr0 : expRate (-0 : ℚ) (2 * 1 + 0) = 0 := by
      rw [expRate_of_le _ (by norm_num)]
      simp [abs_zero]
      have := γ.dpow_eval_zero (n := 2) (by norm_num)
      simpa using this
    rw [hr0]
    simp [T, dpow_zero_val]

theorem sinPiCut_upper_two {r : ℚ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : (sinPiCut r).upper 2 := by
  unfold sinPiCut
  split_ifs with h
  · exact sinPiCutHalf_upper_two h0 h
  · exact sinPiCutHalf_upper_two (by linarith) _

/-! ## The log cut -/

theorem double_monotoneOn : MonotoneOn (fun x : ℚ => 2 * x) (Set.Icc (3 / 10 : ℚ) 2) :=
  fun a _ b _ h => by linarith

theorem logDoubleMonoOn : Cut.MonoOn (fun x : ℚ => logCut (2 * x)) (3 / 10) 2 :=
  logComp_monoOn (P := fun x => 2 * x) double_monotoneOn (by norm_num)

/-- `log (2 sin (rπ))` as a cut. -/
noncomputable def logSinCut (r : ℚ) : Cut ℚ :=
  Cut.applyMono (fun x => logCut (2 * x)) (3 / 10) 2 logDoubleMonoOn (sinPiCut r)

theorem logSinCut_located {r : ℚ} (h0 : 1 / 6 ≤ r) (h1 : r ≤ 5 / 6) :
    (logSinCut r).Located := by
  refine Cut.applyMono_located _ logDoubleMonoOn
    (logComp_uniformOn (P := fun x => 2 * x) double_monotoneOn (by norm_num) (L := 2)
      (by norm_num) (fun a' b' _ h _ => by linarith))
    ⟨sinPiCut_lower_threeTenths h0 h1, sinPiCut_upper_two (by linarith) (by linarith)⟩
    (sinPiCut_located (by linarith) (by linarith))

theorem logSinCut_reflect {r : ℚ} (h0 : 0 ≤ r) (h1 : r ≤ 1) :
    logSinCut (1 - r) = logSinCut r := by
  unfold logSinCut
  rw [sinPiCut_reflect h0 h1]

end QOU.Core.LogSinCut
