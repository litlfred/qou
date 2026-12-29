/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.FundamentalSolutions.UVMLow

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `UVM_up`

`U = V M` for the continued `U`, for `|q| < 1` and for `|q| > 1`.

Archimedean step: T3 `UVM_up`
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

/-- **`U = V M` for `|q| < 1`**, where `U` is continued to all `z`. -/
theorem UVM_up {z τ : ℂ} {p : Param n} (h : 0 < τ.im) (hr : RegularPoint z p τ) (integrand : ∀ l, ¬ InLattice (z + p.1 l) τ)
    (hV : ∀ i : Fin (n + 1), ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (z + (i : ℕ) * τ))‖ < 1) :
    wronskCont z p τ = ofEntries (QOU.QCalculus.GaroufalidisWheelerHypergeometric.V z p τ) * ofEntries (Mexp z p τ) := by
  refine ext_entry fun i j => ?_
  rw [entry_mul, wronskCont_row h]
  refine Eq.trans ?_ (Finset.sum_congr rfl fun l _ =>
    congrArg₂ (· * ·) (entry_ofEntries _ i l).symm (entry_ofEntries _ l j).symm)
  refine (row_cont h j hr.nr (lat_translate hr.zl 0 (i : ℕ) (by push_cast; ring)) (fun l => lat_translate (integrand l) 0 (i : ℕ) (by push_cast; ring)) (hV i)).trans
    (Finset.sum_congr rfl fun l _ => ?_)
  rw [Mexp_nat (norm_e_lt h)]; rfl

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
