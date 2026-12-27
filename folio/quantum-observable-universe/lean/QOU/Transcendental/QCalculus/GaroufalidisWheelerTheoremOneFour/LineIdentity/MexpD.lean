/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineIdentity.AconstD

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `Mexp_d`

A function that is differentiable off finitely many lattices and vanishes far up in the plane is zero; the constants of the solutions are analytic in the parameters.

Archimedean step: T3 `Mexp_d`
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

variable {z : ℂ → ℂ} {p : ℂ → Param n} {s : ℂ} (hz : DifferentiableAt ℂ z s) (ha : ∀ i, DifferentiableAt ℂ (fun s => (p s).1 i) s)
  (hb : ∀ i, DifferentiableAt ℂ (fun s => (p s).2 i) s) (hr : τ ∉ Resonant (p s))

include ha hb hr

include hz

theorem Mexp_d (l j : Fin (n + 1)) (hzl : ¬ InLattice (z s) τ) (hza : ¬ InLattice (z s + (p s).1 l) τ) :
    DifferentiableAt ℂ (fun s => Mexp (z s) (p s) τ l j) s := by
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr
  obtain ⟨r1, r2, r3, r4, r5⟩ := hr
  refine Fin.cases ?_ (fun j => ?_) j
  · rw [show (fun s => Mexp (z s) (p s) τ l 0) = fun _ => 1 from funext fun s => by simp [Mexp]]; exact differentiableAt_const _
  have f0 : ∀ s, Mexp (z s) (p s) τ l j.succ = if j.succ = 0 then 1 else qPochInf (e τ) (e τ) ^ 3 * jacobiTheta (b τ (p s) j.succ * e (z s)) (e τ) *
      jacobiTheta (a (p s) l / b τ (p s) j.succ * e (z s)) (e τ) * jacobiTheta (a (p s) l) (e τ) / (jacobiTheta (e (z s)) (e τ) * jacobiTheta (a (p s) l * e (z s)) (e τ) *
        jacobiTheta (b τ (p s) j.succ) (e τ) * jacobiTheta (a (p s) l / b τ (p s) j.succ) (e τ)) := fun s => rfl
  simp only [f0, if_neg (Fin.succ_ne_zero j)]
  have f1 : ∀ s, b τ (p s) j.succ * e (z s) = e ((p s).2 j + z s) := fun s => by rw [e_add]; rfl
  have f2 : ∀ s, a (p s) l / b τ (p s) j.succ = e ((p s).1 l - (p s).2 j) := fun s => by rw [e_sub]; rfl
  have f3 : ∀ s, a (p s) l * e (z s) = e ((p s).1 l + z s) := fun s => by rw [e_add]; rfl
  simp only [f1, f2, f3, ← e_add]
  exact (((((differentiableAt_const _).mul (theta_d h ((hb j).add hz))).mul (theta_d h (((ha l).sub (hb j)).add hz))).mul (theta_d h (ha l)))).div
    (((theta_d h hz).mul (theta_d h ((ha l).add hz))).mul (theta_d h (hb j)) |>.mul (theta_d h ((ha l).sub (hb j))))
    (mul_ne_zero (mul_ne_zero (mul_ne_zero (th_ne h hzl) (th_ne h (by rwa [add_comm]))) (th_ne h (r2 j))) (th_ne h (r3 l j)))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
