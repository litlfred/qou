import QOU.Transcendental.BringsSurface.CartanCirclePeriodLimit
import QOU.Transcendental.BringsSurface.CartanExpKernel

/-!
# Abelianisation of the multiplicative integral of a Cartan-valued connection

A connection `f(z) dz · H` takes its values in the line spanned by `H`. Its path-ordered products
along a path converge to the exponential of the ordinary integral. Around a circle this is
`exp ((2πi c) H)`, where `c` is the sum of the enclosed residues. For `H = diag(1, -1)`, written as
the function `![1, -1]`, two values of `c` give the same element exactly when they differ by an
integer. So an element that does not depend on the circle can agree with the integral around every
circle only if all residues are integers.

Archimedean step: T3 cartan_abelianisation

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

open Set Filter Topology NormedSpace Metric Complex
open QOU.Transcendental.LiftingDescent.AnalyticChenKZODE

namespace QOU.Transcendental.BringsSurface

/-- **Abelianisation of the multiplicative integral of a Cartan-valued connection.** The
path-ordered products converge to the exponential of the integral; around a circle this is the
exponential of the enclosed residue sum; and an element that is the integral around every circle
in a family forces the residue sums of the family to agree up to integers. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem cartan_abelianisation {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    [NormOneClass A] (H : A) :
    (∀ a : ℝ → ℂ, ContinuousOn a (Icc 0 1) →
      Tendsto (eulerOrderedProd fun t => a t • H) atTop
        (𝓝 (exp ℂ ((∫ t in (0 : ℝ)..1, a t) • H)))) ∧
    (∀ {ι : Type*} (s : Finset ι) (c w : ι → ℂ) (n : ι → ℤ) {z₀ : ℂ} {r : ℝ}, 0 < r →
      (∀ i ∈ s, w i ∈ ball z₀ r) → ∀ {g : ℂ → ℂ}, DiffContOnCl ℂ g (ball z₀ r) →
      Tendsto (eulerOrderedProd fun t =>
          circlePullback (fun z => g z + ∑ i ∈ s, c i * (z - w i) ^ n i) z₀ r t • H) atTop
        (𝓝 (exp ℂ ((2 * Real.pi * I * ∑ i ∈ s with n i = -1, c i) • H)))) ∧
    ∀ {κ : Type*} (R : κ → ℂ),
      (∃ g : Fin 2 → ℂ, ∀ k, g = NormedSpace.exp ℂ ((2 * Real.pi * I * R k) • ![(1 : ℂ), -1])) →
        ∀ k l, ∃ m : ℤ, R k = R l + m :=
  ⟨fun _ ha => tendsto_orderedProd_cartan H ha,
    fun s c w n _ _ hr hw _ hg => tendsto_orderedProd_circle H s c w n hr hw hg,
    fun _ ⟨_, hg⟩ k l => (exp_cartan_eq_iff _ _).mp ((hg k).symm.trans (hg l))⟩

end QOU.Transcendental.BringsSurface
