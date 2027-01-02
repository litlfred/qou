import MathlibExt.NerveProduct

/-!
# The homology of `GL(R)` as a graded bialgebra

The homology of `GL(R)` and of `E(R)`, with the product from the block sum of matrices, is a graded
bialgebra that is commutative and cocommutative with the sign `(-1)^(p q)`
(`SSet.HomologyProduct.isGradedCocommBialgebra`, `KTheory.BlockGroup.mul_comm_sign`). Its primitive
elements of degree `n` are the primitive classes of group homology (`groupHomology.mem_primH_iff`,
`KTheory.BlockGroup.mem_primitive_iff`).
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct SSet

universe u

namespace SSet.HomologyProduct

variable {k : Type u} [CommRing k] {K : SSet.{u}} (m : HomologyProduct k K)

/-- **The homology of a simplicial set with a product** is a graded cocommutative bialgebra. -/
theorem isGradedCocommBialgebra [SSet.SplitChains k] :
    GradedBialgebra.IsGradedCocommBialgebra m.grading where
  comul_one := m.comul_one
  comul_mul := m.comul_mul
  counit_one := m.isColorBialgebra.counit_one
  counit_mul := m.counit_mul
  counit_eq_zero := m.isColorBialgebra.counit_eq_zero
  comul_mem := m.isColorBialgebra.comul_mem
  cocomm x := by
    let c : m.Hopf ⊗[k] m.Hopf →ₗ[k] m.Hopf ⊗[k] m.Hopf :=
      (GradedTensorProduct.of k m.grading m.grading).symm.toLinearMap ∘ₗ
        (GradedTensorProduct.comm m.grading m.grading).toLinearMap ∘ₗ
          (GradedTensorProduct.of k m.grading m.grading).toLinearMap
    have h : c = braidT k K K := HT_hom_ext₂ fun p q x y => by
      refine (GradedTensorProduct.comm_coe_tmul_coe (R := k) m.grading m.grading
        ⟨m.inc p x, ⟨x, rfl⟩⟩ ⟨m.inc q y, ⟨y, rfl⟩⟩).trans ?_
      refine Eq.trans ?_ (braidT_ι p q x y).symm
      rw [← sign_eq, GradedBialgebra.sign, Int.cast_smul_eq_zsmul, mul_comm p q]
      rfl
    refine (GradedTensorProduct.of k m.grading m.grading).symm.injective ?_
    exact (LinearMap.congr_fun h (Coalgebra.comul x)).trans
      ((braidT_comul x).trans (LinearEquiv.symm_apply_apply _ _).symm)

/-- If the product is commutative on homology, then it is commutative with the sign `(-1)^(p q)`. -/
theorem mul_comm_sign (h : ∀ x : HT k (K ⊗ K), HTmap k (exch K K ≫ m.μ) x = HTmap k m.μ x) (p q : ℕ) :
    ∀ x ∈ m.grading p, ∀ y ∈ m.grading q, x * y = (-1 : k) ^ (p * q) • (y * x) := by
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
  have e : HTmap k (exch K K) (crossT k K K (ι k K p x ⊗ₜ ι k K q y)) =
      ((-1 : k) ^ (p * q)) • crossT k K K (ι k K q y ⊗ₜ ι k K p x) := by
    rw [crossT_ι rfl, HTmap_ι, cross_swap rfl (add_comm q p), map_smul, crossT_ι (add_comm q p)]
  refine (h (crossT k K K (ι k K p x ⊗ₜ ι k K q y))).symm.trans ?_
  rw [HTmap_comp, e]
  exact map_smul (HTmap k m.μ) _ _

theorem mem_primitive_iff [SSet.SplitChains k] (n : ℕ) (z : H k K n) :
    m.inc n z ∈ Coalgebra.primitive k m.Hopf ↔ z ∈ primH k m.e n :=
  Coalgebra.mem_primitive.trans isPrimitive_ι_iff

end SSet.HomologyProduct

namespace groupHomology

variable {G H : Type u} [Group G] [Group H] (k : Type u) [CommRing k]

variable (G) in
/-- The homology of the nerve is the homology of the group. -/
noncomputable def nerveEquiv (n : ℕ) : SSet.H k (N G) n ≃ₗ[k] groupHomology (Rep.trivial k G k) n :=
  ((HomologicalComplex.homologyFunctor _ _ n).mapIso (nerveIso k G)).toLinearEquiv

theorem nerveEquiv_Hmap (f : G →* H) (n : ℕ) (z : SSet.H k (N G) n) :
    nerveEquiv H k n (Hmap k (nmap f) n z) = KTheory.homologyMap k f n (nerveEquiv G k n z) := by
  have e := congrArg (fun φ => HomologicalComplex.homologyMap φ n) (nerveIso_naturality (k := k) f)
  simp only [HomologicalComplex.homologyMap_comp] at e
  exact congrArg (fun φ => φ.hom z) e

theorem diag_eq : diag (N G) = nmap ((MonoidHom.id G).prod (MonoidHom.id G)) ≫ prodNerve G G := by
  refine NatTrans.ext (funext fun Δ => ConcreteCategory.hom_ext _ _ fun x => ?_)
  have h₁ := congrArg (fun f => f.app _ x)
    ((nmap_comp ((MonoidHom.id G).prod (MonoidHom.id G)) (MonoidHom.fst G G)).symm.trans nmap_id)
  have h₂ := congrArg (fun f => f.app _ x)
    ((nmap_comp ((MonoidHom.id G).prod (MonoidHom.id G)) (MonoidHom.snd G G)).symm.trans nmap_id)
  exact Prod.ext h₁.symm h₂.symm

/-- **The primitive classes of the nerve are those of group homology.** -/
theorem mem_primH_iff (v : (N G) _⦋0⦌) (n : ℕ) (z : SSet.H k (N G) n) :
    z ∈ primH k v n ↔ nerveEquiv G k n z ∈ KTheory.primitiveHomology k G n := by
  obtain rfl : v = vertex G := Subsingleton.elim _ _
  have inj : Function.Injective (Hmap k (prodNerve G G) n) :=
    Function.LeftInverse.injective (g := Hmap k (inv (prodNerve G G)) n) fun z => by
      rw [← Hmap_comp, IsIso.hom_inv_id, Hmap_id]
  rw [mem_primH, KTheory.mem_primitiveHomology, ← nerveEquiv_Hmap, ← nerveEquiv_Hmap,
    ← nerveEquiv_Hmap, ← map_add, (nerveEquiv (G × G) k n).injective.eq_iff, diag_eq, atRight_eq,
    atLeft_eq, Hmap_comp, Hmap_comp, Hmap_comp, ← map_add, inj.eq_iff]

theorem exch_nerveMul (μ : G × G →* G) : exch (N G) (N G) ≫ nerveMul μ =
    nerveMul (μ.comp (MulEquiv.prodComm (M := G) (N := G)).toMonoidHom) := by
  let s : G × G →* G × G := (MulEquiv.prodComm (M := G) (N := G)).toMonoidHom
  have e : prodNerve G G ≫ exch (N G) (N G) = nmap s ≫ prodNerve G G := by
    refine NatTrans.ext (funext fun Δ => ConcreteCategory.hom_ext _ _ fun x => ?_)
    have h₁ := congrArg (fun f => f.app _ x) (nmap_comp s (MonoidHom.fst G G))
    have h₂ := congrArg (fun f => f.app _ x) (nmap_comp s (MonoidHom.snd G G))
    exact Prod.ext h₁ h₂
  rw [nerveMul, nerveMul, IsIso.eq_inv_comp, ← Category.assoc, e, Category.assoc,
    IsIso.hom_inv_id_assoc, nmap_comp]

end groupHomology

namespace KTheory.BlockGroup

open groupHomology

variable {R : Type u} [Ring R] {Γ : Type u} [Group Γ] (B : BlockGroup R Γ) (k : Type u) [CommRing k]

/-- **The product of the homology of `Γ` is commutative with the sign `(-1)^(p q)`.** -/
theorem mul_comm_sign (p q : ℕ) : ∀ x ∈ (B.product k).grading p, ∀ y ∈ (B.product k).grading q,
    x * y = (-1 : k) ^ (p * q) • (y * x) := by
  refine (B.product k).mul_comm_sign (fun x => ?_) p q
  change HTmap k (exch _ _ ≫ nerveMul B.mul) x = HTmap k (nerveMul B.mul) x
  rw [exch_nerveMul, nerveMul, nerveMul, HTmap_comp, HTmap_comp,
    HTmap_eq_of_finConj k B.finConj_swap]

theorem grading_zero_le : (B.product k).grading 0 ≤ Submodule.span k {(1 : (B.product k).Hopf)} := by
  rintro _ ⟨z, rfl⟩
  exact H_zero_induction
    (S := (Submodule.span k {(1 : (B.product k).Hopf)}).comap ((B.product k).inc 0))
    (fun w => by
      rw [Subsingleton.elim w (B.product k).e]
      exact Submodule.mem_span_singleton_self _) z

/-- The parts of the bialgebra are the homology groups of `Γ`. -/
noncomputable def gradingEquiv (n : ℕ) :
    (B.product k).grading n ≃ₗ[k] groupHomology (Rep.trivial k Γ k) n :=
  (LinearEquiv.ofInjective ((B.product k).inc n) (ι_injective n)).symm.trans (nerveEquiv Γ k n)

/-- The primitive elements are the primitive classes. -/
theorem mem_primitive_iff [SSet.SplitChains k] (n : ℕ) (x : (B.product k).grading n) :
    (x : (B.product k).Hopf) ∈ Coalgebra.primitive k (B.product k).Hopf ↔
      B.gradingEquiv k n x ∈ primitiveHomology k Γ n := by
  obtain ⟨z, rfl⟩ := (LinearEquiv.ofInjective ((B.product k).inc n) (ι_injective n)).surjective x
  have e : B.gradingEquiv k n (LinearEquiv.ofInjective ((B.product k).inc n) (ι_injective n) z) =
      nerveEquiv Γ k n z := congrArg (nerveEquiv Γ k n) (LinearEquiv.symm_apply_apply _ z)
  rw [e]
  exact ((B.product k).mem_primitive_iff n z).trans (mem_primH_iff k _ n z)

end KTheory.BlockGroup
