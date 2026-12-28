import QOU.Transcendental.MathlibExt.QAlien.Tensor.GrApply

/-!
# The summation is compatible with tensor products: `exists_map`

A step of `Tensor`.

Archimedean step: T1 exists_map
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

namespace IsTensor

variable {A B C : QModule} {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b)

include hb

/-- The tensor product of two operators, which is holomorphic or meromorphic if both
operators are. -/
theorem exists_map : ∃ L : (A.E →L[ℂ] A.E) → (B.E →L[ℂ] B.E) → (C.E →L[ℂ] C.E),
    (∀ f g x y, L f g (b x y) = b (f x) (g y)) ∧
      (∀ (D : Set ℂ) (f : ℂ → A.E →L[ℂ] A.E) (g : ℂ → B.E →L[ℂ] B.E), DifferentiableOn ℂ f D →
        DifferentiableOn ℂ g D → DifferentiableOn ℂ (fun z => L (f z) (g z)) D) ∧
      ∀ x (f : ℂ → A.E →L[ℂ] A.E) (g : ℂ → B.E →L[ℂ] B.E), MeromorphicAt f x →
        MeromorphicAt g x → MeromorphicAt (fun z => L (f z) (g z)) x := by
  let T : (A.E →L[ℂ] A.E) → (B.E →L[ℂ] B.E) → (C.E →L[ℂ] C.E) := fun f g =>
    LinearMap.toContinuousLinearMap (hb.isTensor.map hb.isTensor f.toLinearMap g.toLinearMap)
  have hT : ∀ f g x y, T f g (b x y) = b (f x) (g y) := fun f g x y =>
    hb.isTensor.map_eq hb.isTensor _ _ x y
  let L₁ : (A.E →L[ℂ] A.E) →ₗ[ℂ] (C.E →L[ℂ] C.E) :=
    { toFun := fun f => T f 1
      map_add' := fun f g => hb.ext fun x y => by simp [hT]
      map_smul' := fun a f => hb.ext fun x y => by simp [hT] }
  let L₂ : (B.E →L[ℂ] B.E) →ₗ[ℂ] (C.E →L[ℂ] C.E) :=
    { toFun := fun g => T 1 g
      map_add' := fun f g => hb.ext fun x y => by simp [hT]
      map_smul' := fun a f => hb.ext fun x y => by simp [hT] }
  have hLT : ∀ f g, L₁ f * L₂ g = T f g := fun f g => hb.ext fun x y => by
    change T f 1 (T 1 g (b x y)) = T f g (b x y)
    rw [hT, hT, hT]; rfl
  refine ⟨T, hT, fun D f g hf hg => ?_, fun x f g hf hg => ?_⟩
  swap
  · exact (meromorphicAt_mul (meromorphicAt_clm (LinearMap.toContinuousLinearMap L₁) hf)
      (meromorphicAt_clm (LinearMap.toContinuousLinearMap L₂) hg)).congr
        (.of_forall fun z => hLT _ _)
  have h1 := ((LinearMap.toContinuousLinearMap L₁).differentiable.comp_differentiableOn hf).mul
    ((LinearMap.toContinuousLinearMap L₂).differentiable.comp_differentiableOn hg)
  exact h1.congr fun z _ => (hLT _ _).symm

end IsTensor

end QModule

end MathlibExt.QAlien
