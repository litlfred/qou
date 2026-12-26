/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnection.ContSolutionLowCont
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `gLow_d`

The connection formula for `|q| > 1`, wherever the solutions at `t = ∞` are given by their series, by continuity.

Archimedean step: T3 `gLow_d`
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

/-- the solutions at `t = ∞` for `|q| > 1` along a line in `z` -/
theorem gLow_d (hr : -σ ∉ Resonant p) (l : Fin (n + 1)) {u : ℂ → ℂ} (hu : Differentiable ℂ u) {s : ℂ} (hz : ¬ InLattice (u s) σ) (hza : ¬ InLattice (u s + p.1 l) σ)
    (h2 : ‖e (-u s)‖ < 1) : DifferentiableAt ℂ (fun s => gSolLow l (u s) p (-σ)) s := by
  have hr' : σ ∉ Resonant (-p) := by simpa using res_neg hr
  have de := QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e
  have hf : (fun s => gSolLow l (u s) p (-σ)) = fun s => AconstLow l p (-σ) * (th (u s + p.1 l) σ)⁻¹ / (th (u s + 0) σ)⁻¹ *
      qhSeries (nodeParam (fun i => (b σ (-p) i)⁻¹) (fun i => (a (-p) i)⁻¹) (e σ) l (e (-u s))) := funext fun s => by
    unfold gSolLow
    simp only
    rw [phiG_inv, show a p l = e (p.1 l) from rfl, low_th2 h, show thetaLow ((e (-σ))⁻¹ * e (u s)) (e (-σ)) = (th (u s) σ)⁻¹ by rw [e_mul3, low_th h, ← th_refl h (u s), neg_add'], add_zero,
      ← phi_qhSeries _ _ _ _ _ (inv_ne_zero (a_ne _ _))]
    congr 1
    congr 1
    · funext i; field_simp
    · funext i; field_simp
    · rw [e_prod, prod_a, ← e_add, ← e_add, ← e_sub]
      congr 1
      simp only [Prod.fst_neg, Prod.snd_neg, Pi.neg_apply, Finset.sum_neg_distrib, formShift]; ring_nf
  rw [hf]
  have t0 : th (u s + 0) σ ≠ 0 := by rw [add_zero]; exact th_ne h hz
  refine (((differentiableAt_const _).mul (((th_diff h _).comp hu s).inv (th_ne h hza))).div (((th_diff h 0).comp hu s).inv t0) (inv_ne_zero t0)).mul ?_
  have hw : Differentiable ℂ fun s => nodeParam (fun i => (b σ (-p) i)⁻¹) (fun i => (a (-p) i)⁻¹) (e σ) l (e (-u s)) := (de.comp hu.neg).prodMk (differentiable_const _)
  exact ((qhSeries_ana (SeriesOK_inf h hr' l _) h2).along (hw.analyticAt s) rfl).differentiableAt

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
