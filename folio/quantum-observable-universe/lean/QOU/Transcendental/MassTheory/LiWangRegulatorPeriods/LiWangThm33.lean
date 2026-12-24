import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.RegulatorPeriods
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SymbolTorsionSurface
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartDifferentiableAt

/-!
# `LiWangRegulatorPeriods`, step 51 of 51: `liWangThm33`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 liWangThm33
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Set

/-- **Li–Wang, Theorem 3.3**, with Proposition 3.2: the symbol `{l, m}` has finite order `N`, `η(l, m)`
is exact on `Y_h`, and the periods of `log|m| d log|l| + arg l d arg m` lie in `4π² · (1/N) ℤ`.

Cited result: arxiv-math-0604057v2#theorem:3.3 -/
theorem liWangThm33 (Y : APolynomialCurveComponent) : LiWangThm33 Y := by
  haveI : Y.P.IsPrime := Y.P_mem.1.1
  have notS : ∀ y ∉ Y.S, y ∈ Y.Yh := fun y hy => hy
  obtain ⟨hpos, T, hT, f, g, hf, hg, hs⟩ := symbol_torsion_surface Y.braid Y.longitude Y.meridian
    Y.peripheral_comm Y.P Y.P_mem Y.S Y.lTot Y.mTot Y.l_mero Y.m_mero
    (fun y hy => inChart_differentiableAt Y.l_holo Y.lTot_eq ⟨y, notS y hy⟩)
    (fun y hy => inChart_differentiableAt Y.m_holo Y.mTot_eq ⟨y, notS y hy⟩)
    (fun y hy => by rw [Y.lTot_eq ⟨y, notS y hy⟩]; exact Y.l_ne_zero _)
    (fun y hy => by rw [Y.mTot_eq ⟨y, notS y hy⟩]; exact Y.m_ne_zero _)
    (fun p hp y hy => by
      rw [Y.lTot_eq ⟨y, notS y hy⟩, Y.mTot_eq ⟨y, notS y hy⟩]; exact Y.on_component p hp _)
    (fun p hp => by
      obtain ⟨y, hy⟩ := Y.generic p hp
      exact ⟨y, y.2, by rw [Y.lTot_eq y, Y.mTot_eq y]; exact hy⟩)
    Y.lK Y.mK rfl rfl
  have key := fun (γ : ℝ → Y.Yh) (h : Y.IsAdmissibleLoop γ) =>
    regulator_periods (U := Y.Yh) (V := ⟨(↑T : Set Y.Ytilde)ᶜ, T.finite_toSet.isClosed.isOpen_compl⟩)
      (by change ((↑Y.S : Set Y.Ytilde)ᶜᶜ).Finite; rw [compl_compl]; exact Y.S.finite_toSet)
      (by change ((↑T : Set Y.Ytilde)ᶜᶜ).Finite; rw [compl_compl]; exact T.finite_toSet)
      (fun _ hy h => hy (hT h)) Y.l_holo Y.m_holo Y.l_ne_zero Y.m_ne_zero Y.lTot_eq Y.mTot_eq hpos
      (fun y => (hf y).trans (Y.lTot_eq ⟨y.1, fun h => y.2 (hT h)⟩))
      (fun y => (hg y).trans (Y.mTot_eq ⟨y.1, fun h => y.2 (hT h)⟩)) hs h.1
      (h.2.2.1.trans h.2.1.symm) (by rw [h.2.1]; exact Y.m_t0) h.2.2.2.1 h.2.2.2.2
  exact ⟨hpos, fun γ h => (key γ h).1, fun γ h => (key γ h).2⟩

end QOU.MassTheory.LiWangRegulatorPeriods
