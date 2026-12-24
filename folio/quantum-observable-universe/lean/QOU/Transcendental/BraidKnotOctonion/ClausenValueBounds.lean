/-
  Certified rational bounds on the Clausen value `Cl₂(π/3)` — the 4₁
  volume-value brick (bean qou-44ma).

  `Vol(4₁) = 2·Cl₂(π/3)` is transcendental (no elementary closed form); the
  repo carries its 30-digit decimal only as the APPROXIMATION carrier
  `VOL_4_1_decimal` with no formal link to the exact `VOL_4_1` (the qou-yf47
  statement repair). This file supplies the first machine-checked link:

    * `abs_Cl_2_pi_div_three_sub_le` — the series partial sum over the first
      24 terms (an exact rational multiple of `√3`, by the period-6 pattern
      `sin(kπ/3) ∈ {±√3/2, 0}`) approximates `Cl₂(π/3)` within `1/24`
      (crude tail: `|sin| ≤ 1` + the telescoping bound
      `Σ_{k>24} 1/k² ≤ 1/24`).
    * `abs_VOL_4_1_sub_decimal_lt` — hence `|VOL_4_1 − VOL_4_1_decimal| <
      1/10`, the first certified interval connecting the exact volume to its
      decimal carrier. (Tightening to more digits is a longer partial sum
      plus a sharper tail — same skeleton.)

  Archimedean (ℝ).

  -- Ref: [thurston1978] The geometry and topology of three-manifolds
  -- Ref: [zagier1986] DOI 10.1007/BFb0084581

Archimedean step: T2 `abs_Cl_2_pi_div_three_sub_le` (T2: a divided-power tower summed at a point, with a rate; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.
-/

import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecificLimits.Basic
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

namespace QOU.Knot

/-! The later statements are one per module under `ClausenValueBounds/`, in a chain whose end is
`QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsVOL41SubDecimalLt`. Names and namespaces are unchanged. -/

open Real

/-- The `k`-th term of the `Cl₂(π/3)` Fourier series. -/
noncomputable def cl2Term (k : ℕ) : ℝ :=
  Real.sin (((k : ℝ) + 1) * (π / 3)) / ((k : ℝ) + 1) ^ 2

theorem cl2_pi3_eq_tsum :
    ClausenFunctionMathlibFiller.Cl_2 (π / 3) = ∑' k, cl2Term k := rfl

end QOU.Knot
