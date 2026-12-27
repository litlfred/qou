/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnection.LowerMonodromyCont

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `row_low`

The connection formula for `|q| > 1`, wherever the solutions at `t = ∞` are given by their series, by continuity.

Archimedean step: T3 `row_low`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b InLattice Resonant phi qPochFin)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

variable {n : ℕ} {σ : ℂ}

variable (h : 0 < σ.im) {p : Param n}

include h

/-- **The connection formula for `|q| > 1`**, for the continued solutions, wherever the solutions at `t = ∞` are given by their
series and no prefactor vanishes. -/
theorem row_low (hr : -σ ∉ Resonant p) (j : Fin (n + 1)) {z : ℂ} (hz : ¬ InLattice z σ) (hw : ¬ InLattice (z + formShift p) σ)
    (hza : ∀ l, ¬ InLattice (z + p.1 l) σ) (hzb : ∀ k, ¬ InLattice (z + p.2 k) σ) (h2 : ‖e (-z)‖ < 1) :
    contSolutionLow j z p (-σ) = ∑ l, gSolLow l z p (-σ) * lowerMonodromy l j z p σ := by
  have ce := QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e.continuous
  refine eq_of_punctured (contSolutionLow_cont h hr j hz hw hzb)
    (tendsto_finset_sum _ fun l _ => (gLow_d h hr l differentiable_id hz (hza l) h2).continuousAt.mul (lowerMonodromy_cont h l j hz hw hzb)) ?_
  have o2 : ∀ᶠ y in 𝓝[≠] z, ‖e (-y)‖ < 1 := ((ce.comp (f := fun y => -y) continuous_neg).norm.continuousAt.eventually_lt_const h2).filter_mono nhdsWithin_le_nhds
  filter_upwards [o2, lat_isolated h 0 z, lat_isolated h (formShift p) z, eventually_all.2 fun l => lat_isolated h (p.1 l) z,
    eventually_all.2 fun l => lat_isolated h (formShift p - p.1 l) z, eventually_all.2 fun k => lat_isolated h (formShift p - p.2 k) z] with y y2 y3 y4 y5 y6 y7
  exact row_low_generic h hr j (by rwa [add_zero] at y3) y4 y5 (fun l => by rw [add_sub_assoc]; exact y6 l) (fun k => by rw [add_sub_assoc]; exact y7 k) y2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
