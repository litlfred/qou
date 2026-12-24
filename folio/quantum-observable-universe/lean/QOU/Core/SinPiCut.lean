/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Core.TrigStep
import QOU.Core.PeriodTranscendenceCuts
import QOU.Core.CutArithmeticSigned
import QOU.Core.CutLeOrder

/-!
# QOU.Core.SinPiCut — `sin(rπ)` as a located cut, `r ∈ [0, 1]`

Owner, 2026-12-06 ("A: build the cut"). B1 and B2 of the shared log/trig cut of the
archimedean-rewrite plan. `TrigStep.sinCut_monoOn` reaches only `x² ≤ 2`, short of `π/2`.
Here `sin(rπ) = cos((1/2 − r)π)` for `r ∈ [0, 1/2]`, and `cos` is decreasing on `[0, √6]`
(`cosCut_neg_monoOn`), so the cut is `applyMono` of `x ↦ cos(−x)` over the cut
`−((1/2 − r)·π)`. For `r ∈ [1/2, 1]` the reflection `sin(rπ) = sin((1 − r)π)` defines it.

* `piCut_lower_three`, `piCut_upper_sixteen_fifths`: the probes `3 < π < 16/5`.
* `cosNegCut_uniformOn`: the uniform modulus of `x ↦ cos(−x)`.
* `sinPiCutHalf r`, `sinPiCutHalf_located`: the cut for `r ∈ [0, 1/2]`.
* `sinPiCut r`: all `r ∈ [0, 1]` (reflection).

No `sorry`, no axiom, no empirical input; no real number appears.
-/

namespace QOU.Core.SinPiCut

open QOU.Core.LawvereCut QOU.Core.CutLimit QOU.Core.ArchimedeanStep QOU.Core.ExpStep
open QOU.Core.CutApply QOU.Core.OddModulus QOU.Core.TrigStep QOU.Core.OddPowerStep
open QOU.Core.PeriodTranscendenceCuts Finset

/-! ## Probes of `π` -/

theorem piCut_lower_of_stage (n : ℕ) :
    piCut.lower (piStep.realStage n - piStep.rate n) := by
  refine ⟨n, fun m hm => ?_⟩
  have := (abs_le.mp (piStep.tail n m hm)).1
  simp only [AdelicStep.realStage] at this ⊢
  linarith

theorem piCut_upper_of_stage (n : ℕ) :
    piCut.upper (piStep.realStage n + piStep.rate n) := by
  refine ⟨n, fun m hm => ?_⟩
  have := (abs_le.mp (piStep.tail n m hm)).2
  simp only [AdelicStep.realStage] at this ⊢
  linarith

theorem piCut_lower_three : piCut.lower 3 := by
  refine piCut.lower_down _ _ ?_ (piCut_lower_of_stage 6)
  rw [piStep_realStage]
  show _ ≤ _ - oddRate 8 (1 / 2) 6
  norm_num [Finset.sum_range_succ, arctanCoeff, oddRate]

theorem piCut_upper_sixteen_fifths : piCut.upper (16 / 5) := by
  refine piCut.upper_up _ _ ?_ (piCut_upper_of_stage 6)
  rw [piStep_realStage]
  show _ + oddRate 8 (1 / 2) 6 ≤ _
  norm_num [Finset.sum_range_succ, arctanCoeff, oddRate]

/-! ## Uniform modulus of `x ↦ cos(−x)` -/

theorem cosNegCut_uniformOn (lo hi : ℚ) :
    Cut.UniformOn (fun x => trigCut 0 (-x)) lo hi := by
  set X := max |lo| |hi|
  have hin : ∀ y, lo ≤ y → y ≤ hi → |-y| ≤ X := fun y h1 h2 => by
    rw [abs_neg]; exact abs_le_max_abs_abs h1 h2
  intro ε hε
  set L := expRate X 0 + 1
  have hL0 : 0 < L := by
    have : 0 ≤ expRate X 0 := by
      have := sum_Ico_absTerm_le X (le_refl 0); simpa using this
    linarith
  obtain ⟨n1, hn1⟩ := expRate_small X (ε / 3) (by positivity)
  set n := n1 + expIndex X
  have hn : expRate X (2 * n + 0) < ε / 3 :=
    lt_of_le_of_lt (expRate_anti X (by omega)) hn1
  have hidx : expIndex X ≤ 2 * n + 0 := by omega
  refine ⟨ε / 3 / L, by positivity, fun a' b' h1 h2 h3 h4 => ?_⟩
  have ha := hin a' h1 (h2.trans h3)
  have hb := hin b' (h1.trans h2) h3
  refine ⟨_, _, lower_probe 0 (-a') n, upper_probe 0 (-b') n, ?_⟩
  have hlip := abs_T_sub_le 0 ha hb n
  have hdist : |(-b') - (-a')| ≤ ε / 3 / L := by
    rw [show (-b') - (-a') = -(b' - a') by ring, abs_neg, abs_of_nonneg (by linarith)]; exact h4
  have hstage : T 0 n (-b') - T 0 n (-a') ≤ ε / 3 := by
    have e1 : expRate X 0 * |(-b') - (-a')| ≤ L * (ε / 3 / L) :=
      mul_le_mul (by linarith) hdist (abs_nonneg _) hL0.le
    rw [mul_div_cancel₀ _ hL0.ne'] at e1
    linarith [(abs_le.mp hlip).2]
  have r1 := expRate_le_of_abs ha hidx
  have r2 := expRate_le_of_abs hb hidx
  linarith

/-! ## `sin(rπ)` for `r ∈ [0, 1/2]` -/

/-- The cut `−((1/2 − r)·π)`. -/
noncomputable def argHalf (r : ℚ) (hr : r ≤ 1 / 2) : Cut ℚ :=
  QOU.Core.CutArithmeticSigned.Cut.neg (QOU.Core.CutArithmeticSigned.Cut.smul (1 / 2 - r) (by linarith) piCut)

theorem argHalf_located (r : ℚ) (hr : r ≤ 1 / 2) : (argHalf r hr).Located :=
  QOU.Core.CutArithmeticSigned.Cut.neg_located (QOU.Core.CutArithmeticSigned.Cut.smul_located _ _ piCut_located)

theorem argHalf_inInterval {r : ℚ} (h0 : 0 ≤ r) (hr : r ≤ 1 / 2) :
    Cut.InInterval (argHalf r hr) (-8 / 5) 0 := by
  constructor
  · show (QOU.Core.CutArithmeticSigned.Cut.smul (1 / 2 - r) (by linarith) piCut).upper (-(-8 / 5))
    refine ⟨16 / 5, piCut_upper_sixteen_fifths, ?_⟩
    nlinarith
  · show (QOU.Core.CutArithmeticSigned.Cut.smul (1 / 2 - r) (by linarith) piCut).lower (-0)
    refine ⟨3, piCut_lower_three, ?_⟩
    nlinarith

/-- **`sin(rπ)` for `r ∈ [0, 1/2]`**, as `cos((1/2 − r)π)` read through the decreasing
cut map `x ↦ cos(−x)`. -/
noncomputable def sinPiCutHalf (r : ℚ) (hr : r ≤ 1 / 2) : Cut ℚ :=
  Cut.applyMono (fun x => trigCut 0 (-x)) (-8 / 5) 0
    (cosCut_neg_monoOn (by norm_num) le_rfl) (argHalf r hr)

theorem sinPiCutHalf_located {r : ℚ} (h0 : 0 ≤ r) (hr : r ≤ 1 / 2) :
    (sinPiCutHalf r hr).Located :=
  Cut.applyMono_located _ _ (cosNegCut_uniformOn _ _) (argHalf_inInterval h0 hr)
    (argHalf_located r hr)

/-- **`sin(rπ)` for `r ∈ [0, 1]`**: reflection `r ↦ 1 − r` above `1/2`. -/
noncomputable def sinPiCut (r : ℚ) : Cut ℚ :=
  if h : r ≤ 1 / 2 then sinPiCutHalf r h
  else sinPiCutHalf (1 - r) (by linarith [not_le.mp h])

theorem sinPiCut_located {r : ℚ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : (sinPiCut r).Located := by
  unfold sinPiCut
  split_ifs with h
  · exact sinPiCutHalf_located h0 h
  · exact sinPiCutHalf_located (by linarith) _

/-- Reflection as a cut equality. -/
theorem sinPiCut_reflect {r : ℚ} (h0 : 0 ≤ r) (h1 : r ≤ 1) : sinPiCut (1 - r) = sinPiCut r := by
  unfold sinPiCut
  by_cases h : r ≤ 1 / 2
  · by_cases h' : r = 1 / 2
    · subst h'; norm_num
    · have : ¬ (1 - r ≤ 1 / 2) := by
        intro hh; apply h'; linarith
      rw [dif_neg this, dif_pos h]; simp
  · have : 1 - r ≤ 1 / 2 := by linarith [not_le.mp h]
    rw [dif_pos this, dif_neg h]

/-! ## `sin(rπ)` for `r ∈ [0, 2]`, signed -/

/-- `sin(rπ)` for `r ∈ [0, 2]`: `sin((r−1)π) = −sin(rπ)` above `1`. -/
noncomputable def sinPiCut2 (r : ℚ) : Cut ℚ :=
  if r ≤ 1 then sinPiCut r
  else QOU.Core.CutArithmeticSigned.Cut.neg (sinPiCut (r - 1))

theorem sinPiCut2_located {r : ℚ} (h0 : 0 ≤ r) (h2 : r ≤ 2) : (sinPiCut2 r).Located := by
  unfold sinPiCut2
  split_ifs with h
  · exact sinPiCut_located h0 h
  · exact QOU.Core.CutArithmeticSigned.Cut.neg_located
      (sinPiCut_located (by linarith [not_le.mp h]) (by linarith))

/-- `cos(rπ) = sin((1/2 + r)π)` for `r ∈ [−1/2, 3/2]`. -/
noncomputable def cosPiCut2 (r : ℚ) : Cut ℚ := sinPiCut2 (1 / 2 + r)

theorem cosPiCut2_located {r : ℚ} (h0 : -1 / 2 ≤ r) (h2 : r ≤ 3 / 2) :
    (cosPiCut2 r).Located := sinPiCut2_located (by linarith) (by linarith)

end QOU.Core.SinPiCut
