import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence

/-!
# The decimal-literal volume carriers cannot hold (conjecture audit, chunk C follow-up)

`QOU.Archimedean.SingleVolumeIrrational` and `QOU.Archimedean.BorelZagierQOU`
(`HyperbolicVolumeTranscendence.lean`) state irrationality and ℚ-linear
independence for `vol_4_1` and `vol_5_2`.  Both of those are decimal literals,
`2.029883212819307250042405` and `2.82812208833078`, hence rational numbers.
So `vol_4_1` is not irrational, and `vol_5_2 · vol_4_1 − vol_4_1 · vol_5_2 = 0`
is a non-trivial rational relation.  Neither class can have an instance.

The well-posed statements are `QOU.Transcendental.Volumes.QOUVolumesIrrational`
and `QOUVolumesLinIndep`, which use exact numbers (`2 Cl₂(π/3)` as a series,
`3 D(z)` with `z³ − z² + 1 = 0`, and `8G`).  Their `catalanConstant` is the same
series as `catalan_G` here, so the Borromean entries agree; the bridge is not
stated in Lean because `VolumeIrrationalityStatements` (through
`ClausenFunctionMathlibFiller`) and this module's import cone both declare
`ClausenFunctionMathlibFiller.Vol_Borromean`, so they cannot be imported together.
-/

namespace QOU.Audit.ChunkC

open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

theorem vol_4_1_eq_rat : vol_4_1 = ((2029883212819307250042405 / 10 ^ 24 : ℚ) : ℝ) := by
  unfold vol_4_1 QOU.KnotRegistry.figureEightEntry
  simp only [QOU.KnotTheory.vol_figure_eight]
  push_cast; norm_num

theorem vol_5_2_eq_rat : vol_5_2 = ((282812208833078 / 10 ^ 14 : ℚ) : ℝ) := by
  unfold vol_5_2
  push_cast; norm_num

/-- `vol_4_1` is a rational number. -/
theorem not_irrational_vol_4_1 : ¬ Irrational vol_4_1 := by
  rw [vol_4_1_eq_rat]; exact fun h => h.ne_rat _ rfl

/-- `SingleVolumeIrrational` has no instance. -/
theorem not_singleVolumeIrrational (h : SingleVolumeIrrational) : False :=
  not_irrational_vol_4_1 h.vol_4_1_irrational

/-- `BorelZagierQOU` has no instance: `a₁ = vol_5_2`, `a₂ = −vol_4_1`, `a₃ = 0`
    (both rational) is a non-trivial vanishing combination. -/
theorem not_borelZagierQOU (h : BorelZagierQOU) : False := by
  set r₁ : ℚ := 2029883212819307250042405 / 10 ^ 24
  set r₂ : ℚ := 282812208833078 / 10 ^ 14
  have h₁ : vol_4_1 = (r₁ : ℝ) := vol_4_1_eq_rat
  have h₂ : vol_5_2 = (r₂ : ℝ) := vol_5_2_eq_rat
  have := h.linear_independent r₂ (-r₁) 0 (by rw [h₁, h₂]; push_cast; ring)
  have hr : r₂ ≠ 0 := by norm_num [r₂]
  exact hr this.1

end QOU.Audit.ChunkC
