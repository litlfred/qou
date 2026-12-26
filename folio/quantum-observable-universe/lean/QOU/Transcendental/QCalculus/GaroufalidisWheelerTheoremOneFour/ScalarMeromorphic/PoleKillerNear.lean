/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarMeromorphic.GoodNear

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `poleKiller_near`

The state integral is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `poleKiller_near`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- `poleKiller N` is not identically zero in `z` -/
theorem poleKiller_near (N : ℕ) (x : LineParam ι) {τ : ℂ} (hτ : τ ≠ 0) (a : ℂ) : ∀ᶠ ζ in 𝓝[≠] a, poleKiller N (((ζ, x.2), τ) : StateParam ι) ≠ 0 := by
  have key : ∀ c d : ℂ, d ≠ 0 → ∀ᶠ ζ in 𝓝[≠] a, 1 - e ((ζ + c) / d) ≠ 0 := fun c d hd => by
    have integrand : AnalyticAt ℂ (fun ζ : ℂ => 1 - e ((ζ + c) / d)) a := analyticAt_const.sub (an_e ((analyticAt_id.add analyticAt_const).div analyticAt_const hd))
    refine integrand.eventually_eq_zero_or_eventually_ne_zero.resolve_left fun h0 => ?_
    have h1 : HasDerivAt (fun ζ : ℂ => 1 - e ((ζ + c) / d)) (-(e ((a + c) / d) * (2 * Real.pi * I * (1 / d)))) a := by
      have h2 : HasDerivAt (fun ζ : ℂ => (ζ + c) / d) (1 / d) a := ((hasDerivAt_id a).add_const c).div_const d
      exact ((h2.const_mul (2 * Real.pi * I)).cexp).const_sub 1
    have h3 : HasDerivAt (fun ζ : ℂ => 1 - e ((ζ + c) / d)) 0 a := (hasDerivAt_const a (0 : ℂ)).congr_of_eventuallyEq h0
    have := h1.unique h3
    simp [e_ne_zero, Real.pi_ne_zero, hd] at this
  have k1 : ∀ k : ℕ, ∀ᶠ ζ in 𝓝[≠] a, 1 - e (ζ + k * τ) ≠ 0 := fun k => by simpa using key (k * τ) 1 one_ne_zero
  have k2 : ∀ k : ℕ, ∀ᶠ ζ in 𝓝[≠] a, 1 - e ((secondArg (((ζ, x.2), τ) : StateParam ι) - k) / τ) ≠ 0 := fun k => by
    have := key (∑ i, (x.2.1 i - x.2.2 i) - k) τ hτ; simpa only [secondArg, add_sub_assoc] using this
  have k3 : ∀ k : ℕ, ∀ᶠ ζ in 𝓝[≠] a, 1 - e ((ζ + k) / τ) ≠ 0 := fun k => key k τ hτ
  have k4 : ∀ k : ℕ, ∀ᶠ ζ in 𝓝[≠] a, 1 - e (secondArg (((ζ, x.2), τ) : StateParam ι) - k * τ) ≠ 0 := fun k => by
    have := key (∑ i, (x.2.1 i - x.2.2 i) - k * τ) 1 one_ne_zero; simpa only [secondArg, add_sub_assoc, div_one] using this
  filter_upwards [(eventually_all_finset (Finset.range (N + 1))).2 fun k _ => k1 k, (eventually_all_finset (Finset.range (N + 1))).2 fun k _ => k2 k,
    (eventually_all_finset (Finset.range (N + 1))).2 fun k _ => k3 k, (eventually_all_finset (Finset.range (N + 1))).2 fun k _ => k4 k] with ζ h1 h2 h3 h4
  exact mul_ne_zero (mul_ne_zero (Finset.prod_ne_zero_iff.2 h1) (Finset.prod_ne_zero_iff.2 h2)) (mul_ne_zero (Finset.prod_ne_zero_iff.2 h3) (Finset.prod_ne_zero_iff.2 h4))

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
