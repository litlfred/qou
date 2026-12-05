import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.PSeries
import Mathlib.RingTheory.Real.Irrational
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Polynomial.Roots
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky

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
  independent (open).
* `volFiveTwoBloch`: three times the Bloch–Wigner dilogarithm
  `D = BlochWigner_lob` summed over the roots of `z³ − z² + 1` in the upper
  half plane.  That cubic has one real root and one conjugate pair, so the sum
  has exactly one term, `z ≈ 0.87744 + 0.74486 i`, and `3 D(z) = 2.82812…`,
  the volume of `S³ ∖ 5₂` (three ideal tetrahedra of shape `z`; Neumann–Zagier,
  SnapPea).  The one-term count and the volume identity are cited, not proved.
* `FiveTwoVolumeIrrational`, `QOUVolumesIrrational` (all three irrational) and
  `QOUVolumesLinIndep` (all three ℚ-linearly independent): the full statements
  of the two conjectures.  `QOUVolumesLinIndep.twoVolumes` shows the
  three-volume statement implies the two-volume one.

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

open Polynomial in
/-- The 5₂ shape cubic `z³ − z² + 1` over `ℂ`. -/
noncomputable def fiveTwoShapeCubic : ℂ[X] := X ^ 3 - X ^ 2 + 1

/-- `3 · Σ D(z)` over the roots `z` of `z³ − z² + 1` with `Im z > 0`; this is
    `Vol(S³ ∖ 5₂) = 2.82812…` (one root, cited). -/
noncomputable def volFiveTwoBloch : ℝ :=
  3 * ∑ z ∈ ((fiveTwoShapeCubic.aroots ℂ).toFinset.filter (fun z => 0 < z.im)),
    BlochWignerLobachevsky.BlochWigner_lob z

/-- **Lean statement** of the `5₂` part of `conj:single-volume-irrationality`. -/
def FiveTwoVolumeIrrational : Prop := Irrational volFiveTwoBloch

/-- **Lean statement** of `conj:single-volume-irrationality`: the three volumes
    `2 Cl₂(π/3)`, `3 D(z_{5₂})` and `8G` are each irrational. -/
def QOUVolumesIrrational : Prop :=
  FigureEightVolumeIrrational ∧ FiveTwoVolumeIrrational ∧ BorromeanVolumeIrrational

/-- **Lean statement** of `conj:borel-zagier-qou-volumes`: the three volumes are
    linearly independent over `ℚ`. -/
def QOUVolumesLinIndep : Prop :=
  LinearIndependent ℚ ![volFigureEightSeries, volFiveTwoBloch, volBorromeanSeries]

/-- The three-volume independence implies the two-volume one. -/
theorem QOUVolumesLinIndep.twoVolumes (h : QOUVolumesLinIndep) :
    FigureEightBorromeanLinIndep := by
  unfold QOUVolumesLinIndep at h
  unfold FigureEightBorromeanLinIndep
  have hf : Function.Injective (![0, 2] : Fin 2 → Fin 3) := by decide
  have := h.comp _ hf
  convert this using 1
  funext i
  fin_cases i <;> rfl

end QOU.Transcendental.Volumes
