/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringPeriods.BringSetupFormSum
import QOU.Transcendental.BringsSurface.BringForms.LoopIntegral
import QOU.Transcendental.BringsSurface.BringPeriods.LatticeOfFunctionals
import QOU.Transcendental.BringsSurface.BringPeriods.PathIntegrals

/-!
# The periods of the normalized forms along all closed paths

The vectors of the integrals of the four normalized forms along the closed paths through a point of
Bring's curve are the lattice `ℤ⁴ + τ P ℤ⁴`.

**Why.** Let a real linear functional have integral values at the periods along the eight closed
curves of the symplectic basis. Then the corresponding form has a primitive modulo the numbers with
an integral real part, so the functional has an integral value at the periods along every closed
path. Eight such functionals are the coordinates of the lattice. Conversely the eight vectors that
generate the lattice are periods along closed paths.

Archimedean step: T2 `ChamberIntegrals.periodSubgroup_eq`
-/

set_option autoImplicit false

open Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Core.AngledGluing MathlibExt.FormPrimitive

open BringPolarizationForm BringJacobianIsogeny BringJacobianProduct

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X} (I : ChamberIntegrals B)

/-- **The period lattice.** -/
theorem ChamberIntegrals.periodSubgroup_eq {Λ : AddSubgroup ℂ} (hΛ : IsDiscreteGroup Λ) {u : X.X →
    ℂ}
    (hu : IsTorusMap Λ (form B.F B.r coeffB) u) (hβ : I.β ≠ 0) {o : Bool} {τ : ℂ}
    (hτ : τ = (if o then -1 else 1) * I.α / I.β) (hT : 0 < τ.im) (x : X.X) :
    periodSubgroup (fun c => form B.F B.r (normCoeff I.β⁻¹ c))
      (fun _ => exists_isPrim (B.hol _)) x =
      jacLattice (k := 3) τ bringSigns := by
  have hs : (if o then (-1 : ℂ) else 1) = 1 ∨ (if o then (-1 : ℂ) else 1) = -1 := by
      cases o <;> simp
  have hs2 : (if o then (-1 : ℂ) else 1) * (if o then (-1 : ℂ) else 1) = 1 := by cases o <;> simp
  apply le_antisymm
  · rintro v ⟨γ, hγ⟩
    refine mem_jacLattice_of_functionals hT fun b h1 h2 => ?_
    suffices h0 : ∃ w, IsTorusMap reInt (form B.F B.r fun i => ∑ c, b c * normCoeff I.β⁻¹ c i) w by
      obtain ⟨w, hw⟩ := h0
      have h3 := HasIntegral.sum hγ b
      rw [B.form_sum] at h3
      exact hw.mem_of_closed h3
    refine I.exists_isTorusMap (fun k => ?_) fun k => ?_
    · have h3 : I.β * (∑ c, b c * normCoeff I.β⁻¹ c k.castSucc - ∑ c, b c * normCoeff I.β⁻¹ c 4) =
          eOne k * b k := by
        have h4 : ∑ c, b c * (if c = k then 1 else 0) = b k := by simp
        rw [← h4]
        simp only [← normCoeff_sub (mul_inv_cancel₀ hβ) _ k, reversed_eq]
        have h5 : ∀ A : ℂ, eOne k * (eOne k * A) = A := fun A => by
          linear_combination A * eOne_mul_self (R := ℂ) k
        rw [← h5 (I.β * _)]
        congr 1
        simp only [Fin.sum_univ_four]
        ring
      rw [h3]
      exact sign_mul_mem (eOne_eq k) (h1 k)
    · have h3 : I.α * (5 * ∑ c, b c * normCoeff I.β⁻¹ c k.castSucc -
          ∑ i, ∑ c, b c * normCoeff I.β⁻¹ c i) = (if o then -1 else 1) * (eOne k *
            ∑ c, b c * (τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) k)) := by
        have h4 : ∀ c, τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) k =
            eOne k * ((if o then -1 else 1) *
              (I.α * (5 * normCoeff I.β⁻¹ c k.castSucc - ∑ i, normCoeff I.β⁻¹ c i))) := fun c => by
          rw [hτ, div_eq_mul_inv, ← normCoeff_sum _ _ _ c k, reversed_eq]
        simp only [h4]
        generalize hε : (if o then (-1 : ℂ) else 1) = ε at *
        have h5 : ∀ A : ℂ, ε * (eOne k * (eOne k * (ε * A))) = A := fun A => by
          linear_combination (A * ε * ε) * eOne_mul_self (R := ℂ) k + A * hs2
        rw [← h5 (I.α * _)]
        congr 2
        simp only [Fin.sum_univ_four, Fin.sum_univ_five]
        ring
      rw [h3]
      exact sign_mul_mem hs (sign_mul_mem (eOne_eq k) (h2 k))
  · haveI : LocallyPathConnectedSpace X.X := ChartedSpace.locPathConnectedSpace ℂ X.X
    haveI : PathConnectedSpace X.X := pathConnectedSpace_iff_connectedSpace.2 inferInstance
    have key : ∀ (t : Bool) (k : Fin 4), (fun c => if t then
        τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) k else if c = k then 1 else 0) ∈
        periodSubgroup (fun c => form B.F B.r (normCoeff I.β⁻¹ c))
          (fun _ => exists_isPrim (B.hol _)) x := fun t k => by
      let δ := PathConnectedSpace.somePath x
          (B.triangulation.point ((loop o t k).withSign (reversed k)).start)
      choose d hd using fun c => B.exists_hasIntegral hΛ hu δ (normCoeff I.β⁻¹ c)
      refine periodSubgroup_le _ hd
        ⟨B.triangulation.path ((loop o t k).withSign (reversed k)), fun c => ?_⟩
      have h1 := I.hasIntegral_loop (normCoeff I.β⁻¹ c) (reversed k) o t k
      cases t
      · rw [if_neg Bool.false_ne_true, normCoeff_sub (mul_inv_cancel₀ hβ) c k] at h1
        exact h1
      · rw [if_pos rfl, mul_assoc, normCoeff_sum _ _ _ c k, ← div_eq_mul_inv, ← hτ] at h1
        exact h1
    exact jacLattice_le (key false) (key true)

end RiemannSurfaceField
