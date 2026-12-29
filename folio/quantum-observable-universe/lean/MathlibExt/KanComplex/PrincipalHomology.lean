import MathlibExt.FibrePowers
import MathlibExt.KanComplex.SimplicialGroup
import Mathlib.AlgebraicTopology.SimplicialSet.Monoidal

/-!
# The quotient by a free action of an acyclic simplicial group

Let a simplicial group `G` act freely on `X` with quotient `Y`. If `G` is acyclic, in the sense that the
projections `Z ⊗ G ⟶ Z` induce isomorphisms on homology with coefficients in the ring `k` for all
simplicial sets `Z` (`SSet.IsAcyclicFactor`), then `X ⟶ Y` induces isomorphisms on homology
(`SSet.IsPrincipal.bijective_homologyMap`).

The fibre product of `q + 2` copies of `X` over `Y` is the product of that of `q + 1` copies
with `G`.
So the diagonals in the fibre products are isomorphisms on homology, and `SSet.bijective_of_diagonal`
applies.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial HomologicalComplex MonoidalCategory

universe u

namespace SSet

variable (k : Type u) [Ring k] {X Y : SSet.{u}}

/-- A map that is bijective in each degree is bijective on homology. -/
theorem homologyMap_bijective_of_bijective (f : X ⟶ Y) (h : ∀ Δ, Function.Bijective (f.app Δ))
    (m : ℕ) : Function.Bijective (homologyMap ((chains k).map f) m) := by
  have : IsIso f := (NatTrans.isIso_iff_isIso_app _).mpr fun Δ => (isIso_iff_bijective _).mpr (h Δ)
  exact ConcreteCategory.bijective_of_isIso _

theorem homologyMap_comp_bijective_iff {Z : SSet.{u}} (f : X ⟶ Y) (g : Y ⟶ Z) (m : ℕ)
    (hg : Function.Bijective (homologyMap ((chains k).map g) m)) :
    Function.Bijective (homologyMap ((chains k).map (f ≫ g)) m) ↔
      Function.Bijective (homologyMap ((chains k).map f) m) := by
  rw [Functor.map_comp, homologyMap_comp]
  exact Function.Bijective.of_comp_iff' hg _

/-- The product with `G` does not change the homology. -/
def IsAcyclicFactor (G : SSet.{u}) : Prop := ∀ (Z : SSet.{u}) (m : ℕ),
  Function.Bijective (homologyMap ((chains k).map (CartesianMonoidalCategory.fst Z G)) m)

variable {G : SSet.{u}} [∀ Δ, Group (G.obj Δ)] [∀ Δ, MulAction (G.obj Δ) (X.obj Δ)]
  [IsSimplicialAction G X] {p : X ⟶ Y} (hp : IsPrincipal G p)

/-- The product of a fibre product with `G` is the next fibre product. -/
def shearMap (q : ℕ) : fibrePower p q ⊗ G ⟶ fibrePower p (q + 1) where
  app Δ := TypeCat.ofHom fun z => ⟨Fin.cons (z.2 • z.1.1 0) z.1.1, by
    have h : ∀ i, p.app _ ((Fin.cons (z.2 • z.1.1 0) z.1.1 : Fin (q + 2) → X.obj Δ) i) =
        p.app _ (z.1.1 0) := fun i => by
      refine Fin.cases ?_ (fun i => ?_) i
      · exact (hp.app_eq_iff _ _).mpr ⟨z.2⁻¹, inv_smul_smul _ _⟩
      · exact z.1.2 _ _
    exact fun i j => (h i).trans (h j).symm⟩
  naturality Δ Δ' f := by
    refine ConcreteCategory.hom_ext _ _ fun z => Subtype.ext (funext fun i => ?_)
    refine Fin.cases ?_ (fun i => ?_) i
    · exact (IsSimplicialAction.map_smul f z.2 (z.1.1 0)).symm
    · rfl

theorem shearMap_bijective (q : ℕ) (Δ : SimplexCategoryᵒᵖ) :
    Function.Bijective ((shearMap hp q).app Δ) := by
  constructor
  · rintro ⟨z, g⟩ ⟨z', g'⟩ h
    have h : (Fin.cons (g • z.1 0) z.1 : Fin (q + 2) → X.obj Δ) = Fin.cons (g' • z'.1 0) z'.1 :=
      congrArg Subtype.val h
    obtain ⟨h₁, h₂⟩ := Fin.cons_inj.mp h
    obtain rfl := Subtype.ext h₂
    exact congrArg (z, ·) (hp.free _ _ _ h₁)
  · intro z
    obtain ⟨g, hg⟩ := (hp.app_eq_iff _ _).mp (z.2 1 0)
    refine ⟨((omitFactor p 0).app _ z, g), Subtype.ext (funext fun i => ?_)⟩
    refine Fin.cases ?_ (fun i => ?_) i
    · exact hg
    · rfl

variable {k}

include hp in
/-- **The quotient by a free action of an acyclic simplicial group has the same homology.** -/
theorem IsPrincipal.bijective_homologyMap (hG : IsAcyclicFactor k G) (m : ℕ) :
    Function.Bijective (homologyMap ((chains k).map p) m) := by
  refine bijective_of_diagonal k hp.surjective (fun q m => ?_) m
  induction q with
  | zero =>
    refine homologyMap_bijective_of_bijective k _ (fun Δ => ⟨fun a b h => ?_,
      fun (z : (fibrePower p 0).obj Δ) => ⟨z.1 0, ?_⟩⟩) m
    · exact congrFun (congrArg Subtype.val h) 0
    · exact Subtype.ext (funext fun i => by rw [Fin.fin_one_eq_zero i]; rfl)
  | succ q ih =>
    refine (homologyMap_comp_bijective_iff k (diagonal p (q + 1)) (omitFactor p 0) m ?_).mp ih
    refine ((Function.Bijective.of_comp_iff _
      (homologyMap_bijective_of_bijective k _ (shearMap_bijective hp q) m)).mp ?_)
    have h : shearMap hp q ≫ omitFactor p 0 = CartesianMonoidalCategory.fst _ _ := rfl
    have h₁ := hG (fibrePower p q) m
    rw [← h, Functor.map_comp, homologyMap_comp] at h₁
    exact h₁

end SSet
