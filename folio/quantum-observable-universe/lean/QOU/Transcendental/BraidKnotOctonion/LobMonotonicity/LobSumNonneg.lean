import QOU.Transcendental.BraidKnotOctonion.LobMonotonicity.LobAddLe
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity
import QOU.Transcendental.BraidKnotOctonion.RivinConcavity.StrictConcaveOnTetVolLine
import QOU.Transcendental.BraidKnotOctonion.LobNearZero
import QOU.Transcendental.BraidKnotOctonion.LobNearZero.AbsLobSubNearZero
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum

/-!
# `LobMonotonicity`, step 9 of 9: `lob_sum_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.LobMonotonicity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lob_sum_nonneg
-/


namespace QOU.Archimedean.LobMonotonicity

open Real Set QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


open Real in
/-- **The ideal-tetrahedron Λ-sum is nonnegative.**

`α, β, γ > 0` summing to `π`.  At most one exceeds `π/2`; if one does, fold it
with `Lob_pi_sub` and apply subadditivity to the other two, whose sum is then
`≤ π/2`. -/
theorem lob_sum_nonneg {α β γ : ℝ} (ha : 0 < α) (hb : 0 < β) (hc : 0 < γ)
    (hsum : α + β + γ = π) : 0 ≤ Lob α + Lob β + Lob γ := by
  have hpi := Real.pi_pos
  have fold : ∀ x y z : ℝ, 0 < x → 0 < y → 0 < z → x + y + z = π → π / 2 < z →
      0 ≤ Lob x + Lob y + Lob z := by
    intro x y z hx hy hz hxyz hzb
    have hxy : x + y ≤ π / 2 := by linarith
    have hz' : Lob z = -Lob (x + y) := by
      have hzz : z = π - (x + y) := by linarith
      rw [hzz, IdealTetrahedronConcavity.Lob_pi_sub]
    rw [hz']
    have := Lob_add_le hx.le hy.le hxy
    linarith
  rcases lt_or_ge (π / 2) α with h | h
  · have := fold β γ α hb hc ha (by linarith) h; linarith
  rcases lt_or_ge (π / 2) β with h' | h'
  · have := fold α γ β ha hc hb (by linarith) h'; linarith
  rcases lt_or_ge (π / 2) γ with h'' | h''
  · exact fold α β γ ha hb hc hsum h''
  have n1 := Lob_nonneg_of_le_pi_div_two ha.le h
  have n2 := Lob_nonneg_of_le_pi_div_two hb.le h'
  have n3 := Lob_nonneg_of_le_pi_div_two hc.le h''
  linarith


end QOU.Archimedean.LobMonotonicity
