import QOU.Transcendental.MathlibExt.SingularPi.ArcHomBijective

/-!
# SingularPi: `arcHom_naturality`

* `arcHom_naturality`

Archimedean step: T3 `arcHom_naturality`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

variable {N : Type} [DecidableEq N] {x : X}

theorem arcHom_naturality {Y : TopCat.{u}} (i : N) (f : X ⟶ Y) {y : Y} (h : f x = y) :
    letI : Nonempty N := ⟨i⟩
    ∀ a : HomotopyGroup N X x, arcHom Y y i (HomotopyGroupFunctor.homotopyGroupMap f.hom h a) =
      kanMap (cubeMap _ f h) (cubeMap_const f h) 0 (arcHom X x i a) := by
  intro a
  induction a using Quotient.inductionOn with | _ p
  refine Eq.trans ?_ (kanMap_mk (cubeMap { j // j ≠ i } f h) (cubeMap_const f h)
    (arc (Z := cubeSpace { j // j ≠ i } X x) (GenLoop.toLoop i p))).symm
  refine congrArg KanPi.mk (Subtype.ext (sing_ext fun t => ?_))
  rfl

end TopCat
