/-
  E5d — the figure-eight volume-conjecture limit, machine-proved (the final
  squeeze of the saddle program, milestone qou-cpfn).

  Assembles, sorry-free:
    E1   (log sup ≤ log Σ ≤ log N + log sup)       [FigureEightVolumeSaddle]
    E5a  (log kashaevProd = 2·Riemann sum)        [FigureEightVolumeSaddle]
    E5c  (all-k uniform deviation ≤ E(N) → 0)     [Clausen: abs_deviation_le,
                                                    tendsto_master_error]
    E2/E3 (Cl₂ global min = −Cl₂(π/3) at 5π/3)    [Clausen + Saddle]
  into the Kashaev–Murakami–Murakami limit for the figure-eight knot:

    (2π/N) · log ⟨4₁⟩_N  →  2·Cl₂(π/3)  =  Vol(4₁)     (N → ∞)

  Upper envelope: log kashaev ≤ log N + log sup ≤ log N + 2·S(k₀), and the
  deviation bound + the Cl₂ minimum push (2π/N)·2·S(k₀) ≤ 2Cl₂(π/3) + 4E(N).
  Lower envelope: the single grid term at k* = ⌊5N/6⌋ (the saddle x = 5/6)
  gives (2π/N)·log kashaev ≥ 4F(k*π/N) − 4E(N) → 2Cl₂(π/3) by continuity of
  `clausen` at 5π/3 and Cl₂(5π/3) = −Cl₂(π/3).

  This DISCHARGES the `VolumeConjecture41` literature sorry (the Andersen–
  Hansen / Ohtsuki theorem, with the honest exact target `VOL_4_1 = 2·Cl₂(π/3)`
  after the qou-yf47 statement repair): `FigureEightVolumeLiterature.lean` now
  supplies the instance from `tendsto_log_kashaev_vol` with no sorry.

  Archimedean (ℝ).

  -- Ref: [kashaev1997] https://doi.org/10.1007/BF01239527
  -- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
  -- Ref: [andersen-hansen2006] https://doi.org/10.1142/S0218216506004555
-/

import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths

namespace QOU.Knot.FigureEightVolume

/-! Archimedean step: T3 `masterErr_nonneg`. The remaining 6 statement(s) of this file are one per module in the `FigureEightVolumeSqueeze/` chain; import `QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol` for all of them. -/

open Real

/-- The E5c-4 master deviation error
    `E(N) = |F(π/N)| + (π/N)|f(π/N)| + 7·(π/N)(|f(π/N)| + log 2)` — the
    k-independent bound of `abs_deviation_le`, packaged as a named function
    for the squeeze. -/
noncomputable def masterErr (N : ℕ) : ℝ :=
  |(-clausen (2 * (π / N)) / 2)|
    + (π / N) * |Real.log (2 * Real.sin (π / N))|
    + 7 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2))

theorem masterErr_nonneg (N : ℕ) : 0 ≤ masterErr N := by
  unfold masterErr
  have h1 : (0:ℝ) ≤ π / N := by positivity
  have h2 : (0:ℝ) ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have h3 := abs_nonneg (-clausen (2 * (π / N)) / 2)
  have h4 := abs_nonneg (Real.log (2 * Real.sin (π / N)))
  nlinarith [mul_nonneg h1 h4, mul_nonneg h1 (add_nonneg h4 h2)]


end QOU.Knot.FigureEightVolume
