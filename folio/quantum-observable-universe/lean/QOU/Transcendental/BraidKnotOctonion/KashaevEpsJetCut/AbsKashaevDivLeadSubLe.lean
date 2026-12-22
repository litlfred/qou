/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevEpsJetCut.EpsConjDivEpsLead

/-!
# `KashaevEpsJetCut`, step 3 of 3: `abs_kashaev_div_lead_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevEpsJetCut` so that each module carries one
archimedean step. The overview is in `KashaevEpsJetCut.lean`.

Archimedean step: T2 abs_kashaev_div_lead_sub_le
-/

set_option autoImplicit false

namespace QOU.Knot.FigureEightVolume

open Real QOU.Core.FourOneEpsJet

/-- **Relative form.** Under the hypothesis, for `N ≥ max N₀ 1`,
`|⟨4₁⟩_N/lead − Φ₁^{<n₁} − Φ₀^{<n₀}/lead| ≤ C·e^{−N·Vol/π}`. -/
theorem abs_kashaev_div_lead_sub_le {C : ℝ} {N₀ : ℕ} (H : KashaevOptimalTruncation41 C N₀)
    {N : ℕ} (hN : N₀ ≤ N) (hN1 : 0 < N) :
    |kashaev N / epsLead N - epsJetPartial (jetOrder N) (2 * π / N)
        - trivialPartial (trivialOrder N) (2 * π / N) / epsLead N|
      ≤ C * Real.exp (-((N : ℝ) * VOL_4_1 / π)) := by
  have hL : 0 < epsLead N := by
    have h3 : (0 : ℝ) < (3 : ℝ) ^ (-(1 : ℝ) / 4) := Real.rpow_pos_of_pos (by norm_num) _
    have : (0 : ℝ) < N := by exact_mod_cast hN1
    unfold epsLead; positivity
  have key : kashaev N / epsLead N - epsJetPartial (jetOrder N) (2 * π / N)
        - trivialPartial (trivialOrder N) (2 * π / N) / epsLead N
      = (kashaev N - epsModel N) / epsLead N := by
    unfold epsModel; field_simp; ring
  rw [key, abs_div, abs_of_pos hL, div_le_iff₀ hL, ← epsConj_div_epsLead hN1]
  calc |kashaev N - epsModel N| ≤ C * epsConj N := H N hN
    _ = C * (epsConj N / epsLead N) * epsLead N := by field_simp

end QOU.Knot.FigureEightVolume
