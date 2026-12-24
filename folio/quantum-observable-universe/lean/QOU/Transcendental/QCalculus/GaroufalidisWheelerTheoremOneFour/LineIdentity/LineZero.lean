/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.LineIdentity.NonRes

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `line_zero`

A function that is differentiable off finitely many lattices and vanishes far up in the plane is zero; the constants of the solutions are analytic in the parameters.

Archimedean step: T3 `line_zero`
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

/-- **Identity theorem off finitely many lattices**: a function that is differentiable off finitely many translates of the
lattice and vanishes far up in the plane vanishes everywhere. -/
theorem line_zero {K : Type*} [Finite K] (c : K → ℂ) {f : ℂ → ℂ} (hf : ∀ s, (∀ k, ¬ InLattice (s + c k) τ) → DifferentiableAt ℂ f s)
    (R : ℝ) (h0 : ∀ s, (∀ k, ¬ InLattice (s + c k) τ) → R < s.im → f s = 0) : ∀ s, (∀ k, ¬ InLattice (s + c k) τ) → f s = 0 := by
  set U : Set ℂ := {s | ∀ k, ¬ InLattice (s + c k) τ}
  have hU : IsOpen U := isOpen_iff_mem_nhds.2 fun s hs => by
    refine eventually_all.2 fun k => ?_
    have h1 := lat_isolated h (c k) s
    rw [eventually_nhdsWithin_iff] at h1
    filter_upwards [h1] with t ht
    by_cases hts : t = s
    · rw [hts]; exact hs k
    · exact ht hts
  have hc : Uᶜ.Countable := by
    have h1 : Uᶜ ⊆ ⋃ k, range fun x : ℤ × ℤ => (x.1 : ℂ) + x.2 * τ - c k := fun s hs => by
      simp only [U, mem_compl_iff, mem_setOf_eq, not_forall, not_not] at hs
      obtain ⟨k, m, l, hk⟩ := hs
      exact mem_iUnion.2 ⟨k, (m, l), by linear_combination -hk⟩
    exact (countable_iUnion fun k => countable_range _).mono h1
  have hp : IsPreconnected U := by
    have := (hc.isConnected_compl_of_one_lt_rank (by rw [rank_real_complex]; exact Cardinal.one_lt_two)).isPreconnected
    rwa [compl_compl] at this
  have hd : Dense U := by have := hc.dense_compl ℂ; rwa [compl_compl] at this
  have ho : IsOpen {s : ℂ | R < s.im} := isOpen_lt continuous_const continuous_im
  obtain ⟨s1, h1, h2⟩ := hd.inter_open_nonempty _ ho ⟨⟨0, R + 1⟩, by simp⟩
  have ha : AnalyticOnNhd ℂ f U := (show DifferentiableOn ℂ f U from fun s hs => (hf s hs).differentiableWithinAt).analyticOnNhd hU
  exact fun s hs => ha.eqOn_zero_of_preconnected_of_eventuallyEq_zero hp h2
    (by filter_upwards [hU.mem_nhds h2, ho.mem_nhds h1] with t ht ht' using h0 t ht ht') hs

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
