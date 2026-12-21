import QOU.Transcendental.Nuclear.BarEvenJetArchimedean.CompInvMem
import QOU.Nuclear.BarEvenJet
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# `BarEvenJetArchimedean`, step 3 of 3: `deriv_at_one_eq_zero_of_barEven'`

Split from `QOU.Transcendental.Nuclear.BarEvenJetArchimedean` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_at_one_eq_zero_of_barEven'
-/


namespace QOU.QBeta.BarEvenJet

open DualNumber TrivSqZeroExt


/-- **The original statement recovered as an instance** (global bar-evenness form):
a real function differentiable at `1` with `f(q⁻¹) = f(q)` for all `q` has `f'(1) = 0`.
`BarEvenForcesStationarity.deriv_at_one_eq_zero_of_barEven` is the germ form. -/
theorem deriv_at_one_eq_zero_of_barEven' {f : ℝ → ℝ} (hf : DifferentiableAt ℝ f 1)
    (hsym : ∀ x, f x⁻¹ = f x) : deriv f 1 = 0 := by
  have h := snd_jet_eq_zero_of_invariant realFixedPointJet (by norm_num : IsUnit (2 : ℝ))
    (f := ⟨f, hf⟩) (Subtype.ext (funext hsym))
  exact h


end QOU.QBeta.BarEvenJet
