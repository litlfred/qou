import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.CocycleEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ConnectionFormula

/-!
# `QCalculus.GaroufalidisWheelerFigureEightModular` — the modular laws of Theorem 1.7

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.7, eqs. (31)–(33).

`GaroufalidisWheelerFigureEight` states Theorem 1.7 as two named hypotheses. The clauses about
the monodromy `M` and its average are proved in the chain of modules under
`GaroufalidisWheelerFigureEightModular/`, one archimedean step each.

* Part (a) is proved: `GWTheorem17a_holds`, from the connection formula `V⁻¹ U = M`
  (`GaroufalidisWheelerConnection.connection_formula`) and `GWTheorem17a_iff_monodromy`.
* Part (b) is equivalent to the modularity of the cocycle of `V`
  (`GWTheorem17b_iff_isModular_V`, here), which is proved in `GaroufalidisWheelerStateTheorem`.

The chain is `th_S` (Mathlib's theta functional equation), `M21_generators` (the laws of `M₂₁`
under `TST` and `STS`), `avM21_modular` (the average has weight `1` for `SL(2, ℤ)`; the algebra is
`QOU.Core.CosetAverageInvariant`) and `cocycle_AvU_eq_V` (`Ω_{Av(U)} = Ω_V`). None of them assumes
that the denominator of (31) is nonzero: with `x/0 = 0` the laws hold on the whole upper
half-plane.

Archimedean step: T3 GWTheorem17b_iff_isModular_V
-/

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open QOU.QCalculus.GaroufalidisWheelerSlash Complex
open scoped MatrixGroups

noncomputable section

/-- Theorem 1.7(b) is equivalent to one statement: the cocycle of `V` is modular. -/
theorem GWTheorem17b_iff_isModular_V :
    GWTheorem17b ↔ IsModular (cocycle kappa (P := ℂ) V) fun γ z u τ =>
      VValid z τ ∧ VValid (img γ z u τ).1 (img γ z u τ).2.2 := by
  have key : ∀ γ z u τ, CocycleValid γ z u τ →
      cocycle kappa (P := ℂ) AvU γ z u τ = cocycle kappa (P := ℂ) V γ z u τ := by
    intro γ z u τ hv
    have h := hv.1.2.2.2
    rw [show V z 0 τ = V z u τ by simp only [V]] at h
    exact (cocycle_AvU_eq_V γ hv.1.1).2 h
  refine ⟨fun h => h.2.2, fun h => ⟨key, fun γ u => ?_, h⟩⟩
  obtain ⟨S, F, h1, h2⟩ := h γ u
  refine ⟨S, F, fun z τ hv hz => ?_, h2⟩
  rw [h1 z τ ⟨hv.1, hv.2.1⟩ hz]; exact (key γ z u τ hv).symm


end

end QOU.QCalculus.GaroufalidisWheelerFigureEight
