/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunCoeOrdAt

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ofMap_div`

Archimedean step: T3 `ofMap_div`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

variable [T1Space X] [ConnectedSpace X]

/-- **The meromorphic functions on a connected Riemann surface form a field.** -/
noncomputable instance : Field (MeroFun X) where
  __ := (inferInstance : CommRing (MeroFun X))
  exists_pair_ne := ⟨0, 1, fun h => by
    obtain ⟨p⟩ := (inferInstance : Nonempty X)
    have := punctured_neBot p
    have h1 := (ofMap_eq (f := 0) (g := 1) (hf := fun _ => MeromorphicAt.const 0 _) (hg := fun _ => MeromorphicAt.const 1 _)).1 h p
    obtain ⟨x, hx⟩ := h1.exists
    exact zero_ne_one hx⟩
  mul_inv_cancel g hg := by
    obtain ⟨f, hf, rfl⟩ := exists_ofMap g
    rw [ofMap_inv, ofMap_mul]
    exact ofMap_eq (g := 1) (hg := fun _ => MeromorphicAt.const 1 _) |>.2 fun p =>
      (ne_zero_of_ofMap hg p).mono fun x hx => mul_inv_cancel₀ hx
  inv_zero := by
    refine (ofMap_inv (f := (0 : X → ℂ)) (hf := fun _ => MeromorphicAt.const 0 _)).trans ?_
    exact ofMap_eq_zero.2 fun p => .of_forall fun x => inv_zero
  nnqsmul := _
  nnqsmul_def := fun _ _ => rfl
  qsmul := _
  qsmul_def := fun _ _ => rfl

/-- Quotients of meromorphic functions are taken pointwise. -/
theorem ofMap_div {f g : X → ℂ} {hf hg} : ofMap f hf / ofMap g hg = ofMap (f / g) fun p => MeromorphicAt.div (hf p) (hg p) := by
  rw [div_eq_mul_inv, ofMap_inv, ofMap_mul]
  exact ofMap_eq.2 fun p => .of_forall fun x => (div_eq_mul_inv (f x) (g x)).symm

end MeroFun

end RiemannSurfaceField
