import MathlibExt.KanComplex.HomotopyGroup
import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex

/-!
# Horn filling in terms of faces, for Mathlib's Kan complexes

Mathlib defines a Kan complex as a fibrant simplicial set: every map from a horn `Λ[n + 1, k]` extends
to the simplex. Here this is brought to the form with faces (`SSet.HornFilling`): a compatible family
of simplices `y i`, `i ≠ k`, is the family of faces of a simplex.

A simplex of the horn is a map `f : ⦋m⦌ ⟶ ⦋n + 1⦌` that misses some `i ≠ k`. It factors through the face
`i`, and it is sent to the corresponding degeneracy of a face of `y i`. This does not depend on `i`,
because a map that misses two vertices factors through a face of codimension two
(`SSet.map_eq_of_compatible`).
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

variable {X : SSet.{u}}

/-- The value on a simplex of the horn does not depend on the face that contains it. -/
theorem map_eq_of_compatible {n : ℕ} (y : Fin (n + 3) → X _⦋n + 1⦌) (k : Fin (n + 3))
    (h : ∀ i j : Fin (n + 2), i ≤ j → i.castSucc ≠ k → j.succ ≠ k →
      X.δ i (y j.succ) = X.δ j (y i.castSucc)) {m : SimplexCategory} {i j : Fin (n + 3)} (hij : i < j)
    (hi : i ≠ k) (hj : j ≠ k) (g g' : m ⟶ ⦋n + 1⦌)
    (hg : g ≫ SimplexCategory.δ i = g' ≫ SimplexCategory.δ j) :
    X.map g.op (y i) = X.map g'.op (y j) := by
  obtain ⟨i, rfl⟩ := Fin.eq_castSucc_of_ne_last (Fin.ne_last_of_lt hij)
  obtain ⟨j, rfl⟩ := Fin.eq_succ_of_ne_zero (Fin.ne_zero_of_lt hij)
  have hij := Fin.castSucc_lt_succ_iff.mp hij
  obtain ⟨g, rfl⟩ := SimplexCategory.eq_comp_δ_of_not_surjective' g j fun a ha => by
    have h₁ := congrArg (fun f : m ⟶ ⦋n + 2⦌ => f.toOrderHom a) hg
    change (i.castSucc).succAbove (g.toOrderHom a) = j.succ.succAbove (g'.toOrderHom a) at h₁
    rw [ha, Fin.succAbove_of_le_castSucc _ _ (Fin.castSucc_le_castSucc_iff.mpr hij)] at h₁
    exact Fin.succAbove_ne _ _ h₁.symm
  have hg' : g' = g ≫ SimplexCategory.δ i := by
    rw [← cancel_mono (SimplexCategory.δ j.succ), ← hg, Category.assoc, Category.assoc,
      SimplexCategory.δ_comp_δ hij]
  subst hg'
  have e (f : ⦋n⦌ ⟶ ⦋n + 1⦌) (z : X _⦋n + 1⦌) :
      X.map (g ≫ f).op z = X.map g.op (X.map f.op z) := by
    rw [op_comp, X.map_comp]
    rfl
  rw [e, e]
  exact congrArg _ (h i j hij hi hj).symm

/-- A family of simplices whose restrictions agree is the family of faces of a simplex. -/
theorem exists_filler [KanComplex X] {n : ℕ} (k : Fin (n + 2)) (y : Fin (n + 2) → X _⦋n⦌)
    (h : ∀ (m : SimplexCategory) (i j : Fin (n + 2)), i ≠ k → j ≠ k → ∀ g g' : m ⟶ ⦋n⦌,
      g ≫ SimplexCategory.δ i = g' ≫ SimplexCategory.δ j → X.map g.op (y i) = X.map g'.op (y j)) :
    ∃ z : X _⦋n + 1⦌, ∀ i, i ≠ k → X.δ i z = y i := by
  have hf {m : SimplexCategoryᵒᵖ} (f : (Λ[n + 1, k] : SSet.{u}).obj m) :
      ∃ (i : Fin (n + 2)) (_ : i ≠ k) (g : m.unop ⟶ ⦋n⦌),
        stdSimplex.objEquiv f.1 = g ≫ SimplexCategory.δ i := by
    obtain ⟨i, hi⟩ := (Set.ne_univ_iff_exists_notMem _).mp f.2
    rw [Set.mem_union, not_or] at hi
    obtain ⟨g, hg⟩ := SimplexCategory.eq_comp_δ_of_not_surjective' (stdSimplex.objEquiv f.1) i
      fun a ha => hi.1 ⟨a, ha⟩
    exact ⟨i, hi.2, g, hg⟩
  choose c hc g hg using @hf
  let σ₀ : (Λ[n + 1, k] : SSet.{u}) ⟶ X :=
    { app := fun m => TypeCat.ofHom fun f => X.map (g f).op (y (c f))
      naturality := fun m m' φ => by
        ext f
        change X.map (g _).op (y (c _)) = X.map φ (X.map (g f).op (y (c f)))
        have e : X.map φ (X.map (g f).op (y (c f))) = X.map (φ.unop ≫ g f).op (y (c f)) := by
          rw [op_comp, X.map_comp]
          rfl
        rw [e]
        refine h _ _ _ (hc _) (hc _) _ _ ?_
        rw [← hg, Category.assoc, ← hg]
        rfl }
  obtain ⟨σ, hσ⟩ := KanComplex.hornFilling σ₀
  refine ⟨yonedaEquiv σ, fun i hi => ?_⟩
  have hmem : stdSimplex.objEquiv.symm (SimplexCategory.δ i) ∈
      (Λ[n + 1, k] : (Δ[n + 1] : SSet.{u}).Subcomplex).obj (op ⦋n⦌) := by
    refine (Set.ne_univ_iff_exists_notMem _).mpr ⟨i, ?_⟩
    rw [Set.mem_union, not_or]
    exact ⟨fun ⟨a, ha⟩ => Fin.succAbove_ne i a ha, hi⟩
  have h₁ : X.δ i (yonedaEquiv σ) = σ₀.app (op ⦋n⦌) ⟨_, hmem⟩ := by
    rw [hσ]
    refine (ConcreteCategory.congr_hom (σ.naturality (SimplexCategory.δ i).op) _).symm.trans ?_
    exact congrArg (σ.app (op ⦋n⦌)) (congrArg stdSimplex.objEquiv.symm
      (Category.comp_id (SimplexCategory.δ i)))
  rw [h₁]
  refine (h _ _ i (hc _) hi _ (𝟙 _) ?_).trans ?_
  · rw [← hg, Category.id_comp]
    rfl
  · rw [op_id, X.map_id]
    rfl

/-- **Mathlib's Kan complexes fill horns.** -/
instance hornFilling_of_kanComplex [KanComplex X] : HornFilling X where
  fill_zero k y := exists_filler k (fun _ => y) fun m i j hi hj g g' _ => by
    rw [SimplexCategory.isTerminalZero.hom_ext g g']
  fill n k y h := exists_filler k y fun m i j hi hj g g' hg => by
    rcases lt_trichotomy i j with hij | rfl | hij
    · exact map_eq_of_compatible y k h hij hi hj g g' hg
    · rw [(cancel_mono _).mp hg]
    · exact (map_eq_of_compatible y k h hij hj hi g' g hg.symm).symm

end SSet
