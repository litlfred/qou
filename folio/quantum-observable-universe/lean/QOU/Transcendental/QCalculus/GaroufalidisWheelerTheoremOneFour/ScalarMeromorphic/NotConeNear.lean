/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedCrossing.CrossesN

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `not_cone_near`

The state integral is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `not_cone_near`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem not_cone_near {τ : ℂ} (hs : τ ∈ slitPlane) (a : ℂ) : ∀ᶠ y in 𝓝[≠] a, ¬ LatCone τ y := by
  by_cases hi : τ.im = 0
  · have h0 : 0 < τ.re := by
      rcases hs with h1 | h1
      · exact h1
      · exact absurd hi h1
    obtain ⟨N, hN⟩ := cone_bound h0 (‖a‖ + 1)
    have hf : ((fun q : ℕ × ℕ => (q.1 + q.2 * τ : ℂ)) '' (Finset.range (N + 1) ×ˢ Finset.range (N + 1) : Finset (ℕ × ℕ))).Finite := (Finset.finite_toSet _).image _
    have h1 : ∀ᶠ y in 𝓝[≠] a, y ∉ ((fun q : ℕ × ℕ => (q.1 + q.2 * τ : ℂ)) '' (Finset.range (N + 1) ×ˢ Finset.range (N + 1) : Finset (ℕ × ℕ))) \ {a} :=
      Filter.Eventually.filter_mono nhdsWithin_le_nhds ((hf.subset diff_subset).isClosed.isOpen_compl.mem_nhds (by simp))
    have hc : ContinuousAt (fun y : ℂ => ‖y‖) a := by fun_prop
    filter_upwards [h1, self_mem_nhdsWithin, (hc.eventually (gt_mem_nhds (lt_add_one ‖a‖))).filter_mono nhdsWithin_le_nhds] with y h2 h3 h4
    rintro ⟨m, n, hmn⟩
    obtain ⟨h5, h6⟩ := hN.self_of_nhds y h4.le m n hmn
    exact h2 ⟨⟨(m, n), by simp; omega, hmn.symm⟩, h3⟩
  · exact not_cone_punctured hi a

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
