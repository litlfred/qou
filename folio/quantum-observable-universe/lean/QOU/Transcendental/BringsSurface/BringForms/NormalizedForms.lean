/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringPolarizationForm
import QOU.Transcendental.BringsSurface.BringForms.BringSetup

/-!
# The normalized basis of the holomorphic forms on Bring's curve

The forms with the coefficients `normCoeff β c`, `c < 4`, are a basis of the holomorphic forms. Over
the curves with the integrals `β (a k - a 4)` they have the identity matrix, and over the curves
with the integrals `α (5 a k - Σ a)` they have the matrix `(α / β) P`, `P = 5 - e eᵀ`,
`e = (1, -1, -1, 1)`.

Archimedean step: T3 `BringSetup.linearIndependent_normCoeff`
-/

set_option autoImplicit false

open Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open BringPolarizationForm

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- The curves `1` and `2` are reversed, to get the signs `(1, -1, -1, 1)` of the matrix. -/
def rev : Fin 4 → Bool := ![false, true, true, false]

/-- The signs `(1, -1, -1, 1)`. -/
noncomputable def sgn4 : Fin 4 → ℂ := ![1, -1, -1, 1]

/-- The coefficients of the normalized forms. -/
noncomputable def normCoeff (β : ℂ) (c : Fin 4) : Fin 5 → ℂ := Pi.single c.castSucc (sgn4 c / β)

theorem sgn4_mul_self (c : Fin 4) : sgn4 c * sgn4 c = 1 := by fin_cases c <;> simp [sgn4]

theorem rev_eq (k : Fin 4) : (if rev k then (-1 : ℂ) else 1) = sgn4 k := by
  fin_cases k <;> simp [rev, sgn4]

theorem normCoeff_castSucc (β : ℂ) (c k : Fin 4) :
    normCoeff β c k.castSucc = if c = k then sgn4 c / β else 0 := by
  simp only [normCoeff, Pi.single_apply, Fin.castSucc_inj, eq_comm]

theorem normCoeff_four (β : ℂ) (c : Fin 4) : normCoeff β c 4 = 0 :=
  Pi.single_eq_of_ne (by revert c; decide) _

theorem normCoeff_sub {β : ℂ} (hβ : β ≠ 0) (c k : Fin 4) :
    (if rev k then -1 else 1) * (β * (normCoeff β c k.castSucc - normCoeff β c 4)) =
      if c = k then 1 else 0 := by
  rw [rev_eq, normCoeff_castSucc, normCoeff_four]
  split
  · rename_i h
    subst h
    field_simp
    linear_combination sgn4_mul_self c
  · ring

theorem normCoeff_sum {β : ℂ} (hβ : β ≠ 0) (c k : Fin 4) {s α : ℂ} :
    (if rev k then -1 else 1) * (s * (α * (5 * normCoeff β c k.castSucc - ∑ i, normCoeff β c i))) =
      s * α / β * polEnd (Pi.single c 1) k := by
  have h1 : ∑ i, normCoeff β c i = sgn4 c / β := by simp [normCoeff]
  have h2 : (polEnd (Pi.single c 1) : Fin 4 → ℂ) k = 5 * (if c = k then 1 else 0) - sgn4 c *
      sgn4 k := by
    change polC _ k = _
    fin_cases c <;> fin_cases k <;> simp [polC, sgn4] <;> norm_num
  rw [rev_eq, normCoeff_castSucc, h1, h2]
  split
  · rename_i h
    subst h
    field_simp
    linear_combination 5 * s * α * sgn4_mul_self c
  · field_simp
    ring

variable {X : CompactRiemannSurface}

theorem BringSetup.linearIndependent_normCoeff (S : BringSetup X) {β : ℂ} (hβ : β ≠ 0) :
    LinearIndependent ℂ fun c => form S.F S.r (normCoeff β c) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg c
  have h5 : ∀ x, ∑ i, (∑ c, g c * normCoeff β c i) * S.F x x i = 0 := fun x => by
    have h6 := congrFun hg x
    rw [Finset.sum_apply] at h6
    have h9 : ∀ T : Fin 4 → ℂ →L[ℂ] ℂ, (∑ j, T j) 1 = ∑ j, T j 1 := fun T =>
      ContinuousLinearMap.sum_apply _ _ _
    have h8 : ∑ c, g c * (((∑ i, normCoeff β c i * S.F x x i) * S.r x) * 1) = 0 :=
      (h9 fun c => g c • form S.F S.r (normCoeff β c) x).symm.trans
        (congrArg (fun T : ℂ →L[ℂ] ℂ => T 1) h6)
    refine mul_right_cancel₀ (S.rnz x) ?_
    rw [zero_mul, ← h8]
    simp only [sum_mul, mul_sum, mul_one]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have h6 := S.nz _ h5 c.castSucc 4
  simp only [normCoeff_castSucc, normCoeff_four, mul_zero, sum_const_zero, mul_ite, sum_ite_eq',
    mem_univ, if_true] at h6
  have h8 : sgn4 c ≠ 0 := left_ne_zero_of_mul_eq_one (sgn4_mul_self c)
  exact (mul_eq_zero.1 h6).resolve_right (div_ne_zero h8 hβ)

set_option synthInstance.maxHeartbeats 400000 in
/-- **The normalized basis.** -/
noncomputable def BringSetup.normBasis (S : BringSetup X)
    (hfin : Module.finrank ℂ (holomorphicForms X) = 4) {β : ℂ} (hβ : β ≠ 0) :
    Module.Basis (Fin 4) ℂ (holomorphicForms X) :=
  basisOfLinearIndependentOfCardEqFinrank
    (b := fun c => (⟨form S.F S.r (normCoeff β c), S.hol _⟩ : holomorphicForms X))
    (LinearIndependent.of_comp (holomorphicForms X).subtype (S.linearIndependent_normCoeff hβ))
    (by rw [hfin]; rfl)

set_option synthInstance.maxHeartbeats 400000 in
theorem BringSetup.normBasis_apply (S : BringSetup X)
    (hfin : Module.finrank ℂ (holomorphicForms X) = 4) {β : ℂ} (hβ : β ≠ 0) (c : Fin 4) :
    (S.normBasis hfin hβ c).1 = form S.F S.r (normCoeff β c) := by
  rw [BringSetup.normBasis, coe_basisOfLinearIndependentOfCardEqFinrank]

end RiemannSurfaceField
