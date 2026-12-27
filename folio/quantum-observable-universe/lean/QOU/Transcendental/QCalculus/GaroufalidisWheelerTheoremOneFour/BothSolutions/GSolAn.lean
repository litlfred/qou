/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothSolutions.QuotCont
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `gSol_an`

One function extends the cocycles of `U` and `V` on both half planes, each on its own domain.

Archimedean step: T3 `gSol_an`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero cocycle cutPlane latticeTranslates jfac actT monodromyLawAt_iff)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b U gSol ULocus VLocus InLattice Resonant kappaU kappaV img Mexp Mexp_modular)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (numerator_ne_zero)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta)

open scoped MatrixGroups

variable {n : ℕ}

/-- the solutions at `t = ∞` are analytic in `z` -/
theorem gSol_an {τ : ℂ} (h : 0 < τ.im) {p : Param n} (hr : τ ∉ Resonant p) (l : Fin (n + 1)) {u : ℂ → ℂ} (hu : Differentiable ℂ u) {z : ℂ} (hz : ¬ InLattice (u z) τ)
    (hT : ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (u z))‖ < 1) : AnalyticAt ℂ (fun y => gSol l (u y) p τ) z := by
  rw [analyticAt_iff_eventually_differentiableAt]
  have de := QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e
  have o1 : ∀ᶠ y in 𝓝 z, th (u y + 0) τ ≠ 0 := ((th_diff h 0).comp hu).continuous.continuousAt.eventually_ne (by simpa using th_ne h hz)
  have o2 : ∀ᶠ y in 𝓝 z, ‖e τ * (∏ k : Fin n, e (p.2 k)) / ((∏ k, a p k) * e (u y))‖ < 1 :=
    (ContinuousAt.norm (continuousAt_const.div (continuousAt_const.mul (de.comp hu).continuous.continuousAt)
      (mul_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => a_ne _ _) (e_ne_zero _)))).eventually_lt_const hT
  filter_upwards [o1, o2] with y h1 h2
  exact gSol_d h hu (fun i => differentiable_const _) (fun i => differentiable_const _) hr (fun hl => h1 (by rw [add_zero]; exact th_lat h hl)) l h2

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
