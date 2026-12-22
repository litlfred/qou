import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.RegulatorPeriods

/-!
# `LiWangRegulatorPeriods`, step 51 of 51: `liWangThm33`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 liWangThm33
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Set

/-- **Li–Wang, Theorem 3.3**, both clauses.

Cited result: arxiv-math-0604057v2#theorem:3.3 -/
theorem liWangThm33 (Y : APolynomialCurveComponent) : LiWangThm33 Y := by
  obtain ⟨T, hT, f, g, hf, hg, hs⟩ := Y.symbol_torsion
  have key := fun (γ : ℝ → Y.Yh) (h : Y.IsAdmissibleLoop γ) =>
    regulator_periods (U := Y.Yh) (V := ⟨(↑T : Set Y.Ytilde)ᶜ, T.finite_toSet.isClosed.isOpen_compl⟩)
      (by change ((↑Y.S : Set Y.Ytilde)ᶜᶜ).Finite; rw [compl_compl]; exact Y.S.finite_toSet)
      (by change ((↑T : Set Y.Ytilde)ᶜᶜ).Finite; rw [compl_compl]; exact T.finite_toSet)
      (fun _ hy h => hy (hT h)) Y.l_holo Y.m_holo Y.l_ne_zero Y.m_ne_zero Y.symbolOrder_pos hf hg hs h.1
      (h.2.2.1.trans h.2.1.symm) (by rw [h.2.1]; exact Y.m_t0) h.2.2.2.1 h.2.2.2.2
  exact ⟨fun γ h => (key γ h).1, fun γ h => (key γ h).2⟩

end QOU.MassTheory.LiWangRegulatorPeriods
