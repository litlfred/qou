import QOU.Transcendental.MathlibExt.SingularPi.ArcHomNaturality

/-!
# SingularPi: `exists_piIso`

* `exists_piIso`
* `piIso`: **The homotopy groups by cubes are the homotopy groups of the singular simplicial
  set.**
* `piIso_naturality`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace TopCat

open SSet

variable {n : ℕ} {X Y Z : TopCat.{u}}

variable {N : Type} [DecidableEq N] {x : X}

theorem exists_piIso (n : ℕ) : ∃ e : ∀ (X : TopCat.{u}) (x : X),
    HomotopyGroup.Pi (n + 1) X x ≃* KanPi (singVertex x) n,
    ∀ (X Y : TopCat.{u}) (f : X ⟶ Y) (x : X) (y : Y) (h : f x = y) (a : HomotopyGroup.Pi (n + 1) X x),
      e Y y (HomotopyGroupFunctor.homotopyGroupMap f.hom h a) = kanMap f h n (e X x a) := by
  let i : Fin (n + 1) := 0
  have hM : Fintype.card { j // j ≠ i } = n := by
    rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, Fintype.card_fin]; rfl
  obtain ⟨e, he⟩ := exists_cubeIso.{u} n { j // j ≠ i } hM 0 n (zero_add n).symm
  refine ⟨fun X x => (MulEquiv.ofBijective (arcHom X x i) (arcHom_bijective i)).trans (e X x).symm,
    fun X Y f x y h a => ?_⟩
  refine (MulEquiv.symm_apply_eq _).mpr ?_
  rw [he]
  refine (arcHom_naturality i f h a).trans (congrArg _ ?_)
  exact ((e X x).apply_symm_apply _).symm

/-- **The homotopy groups by cubes are the homotopy groups of the singular simplicial set.** -/
noncomputable def piIso (n : ℕ) (X : TopCat.{u}) (x : X) :
    HomotopyGroup.Pi (n + 1) X x ≃* KanPi (singVertex x) n := (exists_piIso n).choose X x

theorem piIso_naturality {X Y : TopCat.{u}} (f : X ⟶ Y) {x : X} {y : Y} (h : f x = y)
    (a : HomotopyGroup.Pi (n + 1) X x) :
    piIso n Y y (HomotopyGroupFunctor.homotopyGroupMap f.hom h a) = kanMap f h n (piIso n X x a) :=
  (exists_piIso n).choose_spec X Y f x y h a

end TopCat
