import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.MajorantLe

/-!
# `HyperbolicMetricSeparation`, step 9 of 10: `dH_eq_zero_coord`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T3 dH_eq_zero_coord
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- **Horizontal separation (bean `qou-v8u3`).**  `dH x y = 0` forces every
coordinate of `x` and `y` to agree.  For the height coordinate this is
`dH_eq_zero_height`; here we run the calculus-of-variations bound on coordinate
`i`: for every admissible `γ`, `|y i − x i| ≤ (x₂ e^L)·L`, and `dH x y = 0` lets
`L → 0`, so `|y i − x i| = 0`. -/
theorem dH_eq_zero_coord {x y : E} (hx : x ∈ upperH) (h : dH x y = 0) (i : Fin 3) :
    (y) i = (x) i := by
  have hx2 : 0 < (x) 2 := hx
  -- it suffices to show |y i − x i| ≤ ε for every ε > 0
  have hkey : ∀ ε : ℝ, 0 < ε → |(y) i - (x) i| ≤ ε := by
    intro ε hε
    -- choose δ ∈ (0,1] with (x₂·e)·δ ≤ ε
    set A : ℝ := (x) 2 * Real.exp 1 with hA
    have hApos : 0 < A := mul_pos hx2 (Real.exp_pos _)
    set δ : ℝ := min 1 (ε / A) with hδ
    have hδpos : 0 < δ := lt_min one_pos (div_pos hε hApos)
    have hδ1 : δ ≤ 1 := min_le_left _ _
    have hδA : A * δ ≤ ε := by
      have : δ ≤ ε / A := min_le_right _ _
      calc A * δ ≤ A * (ε / A) := mul_le_mul_of_nonneg_left this (le_of_lt hApos)
        _ = ε := by field_simp
    -- from dH = 0 < ofReal δ, get an admissible γ with pathLenH γ < ofReal δ
    have hcpos : (0 : ℝ≥0∞) < ENNReal.ofReal δ := ENNReal.ofReal_pos.mpr hδpos
    have hexists : ∃ γ, ∃ _ : AdmissiblePath γ x y, pathLenH γ 0 1 < ENNReal.ofReal δ := by
      by_contra hcon
      push_neg at hcon
      have hle : ENNReal.ofReal δ ≤ dH x y := le_iInf₂ hcon
      rw [h] at hle
      exact absurd hle (not_le.mpr hcpos)
    obtain ⟨γ, hγ, hlt⟩ := hexists
    have hLfin : pathLenH γ 0 1 ≠ ∞ := ne_top_of_lt (hlt.trans_le le_top)
    -- realLen γ < δ  and ≥ 0
    have hLnn : 0 ≤ realLen γ := ENNReal.toReal_nonneg
    have hLlt : realLen γ < δ := by
      have := (ENNReal.toReal_lt_toReal hLfin (ENNReal.ofReal_ne_top)).mpr hlt
      rwa [ENNReal.toReal_ofReal (le_of_lt hδpos)] at this
    have hLle1 : realLen γ ≤ 1 := le_of_lt (hLlt.trans_le hδ1)
    -- bound the coordinate displacement
    have hbound := horizDisplacement_le hγ hLfin i
    have hmaj : (x) 2 * Real.exp (realLen γ) * realLen γ ≤ A * realLen γ := by
      rw [hA]; exact majorant_le (le_of_lt hx2) hLnn hLle1
    have hmono : A * realLen γ ≤ A * δ := mul_le_mul_of_nonneg_left (le_of_lt hLlt) (le_of_lt hApos)
    calc |(y) i - (x) i| ≤ (x) 2 * Real.exp (realLen γ) * realLen γ := hbound
      _ ≤ A * realLen γ := hmaj
      _ ≤ A * δ := hmono
      _ ≤ ε := hδA
  -- |y i − x i| ≤ 0, hence = 0
  have hnonpos : |(y) i - (x) i| ≤ 0 := by
    by_contra hpos
    push_neg at hpos
    have hhalf := hkey (|(y) i - (x) i| / 2) (by linarith)
    linarith
  have habs0 : |(y) i - (x) i| = 0 := le_antisymm hnonpos (abs_nonneg _)
  exact sub_eq_zero.mp (abs_eq_zero.mp habs0)

end QOU.Archimedean.HyperbolicMetric
