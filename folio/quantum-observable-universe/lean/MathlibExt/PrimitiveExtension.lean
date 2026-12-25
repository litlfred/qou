import MathlibExt.GroupExtensionHomology
import MathlibExt.PrimitiveProduct

/-!
# Splitting an extension up to homology

Let `1 → E → G → Q → 1` be exact, `φ : T ≅ Q`, and `ψ : E × T → G` a homomorphism over `Q`. Its restriction to
`E` is an endomorphism `F` of `E`.

* `KTheory.homologyMap_bijective_of_split`: if `F` is an isomorphism on homology, so is `ψ`.
* `KTheory.bijOn_primitiveHomology`: if moreover `T` has no primitive classes in degree `n`, then `E → G` is an
  isomorphism on the primitive classes of degree `n`.
-/

set_option autoImplicit false

open CategoryTheory

namespace KTheory

universe u

variable (k : Type u) [CommRing k]

/-- A bijective homomorphism is an isomorphism on homology. -/
theorem homologyMap_bijective_of_bijective {G H : Type u} [Group G] [Group H] (f : G →* H)
    (hf : Function.Bijective f) (n : ℕ) : Function.Bijective (homologyMap k f n) := by
  let e := MulEquiv.ofBijective f hf
  refine Function.bijective_iff_has_inverse.mpr ⟨homologyMap k e.symm.toMonoidHom n, fun x => ?_, fun x => ?_⟩
  · rw [← homologyMap_comp, show e.symm.toMonoidHom.comp f = MonoidHom.id G from
      MonoidHom.ext fun g => e.symm_apply_apply g, homologyMap_id]
  · rw [← homologyMap_comp, show f.comp e.symm.toMonoidHom = MonoidHom.id H from
      MonoidHom.ext fun g => e.apply_symm_apply g, homologyMap_id]

variable {E T G Q : Type u} [Group E] [Group T] [Group G] [Group Q] [SSet.SplitChains k]

/-- **An extension is split up to homology.** -/
theorem homologyMap_bijective_of_split {j : E →* G} {π : G →* Q} (hj : Function.Injective j)
    (hπ : Function.Surjective π) (hπj : ∀ g, π g = 1 ↔ g ∈ j.range) {φ : T →* Q} (hφ : Function.Bijective φ)
    {ψ : E × T →* G} (hψ : ∀ x, π (ψ x) = φ x.2) {F : E →* E} (hF : ∀ x, ψ (x, 1) = j (F x))
    (hF' : ∀ n, Function.Bijective (homologyMap k F n)) (n : ℕ) : Function.Bijective (homologyMap k ψ n) := by
  let p : E × T →* Q := φ.comp (MonoidHom.snd E T)
  have hp : π.comp ψ = p := MonoidHom.ext hψ
  refine homologyMap_bijective_of_ker k p (hφ.2.comp Prod.snd_surjective) π hπ ψ hp (fun n => ?_) n
  let a : E →* p.ker := (MonoidHom.inl E T).codRestrict _ fun x => map_one φ
  let b : E →* π.ker := j.codRestrict _ fun x => (hπj _).mpr ⟨x, rfl⟩
  have ha : Function.Bijective a := by
    refine ⟨fun x y h => congrArg (fun z => z.1.1) h, fun z => ⟨z.1.1, Subtype.ext (Prod.ext rfl ?_)⟩⟩
    exact (hφ.1 (Eq.trans z.2 (map_one φ).symm)).symm
  have hb : Function.Bijective b := by
    refine ⟨fun x y h => hj (congrArg Subtype.val h), fun z => ?_⟩
    obtain ⟨x, hx⟩ := (hπj _).mp z.2
    exact ⟨x, Subtype.ext hx⟩
  have e : (SSet.kerMap π ψ hp).comp a = b.comp F := MonoidHom.ext fun x => Subtype.ext (hF x)
  refine (Function.Bijective.of_comp_iff _ (homologyMap_bijective_of_bijective k a ha n)).mp ?_
  refine (congrArg Function.Bijective (funext fun x => ?_)).mpr
    ((homologyMap_bijective_of_bijective k b hb n).comp (hF' n))
  rw [Function.comp_apply, Function.comp_apply, ← homologyMap_comp, ← homologyMap_comp, e]

/-- **A factor without primitive classes can be left out.** -/
theorem bijOn_primitiveHomology {ψ : E × T →* G} (hψ : ∀ n, Function.Bijective (homologyMap k ψ n)) {n : ℕ}
    (hT : primitiveHomology k T n = ⊥) : Set.BijOn (homologyMap k (ψ.comp (MonoidHom.inl E T)) n)
      (primitiveHomology k E n) (primitiveHomology k G n) := by
  refine ⟨fun x hx => map_mem_primitiveHomology k _ hx, fun x _ y _ h => ?_, fun y hy => ?_⟩
  · rw [homologyMap_comp, homologyMap_comp] at h
    have h := congrArg (homologyMap k (MonoidHom.fst E T) n) ((hψ n).1 h)
    rwa [← homologyMap_comp, ← homologyMap_comp, MonoidHom.fst_comp_inl, homologyMap_id, homologyMap_id] at h
  · obtain ⟨z, rfl⟩ := (hψ n).2 y
    have hz := (mem_primitiveHomology_iff k ψ hψ).mp hy
    have h₂ : homologyMap k (MonoidHom.snd E T) n z = 0 :=
      (Submodule.mem_bot k).mp (hT ▸ map_mem_primitiveHomology k (MonoidHom.snd E T) hz)
    have h := eq_add_of_mem_primitiveHomology k hz
    rw [h₂, map_zero, add_zero] at h
    exact ⟨_, map_mem_primitiveHomology k (MonoidHom.fst E T) hz,
      (homologyMap_comp k _ _ n _).trans (congrArg _ h.symm)⟩

end KTheory
