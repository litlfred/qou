import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.Real.Irrational
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Data.Fin.VecNotation

/-!
# Irrationality and linear-independence statements for two QOU volumes

Conjecture audit, chunk C (2026-11-28): `conj:single-volume-irrationality` and
`conj:borel-zagier-qou-volumes`.

The earlier carriers (`QOU.Archimedean.SingleVolumeIrrationality`,
`QOU.Archimedean.BorelZagierQouVolumes`) took the volumes as free real fields,
so `√2`, `√3`, … inhabit them; they say nothing about knot volumes.  Here the
numbers are defined as explicit convergent series:

* `catalanConstant = ∑_{n ≥ 0} (-1)^n / (2n+1)^2` (Catalan's constant `G`);
* `clausenPiThird = ∑_{k ≥ 1} sin(kπ/3) / k^2` (the Clausen value `Cl₂(π/3)`).

By Thurston and Milnor, `Vol(S³ ∖ Borromean rings) = 8G` and
`Vol(S³ ∖ 4₁) = 2 Cl₂(π/3)`.  Those two identities are literature facts, not
proved here; the Lean statements below are about the series values.

Statements (no instance, nothing assumed):

* `BorromeanVolumeIrrational`: `8G` is irrational.  Equivalent to the
  irrationality of Catalan's constant (`borromeanVolumeIrrational_iff`),
  a well-known open problem.
* `FigureEightVolumeIrrational`: `2 Cl₂(π/3)` is irrational (open).
* `FigureEightBorromeanLinIndep`: `2 Cl₂(π/3)` and `8G` are ℚ-linearly
  independent (open; the `5₂` volume is left out because it has no
  series definition here yet).

`catalan_summable` and `clausenPiThird_summable` show the series converge, so
each `tsum` is the genuine sum and not the junk value `0`.
-/

namespace QOU.Transcendental.Volumes

open Real

/-- Catalan's constant `G = ∑_{n ≥ 0} (-1)^n / (2n+1)^2`. -/
noncomputable def catalanConstant : ℝ :=
  ∑' n : ℕ, (-1 : ℝ) ^ n / ((2 * (n : ℝ) + 1) ^ 2)

/-- The Clausen value `Cl₂(π/3) = ∑_{k ≥ 1} sin(kπ/3) / k^2`. -/
noncomputable def clausenPiThird : ℝ :=
  ∑' k : ℕ, Real.sin (((k : ℝ) + 1) * π / 3) / (((k : ℝ) + 1) ^ 2)

/-- `8G`, the Borromean-rings complement volume by Thurston. -/
noncomputable def volBorromeanSeries : ℝ := 8 * catalanConstant

/-- `2 Cl₂(π/3)`, the figure-eight complement volume by Milnor/Thurston. -/
noncomputable def volFigureEightSeries : ℝ := 2 * clausenPiThird

lemma summable_inv_succ_sq : Summable (fun n : ℕ => 1 / (((n : ℝ) + 1) ^ 2)) := by
  have h := (summable_nat_add_iff 1).mpr
    (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 2))
  simpa [Nat.cast_add, Nat.cast_one] using h

theorem catalan_summable :
    Summable (fun n : ℕ => (-1 : ℝ) ^ n / ((2 * (n : ℝ) + 1) ^ 2)) := by
  refine Summable.of_norm_bounded summable_inv_succ_sq (fun n => ?_)
  have hpos : (0 : ℝ) < ((n : ℝ) + 1) ^ 2 := by positivity
  have hle : ((n : ℝ) + 1) ^ 2 ≤ (2 * (n : ℝ) + 1) ^ 2 := by
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    nlinarith
  rw [norm_div, norm_pow, norm_neg, norm_one, one_pow, Real.norm_eq_abs,
    abs_of_pos (by positivity : (0 : ℝ) < (2 * (n : ℝ) + 1) ^ 2)]
  exact one_div_le_one_div_of_le hpos hle

theorem clausenPiThird_summable :
    Summable (fun k : ℕ => Real.sin (((k : ℝ) + 1) * π / 3) / (((k : ℝ) + 1) ^ 2)) := by
  refine Summable.of_norm_bounded summable_inv_succ_sq (fun k => ?_)
  have hpos : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [norm_div, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hpos]
  exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) hpos.le

/-- **Lean statement** of the Borromean half of `conj:single-volume-irrationality`:
    `8 G` is irrational. -/
def BorromeanVolumeIrrational : Prop := Irrational volBorromeanSeries

/-- **Lean statement** of the figure-eight half: `2 Cl₂(π/3)` is irrational. -/
def FigureEightVolumeIrrational : Prop := Irrational volFigureEightSeries

/-- **Lean statement** of the two-volume part of `conj:borel-zagier-qou-volumes`. -/
def FigureEightBorromeanLinIndep : Prop :=
  LinearIndependent ℚ ![volFigureEightSeries, volBorromeanSeries]

/-- The Borromean statement is exactly the irrationality of Catalan's constant. -/
theorem borromeanVolumeIrrational_iff :
    BorromeanVolumeIrrational ↔ Irrational catalanConstant := by
  unfold BorromeanVolumeIrrational volBorromeanSeries
  have h := irrational_ratCast_mul_iff (q := (8 : ℚ)) (x := catalanConstant)
  simpa using h

/-- The figure-eight statement is exactly the irrationality of `Cl₂(π/3)`. -/
theorem figureEightVolumeIrrational_iff :
    FigureEightVolumeIrrational ↔ Irrational clausenPiThird := by
  unfold FigureEightVolumeIrrational volFigureEightSeries
  have h := irrational_ratCast_mul_iff (q := (2 : ℚ)) (x := clausenPiThird)
  simpa using h

end QOU.Transcendental.Volumes
