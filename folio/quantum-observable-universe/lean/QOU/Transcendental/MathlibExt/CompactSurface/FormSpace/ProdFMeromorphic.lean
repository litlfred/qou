import QOU.Transcendental.MathlibExt.CompactSurface.Differential

/-!
# Holomorphic 1-forms as functions with bounded poles: `prodF_meromorphic`

One step towards `genus_eq_finrank`; see `FormSpace.lean`.

Archimedean step: T3 prodF_meromorphic
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

/-- The functions `h` for which `h dF` has no poles. -/
def dSpace (F : Mero X.X) : Submodule ℂ (Mero X.X) where
  carrier := {h | ∀ x, ∀ m : ℤ, meromorphicOrderAt (dF F x) (chartAt ℂ x x) = m →
    Near (ord x) (-m) h}
  zero_mem' := fun _ _ _ => .inl rfl
  add_mem' := fun h h' x m hm => Near.add (ord_mem x).1 (h x m hm) (h' x m hm)
  smul_mem' := fun c F h x m hm => by
    rw [Algebra.smul_def]
    exact Near.mul_left (ord_mem x).1 (Near.const (ord_mem x).1 (ord_mem x).2.2 c) (h x m hm)

/-- The coefficient of `h dF` in the chart at `x`. -/
noncomputable def prodF (F : Mero X.X) (h : merFun X.X) (x : X.X) (w : ℂ) : ℂ :=
  inChart (h : X.X → ℂ) x w * dF F x w

theorem prodF_meromorphic (F : Mero X.X) (h : merFun X.X) (x : X.X) {u : ℂ}
    (hu : u ∈ (chartAt ℂ x).target) : MeromorphicAt (prodF F h x) u :=
  (meromorphicAt_inChart h x hu).mul (dF_meromorphic F x hu)

end CompactSurface
