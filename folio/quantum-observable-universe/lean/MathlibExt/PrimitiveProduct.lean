import MathlibExt.FreeGroupHomology
import MathlibExt.GroupKunneth
import MathlibExt.HomologicalStability
import MathlibExt.RationalKGroup

/-!
# Primitive homology of products of groups

* `KTheory.eq_add_of_mem_primitiveHomology`: a primitive class of `G × H` is the sum of the classes given by
  its two projections.
* `KTheory.primitiveHomology_free_pi`: the group `Zʳ`, for `Z` infinite cyclic, has no primitive classes
  except zero in degrees `n ≥ 2`.
* `KTheory.mem_primitiveHomology_iff`: if `f` induces isomorphisms on homology in all degrees, a class is
  primitive exactly if its image is primitive.
-/

set_option autoImplicit false

open CategoryTheory

namespace KTheory

universe u

variable (k : Type u) [CommRing k] {G H : Type u} [Group G] [Group H]

/-- A homomorphism `μ : G × G → G` with `μ (g, g) = g` splits a primitive class. -/
theorem eq_add_of_diag {μ : G × G →* G} (hμ : μ.comp ((MonoidHom.id G).prod (MonoidHom.id G)) = MonoidHom.id G)
    {n : ℕ} {x : groupHomology (Rep.trivial k G k) n} (hx : x ∈ primitiveHomology k G n) :
    x = homologyMap k (μ.comp (MonoidHom.inl G G)) n x + homologyMap k (μ.comp (MonoidHom.inr G G)) n x := by
  have h := congrArg (homologyMap k μ n) ((mem_primitiveHomology k).mp hx)
  rw [map_add, ← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp, hμ] at h
  exact (homologyMap_id k n x).symm.trans h

/-- **A primitive class of a product is the sum of its two projections.** -/
theorem eq_add_of_mem_primitiveHomology {n : ℕ} {x : groupHomology (Rep.trivial k (G × H) k) n}
    (hx : x ∈ primitiveHomology k (G × H) n) :
    x = homologyMap k (MonoidHom.inl G H) n (homologyMap k (MonoidHom.fst G H) n x) +
      homologyMap k (MonoidHom.inr G H) n (homologyMap k (MonoidHom.snd G H) n x) := by
  have h := eq_add_of_diag k (μ := (MonoidHom.fst G H).prodMap (MonoidHom.snd G H)) rfl hx
  rwa [show ((MonoidHom.fst G H).prodMap (MonoidHom.snd G H)).comp (MonoidHom.inl _ _) =
      (MonoidHom.inl G H).comp (MonoidHom.fst G H) from rfl,
    show ((MonoidHom.fst G H).prodMap (MonoidHom.snd G H)).comp (MonoidHom.inr _ _) =
      (MonoidHom.inr G H).comp (MonoidHom.snd G H) from rfl, homologyMap_comp, homologyMap_comp] at h

/-- A homomorphism that factors through a free group is zero on homology in degrees `n ≥ 2`. -/
theorem homologyMap_eq_zero_of_free {X : Type u} (p : G →* FreeGroup X) (j : FreeGroup X →* H) (n : ℕ)
    (x : groupHomology (Rep.trivial k G k) (n + 2)) : homologyMap k (j.comp p) (n + 2) x = 0 := by
  have := ModuleCat.subsingleton_of_isZero
    (groupHomology.isZero_freeGroup (Rep.trivial k (FreeGroup X) k) n)
  rw [homologyMap_comp, Subsingleton.elim (homologyMap k p (n + 2) x) 0, map_zero]

/-- **No primitive classes in degrees `n ≥ 2` for a free abelian group of finite rank.** -/
theorem primitiveHomology_free_pi (r n : ℕ) :
    primitiveHomology k (Fin r → FreeGroup PUnit.{u + 1}) (n + 2) = ⊥ := by
  induction r with
  | zero =>
    refine (Submodule.eq_bot_iff _).mpr fun x _ => ?_
    refine Eq.trans ?_ (homologyMap_eq_zero_of_free k (X := PUnit) 1 1 n x)
    rw [Subsingleton.elim ((1 : _ →* (Fin 0 → FreeGroup PUnit.{u + 1})).comp 1) (MonoidHom.id _), homologyMap_id]
  | succ r ih =>
    refine (Submodule.eq_bot_iff _).mpr fun x hx => ?_
    let Z := FreeGroup PUnit.{u + 1}
    let j₁ : Z →* (Fin (r + 1) → Z) := Pi.monoidHom (Fin.cases (MonoidHom.id Z) fun _ => 1)
    let p₁ : (Fin (r + 1) → Z) →* Z := Pi.evalMonoidHom _ 0
    let p₂ : (Fin (r + 1) → Z) →* (Fin r → Z) := Pi.monoidHom fun i => Pi.evalMonoidHom _ i.succ
    let j₂ : (Fin r → Z) →* (Fin (r + 1) → Z) :=
      Pi.monoidHom (Fin.cases 1 fun i => Pi.evalMonoidHom _ i)
    let μ : (Fin (r + 1) → Z) × (Fin (r + 1) → Z) →* (Fin (r + 1) → Z) := Pi.monoidHom
      (Fin.cases (p₁.comp (MonoidHom.fst _ _)) fun i => (Pi.evalMonoidHom _ i.succ).comp (MonoidHom.snd _ _))
    have hμ : μ.comp ((MonoidHom.id _).prod (MonoidHom.id _)) = MonoidHom.id _ :=
      MonoidHom.ext fun a => funext (Fin.cases rfl fun _ => rfl)
    have h₁ : μ.comp (MonoidHom.inl _ _) = j₁.comp p₁ :=
      MonoidHom.ext fun a => funext (Fin.cases rfl fun _ => rfl)
    have h₂ : μ.comp (MonoidHom.inr _ _) = j₂.comp p₂ :=
      MonoidHom.ext fun a => funext (Fin.cases rfl fun _ => rfl)
    have h₃ : homologyMap k p₂ (n + 2) x = 0 :=
      (Submodule.mem_bot k).mp (ih ▸ map_mem_primitiveHomology k p₂ hx)
    rw [eq_add_of_diag k hμ hx, h₁, h₂, homologyMap_eq_zero_of_free, homologyMap_comp k p₂ j₂, h₃, map_zero,
      add_zero]

/-- The product of two homomorphisms that are isomorphisms on homology is one. -/
theorem homologyMap_prodMap_bijective [IsSemisimpleRing k] {G' H' : Type u} [Group G'] [Group H'] (f : G →* G')
    (g : H →* H') (hf : ∀ n, Function.Bijective (homologyMap k f n))
    (hg : ∀ n, Function.Bijective (homologyMap k g n)) (n : ℕ) :
    Function.Bijective (homologyMap k (f.prodMap g) n) := by
  refine (Function.Bijective.of_comp_iff _ (groupHomology.kunneth_bijective (k := k) (G := G) (H := H) n)).mp ?_
  refine (congrArg Function.Bijective (funext fun x =>
    groupHomology.kunneth_naturality (k := k) f g n x)).mp ?_
  exact (groupHomology.kunneth_bijective n).comp (ChainTensor.kunnethSrcMap_bijective _ _ hf hg n)

/-- **Primitive classes are detected by an isomorphism on homology.** -/
theorem mem_primitiveHomology_iff [IsSemisimpleRing k] (f : G →* H)
    (hf : ∀ n, Function.Bijective (homologyMap k f n)) {n : ℕ} {x : groupHomology (Rep.trivial k G k) n} :
    homologyMap k f n x ∈ primitiveHomology k H n ↔ x ∈ primitiveHomology k G n := by
  refine ⟨fun h => (homologyMap_prodMap_bijective k f f hf hf n).1 ?_, map_mem_primitiveHomology k f⟩
  rw [homologyMap_prodMap_diag, LinearMap.add_apply, map_add, homologyMap_prodMap_inl, homologyMap_prodMap_inr]
  exact h

end KTheory
