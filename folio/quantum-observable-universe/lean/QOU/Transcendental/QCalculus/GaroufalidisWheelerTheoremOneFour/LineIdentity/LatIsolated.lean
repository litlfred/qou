/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineIdentity.ThDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `lat_isolated`

A function that is differentiable off finitely many lattices and vanishes far up in the plane is zero; the constants of the solutions are analytic in the parameters.

Archimedean step: T3 `lat_isolated`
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

/-- a translate of the lattice is discrete -/
theorem lat_isolated (c z₀ : ℂ) : ∀ᶠ z in 𝓝[≠] z₀, ¬ InLattice (z + c) τ := by
  have ha : AnalyticOnNhd ℂ (fun z => th (z + c) τ) univ := fun z _ => (th_diff h c).analyticAt z
  rcases (ha z₀ (mem_univ _)).eventually_eq_zero_or_eventually_ne_zero with h1 | h1
  · have h2 := ha.eqOn_zero_of_preconnected_of_eventuallyEq_zero isPreconnected_univ (mem_univ z₀) h1 (mem_univ (τ / 2 - c))
    refine absurd h2 (th_ne h fun ⟨m, k, hk⟩ => ?_)
    have h3 := congrArg Complex.im hk
    have h4 : τ.im * (1 - 2 * k) = 0 := by simp at h3; linarith
    have h5 := (mul_eq_zero.1 h4).resolve_left h.ne'
    have h6 : (1 : ℤ) - 2 * k = 0 := by exact_mod_cast h5
    omega
  · exact h1.mono fun z hz hl => hz (th_lat h hl)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
