/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.LatticeA
import QOU.Transcendental.BringsSurface.BringForms.LatticeB
import QOU.Transcendental.MathlibExt.EllipticUniformization.ImRatioNeZero

/-!
# The two values of `j` that characterize the period matrix

The ratio `τ = ± α / β`, with the sign for which `Im τ > 0`, has `j(τ) = -5·29³/2⁵` and
`j(5τ) = -25/2`.

Archimedean step: T2 `ChamberIntegrals.jInv_ratio`
-/

set_option autoImplicit false

open Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open MathlibExt.ModularInvariantOrbits

open MathlibExt.SingularModuli (jInv)

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- The `j`-invariants of the ratios of `α` and `β`. -/
theorem ChamberIntegrals.jInv_ratio {B : BringSetup X} (I : ChamberIntegrals B) :
    I.β ≠ 0 ∧ ∃ o : Bool, ∃ τ : ℂ, τ = (if o then -1 else 1) * I.α / I.β ∧ 0 < τ.im ∧
      jInv τ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ) = -25 / 2 := by
  obtain ⟨τA, a1, a2, lA, a3, a4⟩ := I.exists_lattice_A
  obtain ⟨τB, b1, b2, lB, b3, b4⟩ := I.exists_lattice_B
  obtain ⟨h1, h2⟩ := im_ratio_ne_zero b1 b3 fun z => (b4 z).1
  have hβ : I.β ≠ 0 := fun h => h1 (by rw [h, zero_div])
  obtain ⟨o, ho⟩ : ∃ o : Bool, 0 < ((if o then -1 else 1) * I.α / I.β).im := by
    have h3 : I.α / 2 / (I.β / 2) = I.α / I.β := by field_simp
    rw [h3] at h2
    rcases lt_or_gt_of_ne h2 with h | h
    · refine ⟨true, ?_⟩
      have h4 : (if true then -1 else 1) * I.α / I.β = -(I.α / I.β) := by simp [neg_div]
      rw [h4, Complex.neg_im]
      exact neg_pos.2 h
    · refine ⟨false, ?_⟩
      simpa using h
  refine ⟨hβ, o, _, rfl, ho, ?_, ?_⟩
  · have e : (if o then -1 else 1) * I.α / I.β = ((if o then -1 else 1) * I.α / 2) / (I.β / 2) := by
      field_simp
    rw [← b2, e]
    refine jInv_eq_of_range b1 b3 h1 (e ▸ ho) fun z => (b4 z).trans ?_
    cases o
    · simp
    · constructor
      · rintro ⟨m, n, rfl⟩
        exact ⟨-m, n, by simp only [ite_true]; push_cast; ring⟩
      · rintro ⟨m, n, rfl⟩
        exact ⟨-m, n, by simp only [ite_true]; push_cast; ring⟩
  · have e : 5 * ((if o then -1 else 1) * I.α / I.β) =
        ((if o then -1 else 1) * (5 * I.α) / 2) / (I.β / 2) := by
      field_simp
    have h5 : 0 < (5 * ((if o then -1 else 1) * I.α / I.β)).im := by
      have h6 : ∀ z : ℂ, (5 * z).im = 5 * z.im := fun z => by simp [Complex.mul_im]
      rw [h6]
      exact mul_pos (by norm_num) ho
    rw [← a2, e]
    refine jInv_eq_of_range a1 a3 h1 (e ▸ h5) fun z => (a4 z).trans ?_
    cases o
    · simp
    · constructor
      · rintro ⟨m, n, rfl⟩
        exact ⟨-m, n, by simp only [ite_true]; push_cast; ring⟩
      · rintro ⟨m, n, rfl⟩
        exact ⟨-m, n, by simp only [ite_true]; push_cast; ring⟩

end RiemannSurfaceField
