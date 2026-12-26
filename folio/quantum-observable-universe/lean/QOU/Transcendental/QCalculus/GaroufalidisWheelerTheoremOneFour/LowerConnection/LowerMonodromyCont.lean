/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LowerConnection.GLowD

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lowerMonodromy_cont`

The connection formula for `|q| > 1`, wherever the solutions at `t = ∞` are given by their series, by continuity.

Archimedean step: T3 `lowerMonodromy_cont`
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

theorem lowerMonodromy_cont (l j : Fin (n + 1)) {z : ℂ} (hz : ¬ InLattice z σ) (hw : ¬ InLattice (z + formShift p) σ) (hzb : ∀ k, ¬ InLattice (z + p.2 k) σ) :
    ContinuousAt (fun z => lowerMonodromy l j z p σ) z := by
  have contSeries : ∀ c, Continuous fun z => halfTheta (z + c) σ := fun c =>
    ((QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e.comp ((differentiable_id.add_const c).div_const 2)).mul (th_diff h c)).continuous
  have ns : ∀ {y : ℂ}, ¬ InLattice y σ → halfTheta y σ ≠ 0 := fun hy => mul_ne_zero (e_ne_zero _) (th_ne h hy)
  have cr : ∀ c d, ¬ InLattice (z + d) σ → ContinuousAt (fun z => thetaRatio (z + c) (z + d) σ) z := fun c d hd => (contSeries c).continuousAt.div (contSeries d).continuousAt (ns hd)
  have hz' : ¬ InLattice (z + 0) σ := by rwa [add_zero]
  have hf : (fun z => lowerMonodromy l j z p σ) = fun z => (monodromyDiag l p σ)⁻¹ * thetaRatio (z + p.1 l) (z + 0) σ * Fin.cases (thetaRatio (z + (formShift p - p.1 l)) (z + formShift p) σ) (fun j =>
    -(halfTheta (p.2 j) σ / MathlibExt.QPochhammerTheta.qPochInf (e σ) (e σ) ^ 3) * thetaRatio (p.1 l) (p.2 j - p.1 l) σ * monodromyCoef j p σ * thetaRatio (z + 0) (z + p.2 j) σ * thetaRatio (z + (formShift p + p.2 j - p.1 l)) (z + formShift p) σ) j := funext fun z => by
      unfold lowerMonodromy; simp only [add_zero, ← add_assoc, ← add_sub_assoc]
  rw [hf]
  refine (continuousAt_const.mul (cr _ _ hz')).mul ?_
  refine Fin.cases ?_ (fun j => ?_) j
  · exact cr _ _ hw
  · exact (continuousAt_const.mul (cr 0 _ (hzb j))).mul (cr _ _ hw)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
