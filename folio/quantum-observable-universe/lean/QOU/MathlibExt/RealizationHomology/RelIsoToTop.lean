import QOU.Transcendental.MathlibExt.RealizationHomology.CellIso

/-!
# RealizationHomology: `relIso_toTop`

* `relIso_toTop`
* `compare`: the comparison map from the chains of a simplicial set to the singular chains of its
  realization.
* `compare_naturality`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

open TopCat

variable {k : Type u} [Ring k] {F' K' F K : SSet.{u}} {m : ℕ}

namespace IsAttach

variable {f' : F' ⟶ K'} {y' : K' _⦋m⦌} {f : F ⟶ K} {y : K _⦋m⦌} (h' : IsAttach f' y')
  (h : IsAttach f y) (p : F' ⟶ F) (q : K' ⟶ K) (w : f' ≫ q = p ≫ f) (hq : q.app _ y' = y)

include h' h w hq in
theorem relIso_toTop :
    RelIso ((TopCat.chains k).map (toTop.map f')) ((TopCat.chains k).map (toTop.map f))
      ((TopCat.chains k).map (toTop.map p)) ((TopCat.chains k).map (toTop.map q))
      (by simp only [← Functor.map_comp, w]) := by
  have step {F K : SSet.{u}} {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y) :
      RelIso ((TopCat.chains k).map (toTop.map f)) ((TopCat.chains k).map (subι (punctured y)))
        ((TopCat.chains k).map h.toPunctured) (𝟙 _)
        (by rw [Category.comp_id, ← Functor.map_comp]; rfl) := by
    have := h.mono
    have := mono_chains (k := k) (toTop.map f) (toTop_map_injective f)
    have := mono_chains (k := k) (subι (punctured y)) Subtype.val_injective
    exact RelIso.of_quasiIso _ (h.quasiIso_toPunctured k) inferInstance
  have pp (x : toTop.obj K') (hx : x ∈ punctured y') : toTop.map q x ∈ punctured y := by
    intro e
    rcases h'.exists_point x with ⟨a, rfl⟩ | ⟨t, ht, rfl⟩
    · refine h.map_mem_punctured (toTop.map p a) (Eq.trans ?_ e)
      rw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply, ← Functor.map_comp,
        ← Functor.map_comp, w]
    · rw [map_pointOf q hq] at e
      exact hx (congrArg _ (h.eq_of_interior ht e))
  have M := relIso_of_iso (k := k) (toTop.map q) (isOpen_punctured y') h'.isOpen_openCell
    (isOpen_punctured y) h.isOpen_openCell h'.punctured_union h.punctured_union
    (mapSub (toTop.map q) pp) rfl
    (cellIso h' h q hq) rfl (fun x _ hx e => hx (by rw [e, map_pointOf q hq]))
  exact (step h).of_comp_right ((step h').comp M) (by rw [Category.comp_id, Category.id_comp])

end IsAttach

variable (k) in
/-- The comparison map from the chains of a simplicial set to the singular chains of its
realization. -/
noncomputable def compare (K : SSet.{u}) : (chains k).obj K ⟶ (TopCat.chains k).obj (toTop.obj K) :=
  (chains k).map (sSetTopAdj.unit.app K)

theorem compare_naturality (q : K' ⟶ K) :
    (chains k).map q ≫ compare k K = compare k K' ≫ (TopCat.chains k).map (toTop.map q) :=
  ((chains k).map_comp _ _).symm.trans
    ((congrArg (chains k).map (sSetTopAdj.unit.naturality q)).trans ((chains k).map_comp _ _))

end SSet
