import QOU.Transcendental.MathlibExt.SingularPi.CubeMapConst

/-!
# SingularPi: `exists_cubeIso`

* `pointIso`: cubes of dimension zero are points.
* `stepIso`: a cube is a loop of cubes of lower dimension.
* `exists_cubeIso`: **A cube of dimension `n` lowers the degree by `n`.**

Archimedean step: T3 `exists_cubeIso`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

variable (X) in
/-- Cubes of dimension zero are points. -/
def pointIso (N : Type) [IsEmpty N] (x : X) : X ≅ cubeSpace N X x :=
  isoOfHomeo (genLoopHomeoOfIsEmpty N x).symm

variable (X) in
/-- A cube is a loop of cubes of lower dimension. -/
def stepIso {N : Type} [DecidableEq N] (i : N) (x : X) :
    loopSpace (cubeSpace { j // j ≠ i } X x) constCube ≅ cubeSpace N X x :=
  isoOfHomeo (GenLoop.loopHomeo i).symm

/-- **A cube of dimension `n` lowers the degree by `n`.** -/
theorem exists_cubeIso (n : ℕ) : ∀ (N : Type) [Fintype N] [DecidableEq N], Fintype.card N = n →
    ∀ m l : ℕ, l = m + n → ∃ e : ∀ (X : TopCat.{u}) (x : X),
      KanPi (singVertex x) l ≃* KanPi (singVertex (constCube (N := N) (x := x))) m,
      ∀ (X Y : TopCat.{u}) (f : X ⟶ Y) (x : X) (y : Y) (h : f x = y) (a : KanPi (singVertex x) l),
        e Y y (kanMap f h l a) = kanMap (cubeMap N f h) (cubeMap_const f h) m (e X x a) := by
  induction n with
  | zero =>
    intro N _ _ hN m l hl
    obtain rfl : l = m := hl
    have := Fintype.card_eq_zero_iff.mp hN
    have base (X : TopCat.{u}) (x : X) : (pointIso X N x).hom x = constCube :=
      by refine GenLoop.ext _ _ fun _ => ?_; rfl
    refine ⟨fun X x => kanIso (pointIso X N x) (base X x) l, fun X Y f x y h a => ?_⟩
    have c : f ≫ (pointIso Y N y).hom = (pointIso X N x).hom ≫ cubeMap N f h := by
      refine TopCat.hom_ext (ContinuousMap.ext fun p => GenLoop.ext _ _ fun t => ?_)
      rfl
    have b : (f ≫ (pointIso Y N y).hom) x = constCube :=
      (congrArg (pointIso Y N y).hom h).trans (base Y y)
    rw [kanIso_apply, kanIso_apply, kanMap_comp _ _ _ _ b, kanMap_comp _ _ _ _ (c ▸ b)]
    exact kanMap_congr c _ _ a
  | succ n ih =>
    intro N _ _ hN m l hl
    have hpos : 0 < Fintype.card N := by omega
    obtain ⟨i⟩ := Fintype.card_pos_iff.mp hpos
    have hM : Fintype.card { j // j ≠ i } = n := by
      rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, hN]; rfl
    obtain ⟨e, he⟩ := ih { j // j ≠ i } hM (m + 1) l (by omega)
    have base (X : TopCat.{u}) (x : X) : (stepIso X i x).hom constLoop = constCube :=
      by refine GenLoop.ext _ _ fun _ => ?_; rfl
    refine ⟨fun X x => ((e X x).trans (loopIso _ constCube m)).trans
      (kanIso (stepIso X i x) (base X x) m), fun X Y f x y h a => ?_⟩
    have c : loopMap (cubeMap _ f h) (cubeMap_const f h) ≫ (stepIso Y i y).hom =
        (stepIso X i x).hom ≫ cubeMap N f h := by
      refine TopCat.hom_ext (ContinuousMap.ext fun p => GenLoop.ext _ _ fun t => ?_)
      rfl
    have b : (loopMap (cubeMap _ f h) (cubeMap_const f h) ≫ (stepIso Y i y).hom) constLoop =
        constCube :=
        (congrArg (stepIso Y i y).hom (loopMap_const _ (cubeMap_const f h))).trans (base Y y)
    simp only [MulEquiv.trans_apply]
    rw [he, loopIso_natural, kanIso_apply, kanIso_apply, kanMap_comp _ _ _ _ b,
      kanMap_comp _ _ _ _ (c ▸ b)]
    exact kanMap_congr c _ _ _

end TopCat
