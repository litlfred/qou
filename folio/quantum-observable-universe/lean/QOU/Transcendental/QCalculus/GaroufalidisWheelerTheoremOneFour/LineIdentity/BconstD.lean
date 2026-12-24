/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineIdentity.ThetaD

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `Bconst_d`

A function that is differentiable off finitely many lattices and vanishes far up in the plane is zero; the constants of the solutions are analytic in the parameters.

Archimedean step: T3 `Bconst_d`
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

theorem Bconst_d (j : Fin (n + 1)) : DifferentiableAt ℂ (fun s => Bconst j (p s) τ) s := by
  simp only [Resonant, mem_setOf_eq, not_or, not_exists, not_and] at hr
  obtain ⟨r1, r2, r3, r4, r5⟩ := hr
  have hQ := pQ_ne h
  refine Fin.cases ?_ (fun j => ?_) j
  · simp only [Bconst, if_true]; exact differentiableAt_const _
  simp only [Bconst, if_neg (Fin.succ_ne_zero j)]
  have f1 : ∀ i s, e τ * a (p s) i / b τ (p s) j.succ = e (τ + (p s).1 i - (p s).2 j) := fun i s => by rw [e_sub, e_add]; rfl
  have f2 : ∀ i s, e τ * b τ (p s) (Fin.succ i) / b τ (p s) j.succ = e (τ + (p s).2 i - (p s).2 j) := fun i s => by rw [e_sub, e_add]; rfl
  have f3 : ∀ s, e τ * b τ (p s) 0 / b τ (p s) j.succ = e (τ + τ - (p s).2 j) := fun s => by rw [e_sub, e_add]; rfl
  have f4 : ∀ s, (e τ)⁻¹ * b τ (p s) j.succ = e (-τ + (p s).2 j) := fun s => by rw [e_add, e_neg]; rfl
  simp only [f1, f4]
  refine DifferentiableAt.div (DifferentiableAt.mul (DifferentiableAt.fun_finset_prod fun i _ => DifferentiableAt.div ?_ ?_ ?_) (differentiableAt_const _))
    (theta_d h ((differentiableAt_const _).add (hb j))) (th_ne h (lat_translate (r2 j) 0 (-1) (by push_cast; ring)))
  · refine (poch_d h (ha i)).mul ?_
    refine Fin.cases ?_ (fun i => ?_) i
    · simp only [f3]; exact poch_d h ((differentiableAt_const _).sub (hb j))
    · simp only [f2]; exact poch_d h (((differentiableAt_const _).add (hb i)).sub (hb j))
  · refine (poch_d h (((differentiableAt_const _).add (ha i)).sub (hb j))).mul ?_
    refine Fin.cases ?_ (fun i => ?_) i
    · show DifferentiableAt ℂ (fun _ : ℂ => qPochInf (e τ) (e τ)) s; exact differentiableAt_const _
    · exact poch_d h (hb i)
  · refine mul_ne_zero (poch_ne h (lat_translate (r3 i j) 0 1 (by push_cast; ring))) ?_
    refine Fin.cases hQ (fun i => ?_) i
    exact poch_ne h (r2 i)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
