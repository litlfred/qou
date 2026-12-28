import QOU.Transcendental.BringsSurface.CartanCirclePeriodLimit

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

/-- Two residue sums give the same diagonal element exactly when they differ by an integer. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem exp_cartan_eq_iff (c c' : ℂ) :
    NormedSpace.exp ℂ ((2 * Real.pi * I * c) • ![(1 : ℂ), -1]) =
        NormedSpace.exp ℂ ((2 * Real.pi * I * c') • ![(1 : ℂ), -1]) ↔ ∃ m : ℤ, c = c' + m := by
  have key : ∀ x : ℂ, NormedSpace.exp ℂ ((2 * Real.pi * I * x) • ![(1 : ℂ), -1]) =
      ![Complex.exp (2 * Real.pi * I * x), Complex.exp (-(2 * Real.pi * I * x))] := fun x => by
    ext i
    rw [Pi.coe_exp ℂ, ← Complex.exp_eq_exp_ℂ]
    fin_cases i <;> simp
  have h2 : (2 * Real.pi * I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  rw [key, key]
  constructor
  · intro h
    obtain ⟨m, hm⟩ := Complex.exp_eq_exp_iff_exists_int.mp (by simpa using congrFun h 0)
    exact ⟨m, mul_left_cancel₀ h2 (by rw [hm]; ring)⟩
  · rintro ⟨m, rfl⟩
    have h1 : Complex.exp (2 * Real.pi * I * (c' + m)) = Complex.exp (2 * Real.pi * I * c') :=
      Complex.exp_eq_exp_iff_exists_int.mpr ⟨m, by ring⟩
    rw [Complex.exp_neg, Complex.exp_neg, h1]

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
