import QOU.Core.FiveTwoLevelSevenOrbit
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenAssembly.ReDeformedVNegOne
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.ReDVdyMulEqZeroOfReal
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge.CorrSumEqNegPiSq
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ExtendEqReCRogersL
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum

/-!
# `FiveTwoLevelSevenAssembly`, step 3 of 3: `sum_re_deformedV_at_neg_one`

Split from `QOU.Transcendental.Nuclear.FiveTwoLevelSevenAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_re_deformedV_at_neg_one
-/


namespace QOU.QBeta.FiveTwoLevelSevenAssembly

open QOU.MathlibExt QOU.QBeta.FiveTwoDeformedSaddle
open QOU.QBeta.FiveTwoExtendIdentification
open FiveTwoRogersExtend FiveTwoRogersReflection
open FiveTwoAbelFiveTerm


/-- **`Σⱼ Re V(−1, yⱼ) = −π²/2`** — the assembly.

Stated over the orbit of a root `x` of `x³ − 2x² − x + 1` in `(1/2, 1)`, which
is the shape `extended_sum` is stated in; `levelSeven_orbit_data` identifies the
negated orbit with the level-7 roots. -/
theorem sum_re_deformedV_at_neg_one {x : ℝ}
    (hx : x ^ 3 - 2 * x ^ 2 - x + 1 = 0) (hlo : 1 / 2 < x) (hhi : x < 1) :
    (deformedV (-1, ((((1 - x) / x : ℝ)) : ℂ))).re
      + (deformedV (-1, ((((-(1 / (1 - x))) : ℝ)) : ℂ))).re
      + (deformedV (-1, (((-x : ℝ)) : ℂ))).re
      = -Real.pi ^ 2 / 2 := by
  have hx0 : (0 : ℝ) < x := by linarith
  have h1x : (0 : ℝ) < 1 - x := by linarith
  obtain ⟨hr₁, hr₂, hr₃, hp0, hp1, hn₂, hn₃, hne₂, hne₃⟩ :=
    levelSeven_orbit_data hx (by linarith) hhi (mul_one_div_cancel hx0.ne')
      (mul_one_div_cancel h1x.ne')
  rw [mul_one_div] at hr₁ hp0 hp1
  -- the correction sums to −π²
  have hcorr := corr_sum_eq_neg_pi_sq hr₁ hr₂ hr₃ hp0 hp1 hn₂ hn₃ hne₂ hne₃
  -- the cyclotomic identity, transported to the analytic `L` by item 4
  have hsum := extended_sum hx hlo hhi
  -- every `extend` becomes `Re cRogersL` — item 4, at all six arguments
  have key : ∀ z : ℝ, z ≠ 0 → z ≠ 1 →
      extend (Real.pi ^ 2 / 6) rogersL z = (cRogersL ((z : ℝ) : ℂ)).re :=
    fun z h0 h1 => extend_eq_re_cRogersL h0 h1
  have hw1 : (0 : ℝ) < 1 / (1 - x) := by positivity
  have hw3 : (x - 1) / x < 0 := div_neg_of_neg_of_pos (by linarith) hx0
  have e1 := key (1 / (1 - x)) (ne_of_gt hw1) (by
    intro h; rw [div_eq_one_iff_eq (ne_of_gt h1x)] at h; linarith)
  have e2 := key (-(1 / (1 - x))) (by linarith) (by intro h; linarith)
  have e3 := key x (ne_of_gt hx0) (ne_of_lt hhi)
  have e4 := key (-x) (by linarith) (by intro h; linarith)
  have e5 := key ((x - 1) / x) (ne_of_lt hw3) (by intro h; linarith)
  -- `−((x−1)/x) = (1−x)/x`, which is in `(0,1)`, so it is neither `0` nor `1`
  have hflip : -((x - 1) / x) = (1 - x) / x := by ring
  have e6 := key (-((x - 1) / x))
    (by rw [hflip]; exact ne_of_gt hp0)
    (by rw [hflip]; exact ne_of_lt hp1)
  rw [e1, e2, e3, e4, e5, e6] at hsum
  -- `−((x−1)/x)` and `(1−x)/x` are the same number; align them in `hsum`
  rw [hflip] at hsum
  -- the three `V` splits
  have v1 := re_deformedV_neg_one ((1 - x) / x)
  have v2 := re_deformedV_neg_one (-(1 / (1 - x)))
  have v3 := re_deformedV_neg_one (-x)
  -- align the casts: `−↑z = ↑(−z)`, and `−((x−1)/x) = (1−x)/x`
  have c1 : -((((1 - x) / x : ℝ)) : ℂ) = ((((x - 1) / x : ℝ)) : ℂ) := by
    push_cast; ring
  have c2 : -(((-(1 / (1 - x)) : ℝ)) : ℂ) = (((1 / (1 - x) : ℝ)) : ℂ) := by
    push_cast; ring
  have c3 : -(((-x : ℝ)) : ℂ) = ((x : ℝ) : ℂ) := by push_cast; ring
  rw [c1] at v1
  rw [c2] at v2
  rw [c3] at v3
  rw [v1, v2, v3]
  linear_combination hsum + hcorr


end QOU.QBeta.FiveTwoLevelSevenAssembly
