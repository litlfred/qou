import MathlibExt.HomotopyGroupTensor
import QOU.Transcendental.MathlibExt.RationalPlus.HurewiczPiTmul

/-!
# RationalPlus: `hurewiczPi_naturality`

* `hurewiczPi_naturality`: the Hurewicz map is natural.

Archimedean step: T3 `hurewiczPi_naturality`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace TopCat

variable {X Y : TopCat.{u}} (k : Type u) [CommRing k]

/-- The Hurewicz map is natural. -/
theorem hurewiczPi_naturality (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y) (n : ℕ)
    (t : k ⊗[ℤ] Additive (HomotopyGroup.Pi (n + 2) X x)) :
    hurewiczPi k Y y n (piTensor k f h n t) = Hmap k (toSSet.map f) (n + 2) (hurewiczPi k X x n t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul r a =>
    refine Eq.trans ?_ (congrArg (Hmap k (toSSet.map f) (n + 2)) (hurewiczPi_tmul k x n r a.toMul)).symm
    refine (hurewiczPi_tmul k y n r (HomotopyGroupFunctor.homotopyGroupMap f.hom h a.toMul)).trans ?_
    rw [piIso_naturality]
    subst h
    exact (homologyMap_hurewiczTensor k (singVertex x) n (toSSet.map f)
      (r ⊗ₜ Additive.ofMul (piIso (n + 1) X x a.toMul))).symm

end TopCat
