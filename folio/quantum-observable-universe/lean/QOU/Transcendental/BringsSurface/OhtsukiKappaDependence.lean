import QOU.BringsSurface.DominationTowers
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.PairwiseDistinct
import QOU.Transcendental.MassTheory.HyperbolicVolumeTranscendence.ImpliesBorelZagier
import QOU.BringsSurface.OhtsukiKappaFormal
import QOU.Core.OhtsukiKappaDependence

/-!
# QOU.AlgebraicSubstrate.OhtsukiKappaDependence — real κ data on the graded tower: the archimedean step

The algebraic part of this module lives in `QOU.Core.OhtsukiKappaDependence` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `kappa1_4_1_eq_sym` (kept with it, because their statements or proofs are analytic or use it: `kappa1_4_1`, `kappa2_4_1`, `kappa2_4_1_eq_sym`, `kappa_4_1_relation`, `kappa_tail_annihilated`, `kappa1_4_1_pos`, `kappa2_4_1_pos`, `ohtsuki_4_1_grade_zero`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 kappa1_4_1_eq_sym
-/

namespace QOU.AlgebraicSubstrate

open QOU.Archimedean _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller _root_.DilogReflection _root_.BlochWignerLobachevsky

/-- `κ₁(4₁) = 11√3·π/108 ≈ 0.554216472404899`. -/
noncomputable def kappa1_4_1 : ℝ := 11 * Real.sqrt 3 * Real.pi / 108

/-- `κ₂(4₁) = 2π²/27 ≈ 0.731081807488100`. -/
noncomputable def kappa2_4_1 : ℝ := 2 * Real.pi ^ 2 / 27

theorem kappa1_4_1_eq_sym : kappa1_4_1 = kappa1Sym (Real.sqrt 3) Real.pi := rfl
theorem kappa2_4_1_eq_sym : kappa2_4_1 = kappa2Sym Real.pi := rfl

/-- **`288·κ₁² = 121·κ₂`** — an exact rational relation among the 4₁ Ohtsuki
tail coefficients. Verified symbolically against the witness closed forms. -/
theorem kappa_4_1_relation : 288 * kappa1_4_1 ^ 2 = 121 * kappa2_4_1 :=
  kappaSym_relation (Real.sqrt 3) Real.pi (Real.sq_sqrt (by norm_num))

/-- The same statement as an annihilator: `288x² − 121y` kills `(κ₁, κ₂)`, so
the tail coefficients are **algebraically dependent over `ℚ`**. -/
theorem kappa_tail_annihilated : 288 * kappa1_4_1 ^ 2 - 121 * kappa2_4_1 = 0 :=
  sub_eq_zero_of_eq kappa_4_1_relation

/-- Both tail coefficients are non-zero, so the dependence is not the trivial
one — `288x² − 121y` genuinely relates two non-degenerate quantities. -/
theorem kappa1_4_1_pos : 0 < kappa1_4_1 :=
  kappa1Sym_pos (Real.sqrt_pos.mpr (by norm_num)) Real.pi_pos

theorem kappa2_4_1_pos : 0 < kappa2_4_1 :=
  kappa2Sym_pos Real.pi_pos

/-- **The 4₁ tower has grade `0`.** Its leading coefficient is `Vol(4₁) ≠ 0`, so
by `grade_pos_iff_leading_vanishes` the grade cannot be positive — and grade `0`
is exactly the "no relation" reading.

This is the machinery of `DominationTowers` running on real data: the head is
read by the grade, the (dependent, arithmetic) tail is not. -/
theorem ohtsuki_4_1_grade_zero {κ : ℕ → ℝ} (h : κ 0 = vol_4_1) :
    ohtsukiVal κ = 0 := by
  have hne : κ 0 ≠ 0 := by rw [h]; exact vol_4_1_ne_zero
  by_contra hcon
  exact hne ((grade_pos_iff_leading_vanishes κ).mp
    (lt_of_le_of_ne (by simp) (Ne.symm hcon)))

end QOU.AlgebraicSubstrate
