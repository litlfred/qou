/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/

import QOU.Transcendental.MathlibExt.TopologicalSimplex

/-!
# Naturality of the simplex in coordinates

* `SimplexCategory.toTopHomeo_map`: the homeomorphism with Mathlib's simplex is natural.
* `TopCat.toSSetCoordEquiv_map`, `TopCat.toSSetCoordEquiv_app`: the description of singular
  simplices by coordinates is natural in the simplex and in the space.
-/

set_option autoImplicit false

noncomputable section

universe u

open CategoryTheory Convexity NNReal Opposite

namespace SimplexCategory

@[simp] theorem coe_toTopObjOneHomeo (f : (mk 1).toTopObj) :
    (toTopObjOneHomeo f : ℝ) = (f 0 : ℝ≥0) := rfl

theorem coordHomeo_map {x y : SimplexCategory} (f : x ⟶ y) (w : StdSimplex ℝ (Fin (x.len + 1))) :
    coordHomeo y (w.map f.toOrderHom) = toTopMap f (coordHomeo x w) :=
  coordEquiv_map f w

theorem toTopHomeo_map {x y : SimplexCategory} (f : x ⟶ y) (p : toTop.{u}.obj x) :
    toTopHomeo y (toTop.{u}.map f p) = toTopMap f (toTopHomeo x p) :=
  coordHomeo_map f p.down

end SimplexCategory

namespace TopCat

open SimplexCategory

variable {X Y : TopCat.{u}}

theorem toSSetCoordEquiv_coord {m : SimplexCategoryᵒᵖ} (s : (toSSet.obj X).obj m)
    (w : StdSimplex ℝ (Fin (m.unop.len + 1))) :
    toSSetCoordEquiv X m s (coordHomeo m.unop w) = toSSetObjEquiv X m s w :=
  congrArg (toSSetObjEquiv X m s) ((coordHomeo m.unop).symm_apply_apply w)

theorem toSSetCoordEquiv_map {m m' : SimplexCategoryᵒᵖ} (θ : m ⟶ m')
    (s : (toSSet.obj X).obj m) (p : m'.unop.toTopObj) :
    toSSetCoordEquiv X m' ((toSSet.obj X).map θ s) p =
      toSSetCoordEquiv X m s (toTopMap θ.unop p) := by
  obtain ⟨p, rfl⟩ := (coordHomeo m'.unop).surjective p
  rw [← coordHomeo_map, toSSetCoordEquiv_coord, toSSetCoordEquiv_coord]
  rfl

theorem toSSetCoordEquiv_app (f : X ⟶ Y) {m : SimplexCategoryᵒᵖ} (s : (toSSet.obj X).obj m) :
    toSSetCoordEquiv Y m ((toSSet.map f).app m s) = f.hom.comp (toSSetCoordEquiv X m s) := rfl

end TopCat

end
