/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ContinuedSolutions.SeriesOKInf

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `contSolution_d`

The solutions at `t = 0`, continued to all `z`, and the solutions at `t = ∞`, are analytic in the variable and the parameters.

Archimedean step: T3 `contSolution_d`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b Bconst Aconst fSol gSol InLattice Resonant phi Mexp)

open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (NonResonant row_eq)

open QOU.QCalculus.GaroufalidisWheelerFigureEight (th)

open MathlibExt.QPochhammerTheta (jacobiTheta qPochInf)

variable {n : ℕ} {τ : ℂ}

variable (h : 0 < τ.im)

include h

variable {z : ℂ → ℂ} {p : ℂ → Param n} (hz : Differentiable ℂ z) (ha : ∀ i, Differentiable ℂ fun s => (p s).1 i)
  (hb : ∀ i, Differentiable ℂ fun s => (p s).2 i) {s : ℂ} (hr : τ ∉ Resonant (p s)) (hzl : ¬ InLattice (z s) τ)

include hz ha hb hr hzl

theorem contSolution_d (j : Fin (n + 1)) : DifferentiableAt ℂ (fun s => contSolution j (z s) (p s) τ) s := by
  have de := QOU.QCalculus.GaroufalidisWheelerConnection.differentiable_e
  have da : ∀ i, Differentiable ℂ fun s => a (p s) i := fun i => de.comp (ha i)
  have db : ∀ i, Differentiable ℂ fun s => b τ (p s) i := fun i => Fin.cases (differentiable_const _) (fun i => de.comp (hb i)) i
  have hw := (GenericParam_of h (OffResonant.of hr)).fw j (e (z s))
  have ht : ArgOK (nodeParam (a (p s)) (b τ (p s)) (e τ) j (e (z s))) := fun k hk => by
    simp only [nodeParam] at hk
    rw [← e_nat_mul, ← e_add] at hk
    obtain ⟨m, hm⟩ := e_eq_one hk
    exact hzl ⟨m, -k, by push_cast; linear_combination hm⟩
  have hu : Differentiable ℂ fun s => nodeParam (a (p s)) (b τ (p s)) (e τ) j (e (z s)) := by
    unfold nodeParam
    exact (de.comp hz).prodMk ((differentiable_pi.2 fun i => ((da i).const_mul _).div (db j) fun s => b_ne τ (p s) j).prodMk
      ((differentiable_pi.2 fun i => ((db i).const_mul _).div (db j) fun s => b_ne τ (p s) j).prodMk (differentiable_const _)))
  refine DifferentiableAt.mul ?_ ((qhCont_ana hw ht).along (hu.analyticAt s) rfl).differentiableAt
  obtain ⟨y, hy, hd⟩ : ∃ y : ℂ → ℂ, (∀ s, (e τ)⁻¹ * b τ (p s) j * e (z s) = e (y s)) ∧ Differentiable ℂ y :=
    Fin.cases ⟨z, fun s => by rw [show b τ (p s) 0 = e τ from rfl, inv_mul_cancel₀ (e_ne_zero _), one_mul], hz⟩
      (fun k => ⟨fun s => -τ + (p s).2 k + z s, fun s => by rw [e_add, e_add, e_neg]; rfl, ((differentiable_const _).add (hb k)).add hz⟩) j
  simp only [prefactor, hy]
  exact ((Bconst_d h (fun i => ha i s) (fun i => hb i s) hr j).mul (theta_d h (hd s))).div (theta_d h (hz s)) (th_ne h hzl)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
