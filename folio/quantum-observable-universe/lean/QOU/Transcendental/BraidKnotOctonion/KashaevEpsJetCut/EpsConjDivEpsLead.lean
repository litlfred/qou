/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevEpsJetCut

/-!
# `KashaevEpsJetCut`, step 2 of 3: `epsConj_div_epsLead`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevEpsJetCut` so that each module carries one
archimedean step. The overview is in `KashaevEpsJetCut.lean`.

Archimedean step: T2 epsConj_div_epsLead
-/

set_option autoImplicit false

namespace QOU.Knot.FigureEightVolume

open Real QOU.Core.FourOneEpsJet

/-- `conj / lead = e^{−N·Vol/π}`. -/
theorem epsConj_div_epsLead {N : ℕ} (hN : 0 < N) :
    epsConj N / epsLead N = Real.exp (-((N : ℝ) * VOL_4_1 / π)) := by
  have h3 : (0 : ℝ) < (3 : ℝ) ^ (-(1 : ℝ) / 4) := Real.rpow_pos_of_pos (by norm_num) _
  have hNr : (0 : ℝ) < (N : ℝ) * Real.sqrt N := by
    have : (0 : ℝ) < N := by exact_mod_cast hN
    positivity
  unfold epsConj epsLead
  rw [mul_div_mul_left _ _ (ne_of_gt (mul_pos h3 hNr)), ← Real.exp_sub]
  congr 1
  field_simp
  ring

end QOU.Knot.FigureEightVolume
