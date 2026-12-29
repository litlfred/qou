import MathlibExt.RationalKIndecomposable

/-!
# Primitive classes and products

Let `H` be a graded connected bialgebra over a commutative `ℚ`-algebra `k`, commutative and
cocommutative with signs. There is a linear map `H → Prim H` that is the identity on the primitive
elements and that is a derivation over the counit
(`GradedBialgebra.exists_derivation_eq_self`). So it is zero on a product of two elements of positive
degree, and a primitive element that is a sum of such products is zero.

For `H = H_*(GL(R); ℚ)` the products of two classes of positive degree are the additivity relations.
Hence:

* `KTheory.BlockGroup.additivity_disjoint_primitive`: an additivity relation that is a primitive class
  is zero;
* `KTheory.BlockGroup.primitiveEquiv`: the primitive part of `H_n(GL(R); k)` is `H_n(GL(R); k)` modulo
  the additivity relations.

Reference: J. Milnor and J. Moore (1965), *On the structure of Hopf algebras*, Ann. of Math. 81,
211-264.
-/

open TensorProduct Coalgebra

universe u

namespace GradedBialgebra

variable {k H : Type*} [CommRing k] [Algebra ℚ k] [Ring H] [Algebra k H] [Coalgebra k H]
  {𝒜 : ℕ → Submodule k H} [GradedAlgebra 𝒜]

/-- The operator `(c, p) ↦ (0, c • l)` on `k × Prim H`. Two such operators have product zero. -/
def shift (k H : Type*) [CommRing k] [Ring H] [Algebra k H] [Coalgebra k H] :
    primitive k H →ₗ[k] Module.End k (k × primitive k H) where
  toFun l := LinearMap.inr k k _ ∘ₗ (LinearMap.toSpanSingleton k _ l) ∘ₗ LinearMap.fst k k _
  map_add' a b := LinearMap.ext fun x => by simp
  map_smul' r a := LinearMap.ext fun x => Prod.ext (smul_zero r).symm (smul_comm x.1 r a)

omit [Algebra ℚ k] in
theorem shift_apply (l : primitive k H) (x : k × primitive k H) : shift k H l x = (0, x.1 • l) := rfl

omit [Algebra ℚ k] in
theorem shift_mul (a b : primitive k H) : shift k H a * shift k H b = 0 :=
  LinearMap.ext fun _ => Prod.ext rfl (zero_smul k a)

/-- **A linear projection to the primitive elements that is a derivation over the counit.** -/
theorem exists_derivation_eq_self (h : IsGradedCocommBialgebra 𝒜)
    (h0 : 𝒜 0 ≤ Submodule.span k {(1 : H)})
    (hc : ∀ p q, ∀ x ∈ 𝒜 p, ∀ y ∈ 𝒜 q, x * y = sign k p q • (y * x)) :
    ∃ ψ : H →ₗ[k] primitive k H, (∀ l : primitive k H, ψ l = l) ∧
      ∀ x y, ψ (x * y) = counit (R := k) y • ψ x + counit (R := k) x • ψ y := by
  obtain ⟨hF, hF0⟩ := degree_filtration h h0
  have hb := isColorBialgebra h
  have hf : IsColorBialgebra.IsColorLie (A := Module.End k (k × primitive k H)) hb (shift k H) := fun i j u v hu hv => by
    rw [shift_mul, shift_mul]
    refine Eq.trans ?_ (show (0 : Module.End k (k × primitive k H)) = 0 - sign k i j • 0 by
      rw [smul_zero (A := Module.End k (k × primitive k H))]; exact (sub_zero (0 : Module.End k (k × primitive k H))).symm)
    refine (congrArg (shift k H) (Subtype.ext ?_)).trans (map_zero _)
    exact sub_eq_zero.2 (hc i j u hu v hv)
  obtain ⟨φ, hφ, -⟩ := hb.existsUnique_algHom hF hF0 hf
  have key (x : H) : ∀ c p, φ x (c, p) =
      (counit (R := k) x * c, c • (φ x (1, 0)).2 + counit (R := k) x • p) := by
    have hx : x ∈ Algebra.adjoin k {l : H | l ∈ primitive k H ∧ ∃ i, l ∈ 𝒜 i} :=
      hb.adjoin_eq_top hF hF0 ▸ Algebra.mem_top
    induction hx using Algebra.adjoin_induction with
    | mem x hx =>
      intro c p
      rw [hφ ⟨x, hx.1⟩, shift_apply, shift_apply, hb.counit_primitive hx.1]
      simp
    | algebraMap r =>
      intro c p
      rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, map_smul, h.counit_one]
      exact Prod.ext (by simp) (by simp)
    | add x y _ _ hx hy =>
      intro c p
      rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, hx c p, hy c p]
      refine Prod.ext (add_mul _ _ _).symm ?_
      simp only [Prod.snd_add, smul_add, add_smul]
      abel
    | mul x y _ _ hx hy =>
      intro c p
      rw [map_mul, h.counit_mul, Module.End.mul_apply, Module.End.mul_apply, hy c p, hy 1 0, hx, hx (_ * 1)]
      refine Prod.ext (mul_assoc _ _ _).symm ?_
      simp only [one_smul, mul_one, smul_zero, add_zero, smul_add, smul_smul]
      rw [mul_comm c, mul_comm c, add_assoc]
  refine ⟨LinearMap.snd k k _ ∘ₗ LinearMap.applyₗ (1, 0) ∘ₗ φ.toLinearMap, fun l => ?_, fun x y => ?_⟩
  · change (φ l (1, 0)).2 = l
    rw [hφ, shift_apply, one_smul]
  · change (φ (x * y) (1, 0)).2 = _ • (φ x (1, 0)).2 + _ • (φ y (1, 0)).2
    rw [map_mul, Module.End.mul_apply, key y 1 0, key x]
    simp

end GradedBialgebra

namespace KTheory.BlockGroup

open CategoryTheory SSet groupHomology MonoidalCategory

variable {R : Type u} [Ring R] {Γ : Type u} [Group Γ] (B : BlockGroup R Γ) (k : Type u) [CommRing k]
  [Algebra ℚ k] [SSet.SplitChains k]

/-- A linear map from the total homology to the primitive elements that is additive on block sums. -/
theorem exists_additive_projection : ∃ ψ : (B.product k).Hopf →ₗ[k] primitive k (B.product k).Hopf,
    (∀ l : primitive k (B.product k).Hopf, ψ l = l) ∧ ∀ t : HT k (N Γ ⊗ N Γ),
      ψ (HTmap k (nerveMul B.mul) t) = ψ (HTmap k (SSet.fst _ _) t) + ψ (HTmap k (SSet.snd _ _) t) := by
  obtain ⟨ψ, h₁, h₂⟩ := GradedBialgebra.exists_derivation_eq_self (B.product k).isGradedCocommBialgebra
    (B.grading_zero_le k) fun p q x hx y hy => by
      rw [HomologyProduct.sign_eq]; exact B.mul_comm_sign k p q x hx y hy
  refine ⟨ψ, h₁, fun t => ?_⟩
  obtain ⟨s, rfl⟩ := (crossT_bijective (k := k) (K := N Γ) (L := N Γ)).2 t
  rw [fst_crossT, snd_crossT]
  have h0 : ψ (0 : HT k (N Γ)) = 0 := map_zero ψ
  have ha' (x y : HT k (N Γ)) : ψ (x + y) = ψ x + ψ y := map_add ψ x y
  induction s using TensorProduct.induction_on with
  | zero => simp only [map_zero, h0, add_zero]
  | add a b ha hb => simp only [map_add, ha', ha, hb]; abel
  | tmul x y =>
    refine (h₂ x y).trans ?_
    exact congrArg₂ (· + ·) (map_smul ψ _ _).symm (map_smul ψ _ _).symm

variable {n : ℕ}

/-- **An additivity relation that is a primitive class is zero.** -/
theorem additivity_disjoint_primitive : Disjoint (B.additivity k n) (primitiveHomology k Γ n) := by
  refine Submodule.disjoint_def.2 ?_
  rintro _ ⟨z, rfl⟩ hz
  obtain ⟨ψ, h₁, h₂⟩ := B.exists_additive_projection k
  let j {G : Type u} [Group G] (x : groupHomology (Rep.trivial k G k) n) : HT k (N G) :=
    ι k (N G) n ((nerveEquiv G k n).symm x)
  have hj {G G' : Type u} [Group G] [Group G'] (f : G →* G') (x : groupHomology (Rep.trivial k G k) n) :
      j (homologyMap k f n x) = HTmap k (nmap f) (j x) := by
    refine Eq.trans (congrArg (ι k (N G') n) ?_) (HTmap_ι _ _ _).symm
    rw [LinearEquiv.symm_apply_eq, nerveEquiv_Hmap, LinearEquiv.apply_symm_apply]
  have h := h₂ (HTmap k (prodNerve Γ Γ) (j z))
  rw [← HTmap_comp, ← HTmap_comp, ← HTmap_comp, nerveMul, IsIso.hom_inv_id_assoc] at h
  have h' : ψ (j (homologyMap k B.mul n z)) = ψ (j (homologyMap k (MonoidHom.fst Γ Γ) n z)) +
      ψ (j (homologyMap k (MonoidHom.snd Γ Γ) n z)) := by
    rw [hj, hj, hj]; exact h
  have hd : j (B.additivityDefect k n z) = j (homologyMap k B.mul n z) -
      j (homologyMap k (MonoidHom.fst Γ Γ) n z) - j (homologyMap k (MonoidHom.snd Γ Γ) n z) := by
    simp only [j, additivityDefect, LinearMap.sub_apply, map_sub]
  have hp : (j (B.additivityDefect k n z) : (B.product k).Hopf) ∈ primitive k (B.product k).Hopf := by
    refine ((B.product k).mem_primitive_iff n _).2 ((mem_primH_iff k _ n _).2 ?_)
    rw [LinearEquiv.apply_symm_apply]; exact hz
  have h0 : ψ (j (B.additivityDefect k n z)) = 0 := by
    refine (congrArg ψ hd).trans ?_
    refine (map_sub ψ _ _).trans ?_
    refine (congrArg (· - _) (map_sub ψ _ _)).trans ?_
    rw [h', add_sub_cancel_left, sub_self]
  have h3 : j (B.additivityDefect k n z) = 0 := congrArg Subtype.val ((h₁ ⟨_, hp⟩).symm.trans h0)
  exact (nerveEquiv Γ k n).symm.map_eq_zero_iff.1 ((map_eq_zero_iff _ (ι_injective n)).1 h3)

/-- **The primitive part of the homology is the homology modulo the additivity relations.** -/
noncomputable def primitiveEquiv (hn : n ≠ 0) : primitiveHomology k Γ n ≃ₗ[k]
    groupHomology (Rep.trivial k Γ k) n ⧸ B.additivity k n :=
  (Submodule.quotientEquivOfIsCompl _ _ ⟨B.additivity_disjoint_primitive k,
    codisjoint_iff.2 (B.additivity_sup_primitive k hn)⟩).symm

theorem primitiveEquiv_apply (hn : n ≠ 0) (x : primitiveHomology k Γ n) :
    B.primitiveEquiv k hn x = (B.additivity k n).mkQ x := rfl

end KTheory.BlockGroup
