import MathlibExt.AbelianPrimitives

/-!
# Primitive classes along a homology isomorphism

If the chains over `k` split (`SSet.SplitChains`), for example if `k` is a commutative `ℚ`-algebra, the Künneth theorem gives:

* `KTheory.homologyMap_prodMap_bijective`: if `f : G → G'` and `g : H → H'` induce bijections on
  `H_p(-; k)` for every `p ≤ n`, then `f × g` induces a bijection on `H_n(G × H; k)`.
* `KTheory.mem_primitiveHomology_of_map`: if moreover `f = g`, a class of `H_n(G; k)` whose image
  is primitive is itself primitive.
-/

open CategoryTheory TensorProduct

universe u

namespace ChainTensor

variable {k : Type u} [CommRing k] {C D C' D' : ChainComplex (ModuleCat.{u} k) ℕ}

/-- The source of the Künneth map in degree `n` needs bijections only in degrees `≤ n`. -/
theorem kunnethSrcMap_bijective_le (f : C ⟶ C') (g : D ⟶ D') {n : ℕ}
    (hf : ∀ p ≤ n, Function.Bijective (HomologicalComplex.homologyMap f p))
    (hg : ∀ q ≤ n, Function.Bijective (HomologicalComplex.homologyMap g q)) :
    Function.Bijective (kunnethSrcMap f g n) := by
  let e : (∀ pq : Pair n, C.homology pq.1.1 ⊗[k] D.homology pq.1.2) ≃ₗ[k]
      (∀ pq : Pair n, C'.homology pq.1.1 ⊗[k] D'.homology pq.1.2) :=
    LinearEquiv.piCongrRight fun pq => TensorProduct.congr
      (LinearEquiv.ofBijective _ (hf pq.1.1 (by have := sum_eq pq; omega)))
      (LinearEquiv.ofBijective _ (hg pq.1.2 (by have := sum_eq pq; omega)))
  have : ⇑(kunnethSrcMap f g n) = ⇑e := rfl
  rw [this]
  exact e.bijective

end ChainTensor

namespace KTheory

variable {k : Type u} [CommRing k] [SSet.SplitChains k]
  {G H G' H' : Type u} [Group G] [Group H] [Group G'] [Group H']

/-- **Künneth for maps**: bijections in degrees `≤ n` give a bijection on the product in
degree `n`. -/
theorem homologyMap_prodMap_bijective (f : G →* G') (g : H →* H') {n : ℕ}
    (hf : ∀ p ≤ n, Function.Bijective (homologyMap k f p))
    (hg : ∀ q ≤ n, Function.Bijective (homologyMap k g q)) :
    Function.Bijective (homologyMap k (f.prodMap g) n) := by
  have hK := groupHomology.kunneth_bijective (k := k) (G := G) (H := H) n
  have hK' := groupHomology.kunneth_bijective (k := k) (G := G') (H := H') n
  have hS := ChainTensor.kunnethSrcMap_bijective_le
    (groupHomology.chainsMap f (groupHomology.trivialMap k f))
    (groupHomology.chainsMap g (groupHomology.trivialMap k g)) hf hg
  have e : ⇑(homologyMap k (f.prodMap g) n) ∘ ⇑(groupHomology.kunneth k G H n) =
      ⇑(groupHomology.kunneth k G' H' n) ∘ ⇑(ChainTensor.kunnethSrcMap
        (groupHomology.chainsMap f (groupHomology.trivialMap k f))
        (groupHomology.chainsMap g (groupHomology.trivialMap k g)) n) :=
    funext fun x => (groupHomology.kunneth_naturality f g n x).symm
  rw [← Function.Bijective.of_comp_iff _ hK, e]
  exact hK'.comp hS

/-- **A class whose image under a homology isomorphism is primitive is primitive.** -/
theorem mem_primitiveHomology_of_map (f : G →* G') {n : ℕ}
    (hf : ∀ p ≤ n, Function.Bijective (homologyMap k f p))
    {x : groupHomology (Rep.trivial k G k) n}
    (hx : homologyMap k f n x ∈ primitiveHomology k G' n) :
    x ∈ primitiveHomology k G n := by
  rw [mem_primitiveHomology]
  apply (homologyMap_prodMap_bijective f f hf hf).1
  rw [homologyMap_prodMap_diag, (mem_primitiveHomology k).1 hx, map_add,
    homologyMap_prodMap_inl, homologyMap_prodMap_inr]

end KTheory
