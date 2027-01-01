import MathlibExt.HomologyCoalgebra
import MathlibExt.MilnorMoore

/-!
# The homology of a simplicial set with a product

Let `K` be a simplicial set with a map `μ : K × K → K` and a vertex `e`. Suppose that `μ` is
associative with unit `e` after passage to homology. This holds for an H-space, and for the nerve of
a group with a homomorphism `G × G → G` that is associative and unital up to inner automorphisms.

* `SSet.HomologyProduct`: these data.
* `SSet.HomologyProduct.Hopf`: the total homology of `K`, with the product `x y = μ_* (x × y)`.
* `SSet.HomologyProduct.isColorBialgebra`: it is a graded bialgebra, cocommutative with the sign
  rule. Commutativity of the product is not assumed.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct DirectSum

universe u

namespace SSet

open EZ

variable {k : Type u} [CommRing k]

section Middle

variable {K L M N : SSet.{u}}

/-- The inverse of `prodAssoc`. -/
def prodAssocInv (K L M : SSet.{u}) : K ⊗ (L ⊗ M) ⟶ (K ⊗ L) ⊗ M where
  app _ := TypeCat.ofHom fun x => ((x.1, x.2.1), x.2.2)
  naturality _ _ _ := rfl

/-- The exchange of the two middle factors. -/
def middle (K L M N : SSet.{u}) : (K ⊗ L) ⊗ (M ⊗ N) ⟶ (K ⊗ M) ⊗ (L ⊗ N) where
  app _ := TypeCat.ofHom fun x => ((x.1.1, x.2.1), (x.1.2, x.2.2))
  naturality _ _ _ := rfl

theorem HTmap_crossT (f : K ⟶ M) (g : L ⟶ N) (x : HT k K) (y : HT k L) :
    HTmap k (f ⊗ₘ g) (crossT k K L (x ⊗ₜ y)) = crossT k M N (HTmap k f x ⊗ₜ HTmap k g y) :=
  (crossT_naturality f g (x ⊗ₜ y)).symm

theorem assoc_crossT (x : HT k K) (y : HT k L) (z : HT k M) :
    HTmap k (prodAssoc K L M) (crossT k _ _ (crossT k _ _ (x ⊗ₜ y) ⊗ₜ z)) =
      crossT k _ _ (x ⊗ₜ crossT k _ _ (y ⊗ₜ z)) := crossT_assoc ((x ⊗ₜ y) ⊗ₜ z)

theorem assocInv_crossT (x : HT k K) (y : HT k L) (z : HT k M) :
    HTmap k (prodAssocInv K L M) (crossT k _ _ (x ⊗ₜ crossT k _ _ (y ⊗ₜ z))) =
      crossT k _ _ (crossT k _ _ (x ⊗ₜ y) ⊗ₜ z) := by
  rw [← assoc_crossT, ← HTmap_comp]
  exact HTmap_id _

theorem exch_crossT {p q : ℕ} (x : H k K p) (y : H k L q) :
    HTmap k (exch K L) (crossT k _ _ (ι k K p x ⊗ₜ ι k L q y)) =
      ((-1 : k) ^ (p * q)) • crossT k _ _ (ι k L q y ⊗ₜ ι k K p x) := by
  rw [crossT_ι rfl, HTmap_ι, cross_swap rfl (add_comm q p), map_smul, crossT_ι (add_comm q p)]

theorem middle_crossT {q r : ℕ} (a : HT k K) (b : H k L q) (c : H k M r) (d : HT k N) :
    HTmap k (middle K L M N) (crossT k _ _ (crossT k _ _ (a ⊗ₜ ι k L q b) ⊗ₜ
      crossT k _ _ (ι k M r c ⊗ₜ d))) = ((-1 : k) ^ (q * r)) •
        crossT k _ _ (crossT k _ _ (a ⊗ₜ ι k M r c) ⊗ₜ crossT k _ _ (ι k L q b ⊗ₜ d)) := by
  have e : middle K L M N = prodAssoc K L (M ⊗ N) ≫ (𝟙 K ⊗ₘ (prodAssocInv L M N ≫
      (exch L M ⊗ₘ 𝟙 N) ≫ prodAssoc M L N)) ≫ prodAssocInv K M (L ⊗ N) := rfl
  rw [e, HTmap_comp, assoc_crossT, HTmap_comp, HTmap_crossT, HTmap_id, HTmap_comp, assocInv_crossT,
    HTmap_comp, HTmap_crossT, HTmap_id, exch_crossT, ← smul_tmul', map_smul, map_smul,
    assoc_crossT, tmul_smul, map_smul, map_smul, assocInv_crossT]

end Middle

/-- The cross product of the classes of two vertices. -/
theorem cross_point_point {K L : SSet.{u}} (v : K _⦋0⦌) (w : L _⦋0⦌) :
    cross (add_zero 0) (point k v ⊗ₜ point k w) = point k (L := K ⊗ L) (v, w) := by
  refine (congrArg (HomologicalComplex.homologyMap (awPair k K L) 0).hom
    (ChainTensor.cross_cls _ _ _)).trans ((ChainTensor.homologyMap_cls _ _).trans ?_)
  exact congrArg (ChainTensor.cls _ 0) (Subtype.ext (awPair_zero K L v w))

variable (k) in
/-- A product on `K` that is associative and unital after passage to homology. -/
structure HomologyProduct (K : SSet.{u}) where
  /-- The product. -/
  μ : K ⊗ K ⟶ K
  /-- The unit. -/
  e : K _⦋0⦌
  assoc (x : HT k ((K ⊗ K) ⊗ K)) :
    HTmap k ((μ ⊗ₘ 𝟙 K) ≫ μ) x = HTmap k (prodAssoc K K K ≫ (𝟙 K ⊗ₘ μ) ≫ μ) x
  one_mul (x : HT k K) : HTmap k μ (crossT k K K (ι k K 0 (point k e) ⊗ₜ x)) = x
  mul_one (x : HT k K) : HTmap k μ (crossT k K K (x ⊗ₜ ι k K 0 (point k e))) = x

namespace HomologyProduct

variable {K : SSet.{u}}

/-- The total homology of `K`, with the product induced by `μ`. -/
def Hopf (_ : HomologyProduct k K) : Type u := HT k K

variable (m : HomologyProduct k K)

noncomputable instance : AddCommGroup m.Hopf := inferInstanceAs (AddCommGroup (HT k K))
noncomputable instance : Module k m.Hopf := inferInstanceAs (Module k (HT k K))

/-- The product `x y = μ_* (x × y)`. -/
noncomputable def mulT : HT k K →ₗ[k] HT k K →ₗ[k] HT k K :=
  TensorProduct.curry (HTmap k m.μ ∘ₗ crossT k K K)

theorem mulT_apply (x y : HT k K) : m.mulT x y = HTmap k m.μ (crossT k K K (x ⊗ₜ y)) := rfl

theorem mulT_assoc (x y z : HT k K) : m.mulT (m.mulT x y) z = m.mulT x (m.mulT y z) := by
  have h1 := HTmap_crossT (k := k) m.μ (𝟙 K) (crossT k K K (x ⊗ₜ y)) z
  have h2 := HTmap_crossT (k := k) (𝟙 K) m.μ x (crossT k K K (y ⊗ₜ z))
  rw [HTmap_id] at h1 h2
  rw [mulT_apply, mulT_apply, mulT_apply, mulT_apply, ← h1, ← h2, ← HTmap_comp, m.assoc,
    HTmap_comp, assoc_crossT, HTmap_comp]

noncomputable instance : Ring m.Hopf :=
  { (inferInstance : AddCommGroup m.Hopf) with
    mul := fun x y => m.mulT x y
    one := ι k K 0 (point k m.e)
    mul_assoc := m.mulT_assoc
    one_mul := m.one_mul
    mul_one := m.mul_one
    zero_mul := fun x => LinearMap.congr_fun (map_zero m.mulT) x
    mul_zero := fun x => map_zero (m.mulT x)
    left_distrib := fun x y z => map_add (m.mulT x) y z
    right_distrib := fun x y z => LinearMap.congr_fun (map_add m.mulT x y) z }

noncomputable instance : Algebra k m.Hopf :=
  Algebra.ofModule (fun r x y => LinearMap.congr_fun (map_smul m.mulT r x) y)
    fun r x y => map_smul (m.mulT x) r y

theorem mul_def (x y : m.Hopf) : x * y = HTmap k m.μ (crossT k K K (x ⊗ₜ y)) := rfl

theorem one_def : (1 : m.Hopf) = ι k K 0 (point k m.e) := rfl

/-- The inclusion of `H_n`. -/
noncomputable def inc (n : ℕ) : H k K n →ₗ[k] m.Hopf := ι k K n

/-- The grading. -/
noncomputable def grading (n : ℕ) : Submodule k m.Hopf := LinearMap.range (m.inc n)

theorem inc_mul_inc (p q : ℕ) (x : H k K p) (y : H k K q) :
    m.inc p x * m.inc q y = m.inc (p + q) (Hmap k m.μ (p + q) (cross rfl (x ⊗ₜ y))) :=
  (congrArg (HTmap k m.μ) (crossT_ι rfl x y)).trans (HTmap_ι _ _ _)

theorem hom_ext {N : Type*} [AddCommGroup N] [Module k N] {f g : m.Hopf →ₗ[k] N}
    (h : ∀ n x, f (m.inc n x) = g (m.inc n x)) : f = g :=
  HT_hom_ext (K := K) h

/-- The components of an element. -/
noncomputable def dec : m.Hopf →ₗ[k] ⨁ n, m.grading n :=
  DirectSum.lmap (M := fun n => H k K n) fun n => LinearMap.rangeRestrict (m.inc n)

theorem dec_inc (n : ℕ) (x : H k K n) :
    m.dec (m.inc n x) = DirectSum.lof k ℕ (fun n => m.grading n) n ⟨m.inc n x, x, rfl⟩ :=
  DirectSum.lmap_lof (M := fun n => H k K n) (fun n => LinearMap.rangeRestrict (m.inc n)) n x

instance : SetLike.GradedMonoid m.grading where
  one_mem := ⟨_, rfl⟩
  mul_mem := by
    rintro p q _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
    exact ⟨_, (m.inc_mul_inc p q x y).symm⟩

noncomputable instance : DirectSum.Decomposition m.grading :=
  DirectSum.Decomposition.ofLinearMap m.grading m.dec
    (m.hom_ext fun n x => by
      rw [LinearMap.comp_apply, dec_inc]
      exact DirectSum.coeLinearMap_of m.grading n _)
    (DirectSum.linearMap_ext k fun n => LinearMap.ext fun ⟨_, x, hx⟩ => by
      subst hx
      refine (congrArg m.dec (DirectSum.coeLinearMap_of m.grading n _)).trans ?_
      exact m.dec_inc n x)

noncomputable instance : GradedAlgebra m.grading where

section Bialgebra

variable [SplitChains k]

noncomputable instance : Coalgebra k m.Hopf := inferInstanceAs (Coalgebra k (HT k K))

theorem comul_def (x : m.Hopf) : Coalgebra.comul (R := k) x = comulT k K x := rfl

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
/-- The comultiplication of a product. -/
theorem crossT_comul_mul (x y : m.Hopf) :
    crossT k K K (Coalgebra.comul (R := k) (x * y)) =
      HTmap k (m.μ ⊗ₘ m.μ) (HTmap k (middle K K K K) (crossT k _ _
        (crossT k K K (comulT k K x) ⊗ₜ crossT k K K (comulT k K y)))) := by
  refine (crossT_comulT _).trans ?_
  rw [mul_def, crossT_comulT, crossT_comulT, ← HTmap_crossT, ← HTmap_comp, ← HTmap_comp,
    ← HTmap_comp]
  rfl

/-- The exchange of the middle factors, and the product. -/
noncomputable def mulMid : HT k (K ⊗ K) ⊗[k] HT k (K ⊗ K) →ₗ[k] HT k (K ⊗ K) :=
  HTmap k (m.μ ⊗ₘ m.μ) ∘ₗ HTmap k (middle K K K K) ∘ₗ crossT k _ _

omit [SplitChains k] in
theorem mulMid_inc {q r : ℕ} (a d : m.Hopf) (b : H k K q) (c : H k K r) :
    m.mulMid (crossT k K K (a ⊗ₜ ι k K q b) ⊗ₜ crossT k K K (ι k K r c ⊗ₜ d)) =
      ((-1 : k) ^ (q * r)) • crossT k K K ((a * m.inc r c) ⊗ₜ (m.inc q b * d)) := by
  refine (congrArg (HTmap k (m.μ ⊗ₘ m.μ)) (middle_crossT a b c d)).trans ?_
  rw [map_smul, HTmap_crossT]
  rfl

omit [SplitChains k] in
theorem sign_eq (i j : ℕ) : GradedBialgebra.sign k i j = (-1 : k) ^ (i * j) := by
  have h : ∀ n : ℕ, ((((-1 : ℤˣ) ^ n : ℤˣ) : ℤ) : k) = (-1 : k) ^ n := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, pow_succ, ← ih]; simp
  exact h (i * j)

omit [SplitChains k] in
/-- The product in the graded tensor product, for homogeneous inner factors. -/
theorem of_mul_of (a d : m.Hopf) {q r : ℕ} {b c : m.Hopf} (hb : b ∈ m.grading q)
    (hc : c ∈ m.grading r) :
    GradedTensorProduct.of k m.grading m.grading (a ⊗ₜ b) *
        GradedTensorProduct.of k m.grading m.grading (c ⊗ₜ d) =
      ((-1 : k) ^ (q * r)) • GradedTensorProduct.of k m.grading m.grading ((a * c) ⊗ₜ (b * d)) := by
  refine (GradedTensorProduct.tmul_coe_mul_coe_tmul m.grading m.grading a ⟨b, hb⟩ ⟨c, hc⟩ d).trans
    ?_
  rw [← sign_eq, GradedBialgebra.sign, Int.cast_smul_eq_zsmul]
  rfl

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
omit [SplitChains k] in
/-- The cross product of a product in the graded tensor product. -/
theorem crossT_of_mul_of (s t : m.Hopf ⊗[k] m.Hopf) :
    crossT k K K ((GradedTensorProduct.of k m.grading m.grading).symm
      (GradedTensorProduct.of k m.grading m.grading s *
        GradedTensorProduct.of k m.grading m.grading t)) =
      m.mulMid (crossT k K K s ⊗ₜ crossT k K K t) := by
  have key : ∀ (q r : ℕ) (a d : m.Hopf) (b : H k K q) (c : H k K r),
      crossT k K K ((GradedTensorProduct.of k m.grading m.grading).symm
      (GradedTensorProduct.of k m.grading m.grading (a ⊗ₜ m.inc q b) *
        GradedTensorProduct.of k m.grading m.grading (m.inc r c ⊗ₜ d))) =
      m.mulMid (crossT k K K (a ⊗ₜ m.inc q b) ⊗ₜ crossT k K K (m.inc r c ⊗ₜ d)) := by
    intro q r a d b c
    rw [m.of_mul_of a d ⟨b, rfl⟩ ⟨c, rfl⟩, map_smul, LinearEquiv.symm_apply_apply, map_smul]
    exact (m.mulMid_inc a d b c).symm
  let lhs : m.Hopf ⊗[k] m.Hopf →ₗ[k] m.Hopf ⊗[k] m.Hopf →ₗ[k] HT k (K ⊗ K) :=
    ((LinearMap.mul k (GradedTensorProduct k m.grading m.grading)).compl₁₂
      (GradedTensorProduct.of k m.grading m.grading).toLinearMap
      (GradedTensorProduct.of k m.grading m.grading).toLinearMap).compr₂
      (crossT k K K ∘ₗ (GradedTensorProduct.of k m.grading m.grading).symm.toLinearMap)
  let rhs : m.Hopf ⊗[k] m.Hopf →ₗ[k] m.Hopf ⊗[k] m.Hopf →ₗ[k] HT k (K ⊗ K) :=
    ((TensorProduct.mk k _ _).compl₁₂ (crossT k K K) (crossT k K K)).compr₂ m.mulMid
  have : lhs = rhs := by
    refine TensorProduct.ext' fun a b => TensorProduct.ext' fun c d => ?_
    induction b using HT_induction with
    | h0 => rw [tmul_zero, map_zero, map_zero]
    | ha x y hx hy =>
      rw [tmul_add, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply]
      exact congrArg₂ _ hx hy
    | hι q b =>
      induction c using HT_induction with
      | h0 => rw [zero_tmul, map_zero, map_zero]
      | ha x y hx hy =>
        rw [add_tmul, map_add, map_add]
        exact congrArg₂ _ hx hy
      | hι r c => exact key q r a d b c
  exact LinearMap.congr_fun (LinearMap.congr_fun this s) t

theorem comul_mul (x y : m.Hopf) :
    GradedTensorProduct.of k m.grading m.grading (Coalgebra.comul (R := k) (x * y)) =
      GradedTensorProduct.of k m.grading m.grading (Coalgebra.comul x) *
        GradedTensorProduct.of k m.grading m.grading (Coalgebra.comul y) := by
  refine (LinearEquiv.symm_apply_eq _).1 ?_ |>.symm
  exact (crossT_bijective k K K).1 ((m.crossT_of_mul_of _ _).trans (m.crossT_comul_mul x y).symm)

theorem comul_one : Coalgebra.comul (R := k) (1 : m.Hopf) = 1 ⊗ₜ 1 := by
  refine (crossT_bijective k K K).1 ((crossT_comulT _).trans ?_)
  refine Eq.trans ?_ (crossT_ι (add_zero 0) (point k m.e) (point k m.e)).symm
  rw [cross_point_point]
  exact (HTmap_ι _ _ _).trans (congrArg _ (Hmap_point _ _))

theorem counit_mul (x y : m.Hopf) : Coalgebra.counit (R := k) (x * y) =
    Coalgebra.counit x * Coalgebra.counit y := by
  refine (augT_HTmap m.μ _).trans ((augT_HTmap (snd K K) _).symm.trans ?_)
  rw [snd_crossT]
  exact (augT k K).map_smul (augT k K x) y

/-- **The homology of a simplicial set with a product**, as a graded bialgebra that is cocommutative
with the sign rule. -/
theorem isColorBialgebra : IsColorBialgebra (GradedBialgebra.sign k) m.grading
    (GradedTensorProduct.of k m.grading m.grading).toLinearMap where
  factor := ⟨fun i j l => by rw [sign_eq, sign_eq, sign_eq, mul_add, pow_add],
    fun i j => by rw [sign_eq, sign_eq, mul_comm j i, ← mul_pow]; simp⟩
  injective := (GradedTensorProduct.of k m.grading m.grading).injective
  tmul_one := rfl
  tmul_mul i j b hb c hc a d := by rw [sign_eq]; exact m.of_mul_of a d hb hc
  comul_one := m.comul_one
  comul_mul := m.comul_mul
  counit_one := (augT_ι_zero _).trans (aug_point _)
  counit_mul := m.counit_mul
  counit_eq_zero := by rintro i hi _ ⟨x, rfl⟩; exact augT_ι hi x
  comul_mem i x hx := comul_mem_gr i x hx
  cocomm β hβ x := by
    have : β = braidT k K K := HT_hom_ext₂ fun p q x y => by
      refine (hβ p q _ ⟨x, rfl⟩ _ ⟨y, rfl⟩).trans ?_
      rw [sign_eq]
      exact (braidT_ι p q x y).symm
    rw [this]
    exact braidT_comul x

end Bialgebra

end HomologyProduct

end SSet
