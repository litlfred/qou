/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BothSolutions.GSolAn
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `gLow_an`

One function extends the cocycles of `U` and `V` on both half planes, each on its own domain.

Archimedean step: T3 `gLow_an`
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

theorem gLow_an {τ : ℂ} (h : τ.im < 0) {p : Param n} (hr : τ ∉ Resonant p) (l : Fin (n + 1)) {u : ℂ → ℂ} (hu : Differentiable ℂ u) {z : ℂ} (hz : ¬ InLattice (u z) τ)
    (integrand : ¬ InLattice (u z + p.1 l) τ) (hT : ‖(e (u z))⁻¹‖ < 1) : AnalyticAt ℂ (fun y => gSolLow l (u y) p τ) z := by
  have hi : 0 < (-τ).im := by rw [neg_im]; linarith
  have fl : ∀ {x : ℂ}, InLattice x (-τ) → InLattice x τ := fun hl => by simpa using lat_neg hl
  rw [analyticAt_iff_eventually_differentiableAt]
  have de := QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e
  have o1 : ∀ c, ¬ InLattice (u z + c) τ → ∀ᶠ y in 𝓝 z, th (u y + c) (-τ) ≠ 0 := fun c hc =>
    ((th_diff hi c).comp hu).continuous.continuousAt.eventually_ne (th_ne hi fun hl => hc (fl hl))
  have o2 : ∀ᶠ y in 𝓝 z, ‖(e (u y))⁻¹‖ < 1 := (((de.comp hu).continuous.continuousAt.inv₀ (e_ne_zero _)).norm).eventually_lt_const hT
  filter_upwards [o1 0 (by simpa using hz), o1 _ integrand, o2] with y h1 h2 h3
  have := gLow_d hi (p := p) (by simpa using hr) l hu (s := y) (fun hl => h1 (by rw [add_zero]; exact th_lat hi hl)) (fun hl => h2 (th_lat hi hl)) (by rwa [e_neg])
  simpa using this

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
