import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity.UtildeBracket
import QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity

/-!
# `DLadderRadiusAlgebraicity`, step 11 of 11: `exists_real_root_Qy_of_utilde_sq`

Split from `QOU.Transcendental.Nuclear.DLadderRadiusAlgebraicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_real_root_Qy_of_utilde_sq
-/

namespace QOU.QBeta.DLadderRadiusAlgebraicity

open Real

/-- **Unconditional real root of `Q` of the required shape.** There is a real `t`
in `(2.16108, 2.16109)` with `P_t(t) = 0`, `Q(ũ(t)²) = 0`, and `0.1427 < ũ(t) < 0.1429`
— i.e. the degree-12 polynomial `Q` of the audit genuinely annihilates the square of a
value of `ũ`, and that value is the audit's `ρ` to four digits. -/
theorem exists_real_root_Qy_of_utilde_sq :
    ∃ t : ℝ, Pt t = 0 ∧ Qy (utilde t ^ 2) = 0
      ∧ 1427 / 10000 < utilde t ∧ utilde t < 1429 / 10000 := by
  obtain ⟨t, hlo, hhi, hroot⟩ := exists_root_Pt
  obtain ⟨hb1, hb2⟩ := utilde_bracket hlo hhi
  exact ⟨t, hroot, Qy_utilde_sq_eq_zero (by linarith) hroot, hb1, hb2⟩

end QOU.QBeta.DLadderRadiusAlgebraicity
