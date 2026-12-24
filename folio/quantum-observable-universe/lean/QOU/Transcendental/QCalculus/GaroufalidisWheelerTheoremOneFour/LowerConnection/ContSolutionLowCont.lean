/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnection.EqOfPunctured
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contSolutionLow_cont`

The connection formula for `|q| > 1`, wherever the solutions at `t = ∞` are given by their series, by continuity.

Archimedean step: T3 `contSolutionLow_cont`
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

theorem contSolutionLow_cont (hr : -σ ∉ Resonant p) (j : Fin (n + 1)) {z : ℂ} (hz : ¬ InLattice z σ) (hw : ¬ InLattice (z + formShift p) σ) (hzb : ∀ k, ¬ InLattice (z + p.2 k) σ) :
    ContinuousAt (fun z => contSolutionLow j z p (-σ)) z := by
  obtain ⟨y, hy, hc⟩ : ∃ y, b (-σ) p j = e y ∧ ¬ InLattice (z + y) σ :=
    Fin.cases ⟨-σ, rfl, fun ⟨m, k, hk⟩ => hz ⟨m, k + 1, by push_cast; linear_combination hk⟩⟩ (fun k => ⟨p.2 k, rfl, hzb k⟩) j
  have hr' : σ ∉ Resonant (-p) := by simpa using res_neg hr
  have ce : ∀ c, Continuous fun z => e (z + c) := fun c => (QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e.comp (differentiable_id.add_const c)).continuous
  have hf : (fun z => contSolutionLow j z p (-σ)) = fun z => BconstLow j p (-σ) * (th (z + y) σ)⁻¹ / (-e (z + 0) * th (z + 0) σ)⁻¹ *
      qhCont (nodeParam (a (-p)) (b σ (-p)) (e σ) j (e (z + (formShift p + σ)))) := funext fun z => by
    unfold contSolutionLow
    rw [dualNodeParam_neg, hy, low_th2 h, low_th0 h, add_zero, add_assoc]
  rw [hf]
  have t0 : th (z + 0) σ ≠ 0 := by rw [add_zero]; exact th_ne h hz
  refine ((continuousAt_const.mul ((th_diff h y).continuous.continuousAt.inv₀ (th_ne h hc))).div (((ce 0).neg.mul (th_diff h 0).continuous).continuousAt.inv₀ (mul_ne_zero (neg_ne_zero.2 (e_ne_zero _)) t0))
    (inv_ne_zero (mul_ne_zero (neg_ne_zero.2 (e_ne_zero _)) t0))).mul ?_
  refine ContinuousAt.comp (f := fun z => nodeParam (a (-p)) (b σ (-p)) (e σ) j (e (z + (formShift p + σ)))) (qhCont_ana ((GenericParam_of h (OffResonant.of hr')).fw j _) fun k hk => ?_).continuousAt
    ((ce _).prodMk continuous_const).continuousAt
  simp only [nodeParam] at hk
  rw [← e_nat_mul, ← e_add] at hk
  obtain ⟨m, hm⟩ := e_eq_one hk
  exact hw ⟨m, -k - 1, by push_cast; linear_combination hm⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
