/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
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

theorem sign_mul_mem {e z : ℂ} (he : e = 1 ∨ e = -1) (hz : z ∈ reInt) : e * z ∈ reInt := by
  rcases he with rfl | rfl
  · rwa [one_mul]
  · rw [neg_one_mul]; exact reInt.neg_mem hz

theorem sgn4_eq (k : Fin 4) : sgn4 k = 1 ∨ sgn4 k = -1 := by fin_cases k <;> simp [sgn4]

theorem BringSetup.form_sum (B : BringSetup X) (b : Fin 4 → ℂ) (N : Fin 4 → Fin 5 → ℂ) :
    ∑ c, b c • form B.F B.r (N c) = form B.F B.r fun i => ∑ c, b c * N c i := by
  funext x
  refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
  have h9 : ∀ T : Fin 4 → ℂ →L[ℂ] ℂ, (∑ j, T j) 1 = ∑ j, T j 1 := fun T =>
    ContinuousLinearMap.sum_apply _ _ _
  rw [Finset.sum_apply]
  refine (h9 fun c => b c • form B.F B.r (N c) x).trans ?_
  show ∑ c, b c * (((∑ i, N c i * B.F x x i) * B.r x) * 1) =
    ((∑ i, (∑ c, b c * N c i) * B.F x x i) * B.r x) * 1
  simp only [Fin.sum_univ_four, Fin.sum_univ_five]
  ring

/-- **The period lattice.** -/
theorem ChamberIntegrals.periodSubgroup_eq {Λ : AddSubgroup ℂ} (hΛ : IsDiscreteGroup Λ) {u : X.X →
    ℂ}
    (hu : IsTorusMap Λ (form B.F B.r coeffB) u) (hβ : I.β ≠ 0) {o : Bool} {τ : ℂ}
    (hτ : τ = (if o then -1 else 1) * I.α / I.β) (hT : 0 < τ.im) (x : X.X) :
    periodSubgroup (fun c => form B.F B.r (normCoeff I.β c)) (fun _ => exists_isPrim (B.hol _)) x =
      jacLattice (k := 3) τ bringSigns := by
  have hs : (if o then (-1 : ℂ) else 1) = 1 ∨ (if o then (-1 : ℂ) else 1) = -1 := by
      cases o <;> simp
  have hs2 : (if o then (-1 : ℂ) else 1) * (if o then (-1 : ℂ) else 1) = 1 := by cases o <;> simp
  apply le_antisymm
  · rintro v ⟨γ, hγ⟩
    refine mem_jacLattice_of_functionals hT fun b h1 h2 => ?_
    suffices h0 : ∃ w, IsTorusMap reInt (form B.F B.r fun i => ∑ c, b c * normCoeff I.β c i) w by
      obtain ⟨w, hw⟩ := h0
      have h3 := HasIntegral.sum hγ b
      rw [B.form_sum] at h3
      exact hw.mem_of_closed h3
    refine I.exists_isTorusMap (fun k => ?_) fun k => ?_
    · have h3 : I.β * (∑ c, b c * normCoeff I.β c k.castSucc - ∑ c, b c * normCoeff I.β c 4) =
          sgn4 k * b k := by
        have h4 : ∑ c, b c * (if c = k then 1 else 0) = b k := by simp
        rw [← h4]
        simp only [← normCoeff_sub hβ _ k, rev_eq]
        have h5 : ∀ A : ℂ, sgn4 k * (sgn4 k * A) = A := fun A => by
          linear_combination A * sgn4_mul_self k
        rw [← h5 (I.β * _)]
        congr 1
        simp only [Fin.sum_univ_four]
        ring
      rw [h3]
      exact sign_mul_mem (sgn4_eq k) (h1 k)
    · have h3 : I.α * (5 * ∑ c, b c * normCoeff I.β c k.castSucc -
          ∑ i, ∑ c, b c * normCoeff I.β c i) = (if o then -1 else 1) * (sgn4 k *
            ∑ c, b c * (τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) k)) := by
        have h4 : ∀ c, τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) k =
            sgn4 k * ((if o then -1 else 1) *
              (I.α * (5 * normCoeff I.β c k.castSucc - ∑ i, normCoeff I.β c i))) := fun c => by
          rw [hτ, ← normCoeff_sum hβ c k, rev_eq]
        simp only [h4]
        generalize hε : (if o then (-1 : ℂ) else 1) = ε at *
        have h5 : ∀ A : ℂ, ε * (sgn4 k * (sgn4 k * (ε * A))) = A := fun A => by
          linear_combination (A * ε * ε) * sgn4_mul_self k + A * hs2
        rw [← h5 (I.α * _)]
        congr 2
        simp only [Fin.sum_univ_four, Fin.sum_univ_five]
        ring
      rw [h3]
      exact sign_mul_mem hs (sign_mul_mem (sgn4_eq k) (h2 k))
  · haveI : LocPathConnectedSpace X.X := ChartedSpace.locPathConnectedSpace ℂ X.X
    haveI : PathConnectedSpace X.X := pathConnectedSpace_iff_connectedSpace.2 inferInstance
    have key : ∀ (t : Bool) (k : Fin 4), (fun c => if t then
        τ * (polEnd (Pi.single c 1) : Fin 4 → ℂ) k else if c = k then 1 else 0) ∈
        periodSubgroup (fun c => form B.F B.r (normCoeff I.β c))
          (fun _ => exists_isPrim (B.hol _)) x := fun t k => by
      let δ := PathConnectedSpace.somePath x
          (B.triangulation.point ((loop o t k).withSign (rev k)).start)
      choose d hd using fun c => B.exists_hasIntegral hΛ hu δ (normCoeff I.β c)
      refine periodSubgroup_le _ hd
        ⟨B.triangulation.path ((loop o t k).withSign (rev k)), fun c => ?_⟩
      have h1 := I.hasIntegral_loop (normCoeff I.β c) (rev k) o t k
      cases t
      · rw [if_neg Bool.false_ne_true, normCoeff_sub hβ c k] at h1
        exact h1
      · rw [if_pos rfl, mul_assoc, normCoeff_sum hβ c k, ← hτ] at h1
        exact h1
    exact jacLattice_le (key false) (key true)

end RiemannSurfaceField
