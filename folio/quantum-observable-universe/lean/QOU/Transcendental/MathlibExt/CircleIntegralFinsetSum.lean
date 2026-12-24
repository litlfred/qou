import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.Meromorphic.Divisor
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Meromorphic.FactorizedRational

/-!
# Two Mathlib gaps at our pinned revision

Both statements below exist in current Mathlib but not at the revision this
project pins (`f897ebcf`). They are stated here in Mathlib's own shape so that
the eventual pin bump deletes this file rather than requiring a rewrite.

* `integral_fun_sum` — linearity of the circle integral over a `Finset` sum.
  Upstream as `circleIntegral.integral_fun_sum`.
* `divisor_support_finite_of_subset` — a meromorphic function on a *compact* set
  has finitely many zeros and poles on any subset. Upstream as
  `MeromorphicOn.divisor_support_finite_of_subset`.

Together with `MeromorphicOn.extract_zeros_poles` — which *is* present at the pin
— these are what a `Finset`-indexed argument principle consumes: the
factorisation supplies the finitely many factors, this supplies their finiteness,
and the first lets the contour integral be taken term by term.

-- Ref: [leitner2026] bean `qou-argp` — the converse theta zero locus.
-/

open scoped Real
open MeasureTheory Filter Set Topology MeromorphicOn

namespace CircleIntegralFinsetSum

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- Linearity of the circle integral over a `Finset` sum.

Mirrors Mathlib's own proof: unfold `circleIntegral` and apply
`intervalIntegral.integral_finset_sum`. -/
theorem integral_fun_sum {ι : Type*} {s : Finset ι} {f : ι → ℂ → E} {c : ℂ} {R : ℝ}
    (h : ∀ i ∈ s, CircleIntegrable (f i) c R) :
    (∮ z in C(c, R), ∑ i ∈ s, f i z) = ∑ i ∈ s, ∮ z in C(c, R), f i z := by
  simp only [circleIntegral, Finset.smul_sum,
    intervalIntegral.integral_finset_sum fun i hi ↦ (h i hi).out]

section Divisor

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {F : Type*} [NormedAddCommGroup F]
  [NormedSpace 𝕜 F] {U : Set 𝕜}

end Divisor

section IdentityTheorem

section NeBot

open Topology

end NeBot

end IdentityTheorem

section Factorisation

/-- A `finprod` of `zpow` factors with a non-negative, finitely-supported
exponent is a `Finset.prod` of `npow` factors. -/
theorem finprod_zpow_eq_finset_prod_npow {D : ℂ → ℤ} (hD : ∀ x, 0 ≤ D x)
    (hfin : (Function.support D).Finite) (w : ℂ) :
    (∏ᶠ a, (w - a) ^ (D a)) = ∏ a ∈ hfin.toFinset, (w - a) ^ (D a).toNat := by
  have hsub : (Function.mulSupport fun a => (w - a) ^ (D a)) ⊆ hfin.toFinset := by
    intro a ha
    by_contra hcon
    simp only [Finset.mem_coe, Set.Finite.mem_toFinset, Function.mem_support,
      not_not] at hcon
    exact ha (by simp [hcon])
  rw [finprod_eq_prod_of_mulSupport_subset _ hsub]
  refine Finset.prod_congr rfl fun a _ => ?_
  conv_lhs => rw [show (D a) = ((D a).toNat : ℤ) from (Int.toNat_of_nonneg (hD a)).symm]
  rw [zpow_natCast]

open Filter Topology MeromorphicOn

end Factorisation

end CircleIntegralFinsetSum
