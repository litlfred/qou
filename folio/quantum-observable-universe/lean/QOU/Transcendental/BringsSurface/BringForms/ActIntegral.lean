/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.MathlibExt.FormPrimitive.Pullback
import QOU.Transcendental.MathlibExt.FormPrimitive.Sum

/-!
# Integrals along the images of a map under the permutations

Let `G j` be a primitive of the form of the coordinate `xⱼ` along a map `f`. Then
`sgn(g) Σⱼ a(g j) G j` is a primitive of the form of `Σ aᵢ xᵢ` along `g ∘ f`.

Archimedean step: T2 `BringSetup.isPrimAlong_act`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X) {Z : Type*} [TopologicalSpace Z]

/-- The form of a linear form is a combination of the forms of the coordinates. -/
theorem BringSetup.form_eq_sum (a : Fin 5 → ℂ) :
    form B.F B.r a = ∑ j, a j • form B.F B.r (Pi.single j 1) := by
  funext x
  refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
  rw [Finset.sum_apply]
  have h : ∀ T : Fin 5 → ℂ →L[ℂ] ℂ, (∑ j, T j) 1 = ∑ j, T j 1 := fun T =>
    ContinuousLinearMap.sum_apply _ _ _
  refine Eq.trans ?_ (h fun j => a j • form B.F B.r (Pi.single j 1) x).symm
  show ((∑ i, a i * B.F x x i) * B.r x) * 1 =
    ∑ j, a j * (((∑ i, (Pi.single j 1 : Fin 5 → ℂ) i * B.F x x i) * B.r x) * 1)
  simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
    if_true, mul_one, Finset.sum_mul, mul_assoc]

theorem BringSetup.act_comp (g : Perm (Fin 5)) (f : Z → X.X) :
    B.S.act g⁻¹ ∘ (fun z => B.S.act g (f z)) = f :=
  funext fun z => (B.model.act_laws B.S).2.2.1 g (f z)

theorem BringSetup.isPrimAlong_act {f : Z → X.X} {G : Fin 5 → Z → ℂ}
    (h : ∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) f (G j)) (g : Perm (Fin 5))
    (a : Fin 5 → ℂ) :
    IsPrimAlong (form B.F B.r a) (fun z => B.S.act g (f z))
      fun z => ((Perm.sign g : ℤ) : ℂ) * ∑ j, a (g j) * G j z := by
  have h1 := IsPrimAlong.sum h fun j => ((Perm.sign g : ℤ) : ℂ) * a (g j)
  have h2 : ∑ j, (((Perm.sign g : ℤ) : ℂ) * a (g j)) • form B.F B.r (Pi.single j 1) =
      form B.F B.r (fun j => ((Perm.sign g : ℤ) : ℂ) * a (g j)) :=
    (B.form_eq_sum fun j => ((Perm.sign g : ℤ) : ℂ) * a (g j)).symm
  rw [h2, ← B.act_comp g f] at h1
  have h3 := h1.pullback (B.diff g⁻¹)
  have h4 := B.pull g⁻¹ fun j => ((Perm.sign g : ℤ) : ℂ) * a (g j)
  have h5 : ((Perm.sign g : ℤ) : ℂ) * ((Perm.sign g : ℤ) : ℂ) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
  have h6 : ((Perm.sign g⁻¹ : ℤ) : ℂ) • form B.F B.r
      ((fun j => ((Perm.sign g : ℤ) : ℂ) * a (g j)) ∘ ⇑g⁻¹) = form B.F B.r a := by
    funext x
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show ((Perm.sign g⁻¹ : ℤ) : ℂ) * (((∑ i, ((Perm.sign g : ℤ) : ℂ) * a (g (g⁻¹ i)) *
      B.F x x i) * B.r x) * 1) = ((∑ i, a i * B.F x x i) * B.r x) * 1
    simp only [Perm.apply_inv_self, mul_assoc, ← Finset.mul_sum, Perm.sign_inv]
    rw [← mul_assoc, h5, one_mul]
  rw [h6] at h4
  have h7 : (fun z => ∑ j, ((Perm.sign g : ℤ) : ℂ) * a (g j) * G j z) =
      fun z => ((Perm.sign g : ℤ) : ℂ) * ∑ j, a (g j) * G j z := by
    funext z; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => mul_assoc _ _ _
  rw [h7] at h3
  exact h4 ▸ h3

end RiemannSurfaceField
