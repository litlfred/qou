/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FundamentalSolutions.EVOfLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `UVM_low`

`U = V M` for the continued `U`, for `|q| < 1` and for `|q| > 1`.

Archimedean step: T3 `UVM_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one jfac nfac actT cocycle latticeTranslates)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant kappaU kappaV img gSol Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (Mexp_nat)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open scoped MatrixGroups

variable {n : ℕ} {σ : ℂ}

/-- **`U = V M` for `|q| > 1`**, where `U` is continued to all `z`. -/
theorem UVM_low {z τ : ℂ} {p : Param n} (h : τ.im < 0) (hr : RegularPoint z p τ) (hE : PrefactorRegular z p τ) (integrand : ∀ l, ¬ InLattice (z + p.1 l) τ)
    (hV : ∀ i : Fin (n + 1), ‖(e (z + (i : ℕ) * τ))⁻¹‖ < 1) :
    lowerWronsk z p τ = ofEntries (VLow z p τ) * ofEntries (fun l j => lowerMonodromy l j z p (-τ)) := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have nl : ∀ {x : ℂ} (i : ℕ), ¬ InLattice x τ → ∀ y, y = x + i * τ → ¬ InLattice y (-τ) := fun i hx y hy ⟨m, k, hk⟩ => hx ⟨m, -k - i, by push_cast; linear_combination hk - hy⟩
  refine ext_entry fun i j => ?_
  rw [entry_mul, lowerWronsk_row h hr.rp hE]
  refine Eq.trans ?_ (Finset.sum_congr rfl fun l _ =>
    congrArg₂ (· * ·) (entry_ofEntries _ i l).symm (entry_ofEntries _ l j).symm)
  have h1 := row_low hi (p := p) (by rw [neg_neg]; exact hr.nr) j (z := z + (i : ℕ) * τ) (nl i hr.zl _ rfl) (nl i hr.s _ (by ring))
    (fun l => nl i (integrand l) _ (by ring)) (fun k => nl i (hE k) _ (by ring)) (by rw [e_neg]; exact hV i)
  rw [neg_neg] at h1
  refine h1.trans (Finset.sum_congr rfl fun l _ => ?_)
  rw [show z + (i : ℕ) * τ = z - (i : ℕ) * -τ by ring, lowerMonodromy_sub hi, show z - (i : ℕ) * -τ = z + (i : ℕ) * τ by ring]
  rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
