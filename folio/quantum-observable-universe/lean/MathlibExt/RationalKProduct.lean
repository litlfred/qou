import MathlibExt.TensorGL

/-!
# The product on rational K-theory

Let `R` be a commutative ring and `k` a commutative `ℚ`-algebra. The tensor product of matrices
`GL_a(R) × GL_b(R) → GL_{ab}(R)` gives a product of classes of positive degree.

* `KProduct.levelProd`: the product on `H_p(GL_a(R)) × H_q(GL_b(R))`, with values in `H_{p+q}(GL(R))` modulo
  the additivity relations. It is compatible with the inclusions `GL_a(R) → GL_{a+1}(R)`, because
  `(x ⊕ 1) ⊗ y = (x ⊗ y) ⊕ (1 ⊗ y)`.
* `KProduct.stableProd`: the product on `H_p(GL(R)) × H_q(GL(R))` for `p, q ≥ 1`.
* `KProduct.stableProd_additivity`: it is zero on the additivity relations of the first variable, because
  `(x ⊕ x') ⊗ y = (x ⊗ y) ⊕ (x' ⊗ y)`.
* `KProduct.kProd`: **the product `K_p(R)_k × K_q(R)_k → K_{p+q}(R)_k`** on the primitive classes. The value is
  the unique primitive class that differs from the class of the tensor product by an additivity relation.

This is Loday's product. Loday takes the difference of `x ⊗ y` and the two maps `x ⊗ 1`, `1 ⊗ y` in the H-space
`BGL(R)⁺`. On homology modulo the additivity relations a sum in the H-space is a sum of classes, and the
two maps that depend on one variable are zero on a product of two classes of positive degree.

Reference: J.-L. Loday (1976), *K-théorie algébrique et représentations de groupes*, Ann. Sci. ÉNS 9, 309-377.
-/

open TensorProduct groupHomology KTheory StableBloch TensorGL

universe u

namespace KProduct

local notation "GL" => LinearMap.GeneralLinearGroup

noncomputable section

variable (R : Type u) [CommRing R] (k : Type u) [CommRing k] {p q n : ℕ} (h : p + q = n)

variable {R} in
/-- **A linear map on `H_n(GL(R); k)`** from a compatible family of linear maps on the groups `GL_N(R)`. -/
theorem exists_level (n : ℕ) {M : Type*} [AddCommGroup M] [Module k M]
    (F : ∀ N, groupHomology (Rep.trivial k (levelGL R N) k) n →ₗ[k] M)
    (hF : ∀ N x, F (N + 1) (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ N))) n x) = F N x) :
    ∃ Φ : groupHomology (Rep.trivial k (stableGL R) k) n →ₗ[k] M, ∀ N x, Φ (homologyMap k (inStable R N) n x) = F N x := by
  have mono {m n' : ℕ} (hm : m ≤ n') (x) : F n' (homologyMap k (Subgroup.inclusion (levelGL_mono R hm)) n x) = F m x := by
    induction n', hm using Nat.le_induction with
    | base => exact congrArg _ (homologyMap_id' k n x)
    | succ n' hm ih =>
      rw [← ih, ← hF n', ← homologyMap_comp]
      rfl
  refine exists_colimit (fun m => homologyMap k (inStable R m) n) F (fun y => ?_)
    (fun m x hx => ?_) fun m n' h x => ⟨_, ?_, mono h x⟩
  · obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq k (levelInStable_directed R) (iSup_levelInStable R) n y
    refine ⟨N, homologyMap k ((stableGL R).subtype.subgroupComap (levelGL R N)) n z, ?_⟩
    exact (homologyMap_comp k ((stableGL R).subtype.subgroupComap (levelGL R N)) (inStable R N) n z).symm
  · let e : levelGL R m →* levelInStable R m := (inStable R m).codRestrict _ fun g => g.2
    obtain ⟨j, h, hj⟩ := exists_homologyMap_inclusion_eq_zero k (levelInStable_directed R) (iSup_levelInStable R) n
      (homologyMap k e n x) (by rw [← homologyMap_comp]; exact hx)
    let b : levelInStable R j →* levelGL R (m + j) :=
      (Subgroup.inclusion (levelGL_mono R (Nat.le_add_left j m))).comp
        ((stableGL R).subtype.subgroupComap (levelGL R j))
    have hb := congrArg (homologyMap k b n) hj
    rw [map_zero, ← homologyMap_comp, ← homologyMap_comp] at hb
    rw [← mono (Nat.le_add_right m j) x]
    exact (congrArg (F (m + j)) hb).trans (map_zero _)
  · rw [← homologyMap_comp]
    rfl

variable {R} in
/-- Every class of `H_n(GL(R); k)` comes from some `GL_N(R)`. -/
theorem exists_inStable (y : groupHomology (Rep.trivial k (stableGL R) k) n) :
    ∃ N x, homologyMap k (inStable R N) n x = y := by
  obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq k (levelInStable_directed R) (iSup_levelInStable R) n y
  refine ⟨N, homologyMap k ((stableGL R).subtype.subgroupComap (levelGL R N)) n z, ?_⟩
  exact (homologyMap_comp k ((stableGL R).subtype.subgroupComap (levelGL R N)) (inStable R N) n z).symm

variable {R} in
/-- Every class of `H_n(GL(R) × GL(R); k)` comes from some `GL_N(R) × GL_N(R)`. -/
theorem exists_inStable_prod (y : groupHomology (Rep.trivial k (stableGL R × stableGL R) k) n) :
    ∃ N x, homologyMap k ((inStable R N).prodMap (inStable R N)) n x = y := by
  obtain ⟨N, z, rfl⟩ := exists_homologyMap_subtype_eq k
    (S := fun N => (levelInStable R N).prod (levelInStable R N)) (fun i j =>
      let ⟨l, hi, hj⟩ := levelInStable_directed R i j
      ⟨l, Subgroup.prod_mono hi hi, Subgroup.prod_mono hj hj⟩)
    (iSup_prod_self (levelInStable_directed R) (iSup_levelInStable R)) n y
  let j : levelInStable R N →* levelGL R N := (stableGL R).subtype.subgroupComap (levelGL R N)
  refine ⟨N, homologyMap k ((j.prodMap j).comp
    ((levelInStable R N).prodEquiv (levelInStable R N)).toMonoidHom) n z, ?_⟩
  rw [← homologyMap_comp]
  rfl

section Level

variable (a b : ℕ)

/-- The basis of `R^a ⊗ R^b` of the products of basis vectors. -/
def tensorBasis : ((Fin a → R) ⊗[R] (Fin b → R)) ≃ₗ[R] (Fin (a * b) → R) :=
  (((Pi.basisFun R (Fin a)).tensorProduct (Pi.basisFun R (Fin b))).reindex finProdFinEquiv).equivFun

/-- The identification of `GL_a(R)` with the automorphisms of `R^a`, on homology. -/
abbrev levelMap (a p : ℕ) := homologyMap k (levelGLEquiv R a).toMonoidHom p

/-- **The product of classes of `GL_a(R)` and `GL_b(R)`.** -/
def levelProd : groupHomology (Rep.trivial k (levelGL R a) k) p →ₗ[k]
    groupHomology (Rep.trivial k (levelGL R b) k) q →ₗ[k] Indec R k n :=
  (tensorClass k h (tensorBasis R a b)).compl₁₂ (levelMap R k a p) (levelMap R k b q)

theorem levelProd_apply (x) (y) : levelProd R k h a b x y =
    tensorClass k h (tensorBasis R a b) (levelMap R k a p x) (levelMap R k b q y) := rfl

/-- The inclusion `GL_a(R) → GL_{a+1}(R)` as a block sum. -/
theorem levelMap_inclusion (x) :
    levelMap R k (a + 1) p (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ a))) p x) =
      homologyMap k (LinearMap.GeneralLinearGroup.congrLinearEquiv (lastSplit R a)).toMonoidHom p
        (homologyMap k (prodGL R (Fin 1 → R) (Fin a → R)) p
          (homologyMap k (MonoidHom.inr _ _) p (levelMap R k a p x))) := by
  have e : (LineHomology.levi (lastSplit R a)).comp (MonoidHom.inr _ _) =
      (LinearMap.GeneralLinearGroup.congrLinearEquiv (lastSplit R a)).toMonoidHom.comp
        ((prodGL R (Fin 1 → R) (Fin a → R)).comp (MonoidHom.inr _ _)) := MonoidHom.ext fun g =>
    Units.ext (LinearMap.ext fun u => by
      obtain ⟨u, rfl⟩ := (lastSplit R a).surjective u
      refine (LineHomology.levi_smul (lastSplit R a) (1, g) u).trans ?_
      refine Eq.trans ?_ (LineHomology.congr_smul (lastSplit R a) _ u).symm
      exact congrArg (lastSplit R a) (Prod.ext (funext fun i => one_mul _) rfl))
  rw [levelMap, ← homologyMap_comp, levelGLEquiv_inclusion, homologyMap_comp, e, homologyMap_comp, homologyMap_comp]

theorem congr_refl (x : groupHomology (Rep.trivial k (GL R (Fin a → R)) k) p) :
    homologyMap k (LinearMap.GeneralLinearGroup.congrLinearEquiv (LinearEquiv.refl R (Fin a → R))).toMonoidHom p x = x :=
  homologyMap_id' k p x

theorem fst_inr {G H : Type u} [Group G] [Group H] (hp : p ≠ 0) (x : groupHomology (Rep.trivial k H k) p) :
    homologyMap k (MonoidHom.fst G H) p (homologyMap k (MonoidHom.inr G H) p x) = 0 := by
  rw [← homologyMap_comp, MonoidHom.fst_comp_inr]
  exact CentralKill.homologyMap_one k hp x

theorem snd_inr {G H : Type u} [Group G] [Group H] (x : groupHomology (Rep.trivial k H k) p) :
    homologyMap k (MonoidHom.snd G H) p (homologyMap k (MonoidHom.inr G H) p x) = x := by
  rw [← homologyMap_comp, MonoidHom.snd_comp_inr, homologyMap_id']

/-- The product is stable in the first variable. -/
theorem levelProd_succ_left (hp : p ≠ 0) (x) (y) : levelProd R k h (a + 1) b
    (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ a))) p x) y = levelProd R k h a b x y := by
  rw [levelProd_apply, levelProd_apply, levelMap_inclusion, ← congr_refl R k b (levelMap R k b q y), tensorClass_congr,
    tensorClass_prod_left k h (show (a + 1) * b = 1 * b + a * b by ring) _ (tensorBasis R 1 b) (tensorBasis R a b),
    fst_inr k hp, snd_inr, map_zero, LinearMap.zero_apply, zero_add, congr_refl]

/-- The product is stable in the second variable. -/
theorem levelProd_succ_right (hq : q ≠ 0) (x) (y) : levelProd R k h a (b + 1) x
    (homologyMap k (Subgroup.inclusion (levelGL_mono R (Nat.le_succ b))) q y) = levelProd R k h a b x y := by
  rw [levelProd_apply, levelProd_apply, levelMap_inclusion, ← congr_refl R k a (levelMap R k a p x), tensorClass_congr,
    tensorClass_prod_right k h (show a * (b + 1) = a * 1 + a * b by ring) _ (tensorBasis R a 1) (tensorBasis R a b),
    fst_inr k hq, snd_inr, map_zero, zero_add, congr_refl]

/-- The product is additive for block sums in the first variable. -/
theorem levelProd_levelSum (z) (y) : levelProd R k h (a + a) b (homologyMap k (levelSum R a a) p z) y =
    levelProd R k h a b (homologyMap k (MonoidHom.fst _ _) p z) y +
      levelProd R k h a b (homologyMap k (MonoidHom.snd _ _) p z) y := by
  let j := (levelGLEquiv R a).toMonoidHom.prodMap (levelGLEquiv R a).toMonoidHom
  have e : (levelGLEquiv R (a + a)).toMonoidHom.comp (levelSum R a a) =
      (LinearMap.GeneralLinearGroup.congrLinearEquiv (LineGenerators.split R rfl)).toMonoidHom.comp
        ((prodGL R (Fin a → R) (Fin a → R)).comp j) :=
    MonoidHom.ext fun x => (levelGLEquiv R (a + a)).apply_symm_apply _
  have e' : levelMap R k (a + a) p (homologyMap k (levelSum R a a) p z) =
      homologyMap k (LinearMap.GeneralLinearGroup.congrLinearEquiv (LineGenerators.split R rfl)).toMonoidHom p
        (homologyMap k (prodGL R (Fin a → R) (Fin a → R)) p (homologyMap k j p z)) := by
    rw [levelMap, ← homologyMap_comp, e, homologyMap_comp, homologyMap_comp]
  rw [levelProd_apply, levelProd_apply, levelProd_apply, e', ← congr_refl R k b (levelMap R k b q y), tensorClass_congr,
    tensorClass_prod_left k h (add_mul a a b) _ (tensorBasis R a b) (tensorBasis R a b), congr_refl, ← homologyMap_comp,
    ← homologyMap_comp, ← homologyMap_comp, ← homologyMap_comp]
  rfl

end Level

theorem exists_stableProd (hp : p ≠ 0) (hq : q ≠ 0) : ∃ Φ : groupHomology (Rep.trivial k (stableGL R) k) q →ₗ[k]
    groupHomology (Rep.trivial k (stableGL R) k) p →ₗ[k] Indec R k n, ∀ a b x y,
      Φ (homologyMap k (inStable R b) q y) (homologyMap k (inStable R a) p x) = levelProd R k h a b x y := by
  choose Φ hΦ using fun b => exists_level k p (fun a => levelProd R k h a b) fun a x =>
    LinearMap.ext fun y => levelProd_succ_left R k h a b hp x y
  obtain ⟨Ψ, hΨ⟩ := exists_level k q (fun b => (Φ b).flip) fun b y => LinearMap.ext fun x => by
    obtain ⟨a, x, rfl⟩ := exists_inStable k x
    rw [LinearMap.flip_apply, LinearMap.flip_apply, hΦ, hΦ, levelProd_succ_right R k h a b hq]
  exact ⟨Ψ, fun a b x y => by rw [hΨ, LinearMap.flip_apply, hΦ]⟩

/-- **The product of classes of positive degree of `GL(R)`**, modulo the additivity relations. -/
def stableProd (hp : p ≠ 0) (hq : q ≠ 0) : groupHomology (Rep.trivial k (stableGL R) k) p →ₗ[k]
    groupHomology (Rep.trivial k (stableGL R) k) q →ₗ[k] Indec R k n := (exists_stableProd R k h hp hq).choose.flip

theorem stableProd_level (hp : p ≠ 0) (hq : q ≠ 0) (a b : ℕ) (x) (y) :
    stableProd R k h hp hq (homologyMap k (inStable R a) p x) (homologyMap k (inStable R b) q y) =
      levelProd R k h a b x y := (exists_stableProd R k h hp hq).choose_spec a b x y

/-- **The product is zero on the additivity relations** of the first variable. -/
theorem stableProd_additivity (hp : p ≠ 0) (hq : q ≠ 0) {x} (hx : x ∈ (stableBlocks R).additivity k p) (y) :
    stableProd R k h hp hq x y = 0 := by
  obtain ⟨z, rfl⟩ := hx
  obtain ⟨N, z, rfl⟩ := exists_inStable_prod k z
  obtain ⟨b, y, rfl⟩ := exists_inStable k y
  have e₁ : homologyMap k (MonoidHom.fst _ _) p (homologyMap k ((inStable R N).prodMap (inStable R N)) p z) =
      homologyMap k (inStable R N) p (homologyMap k (MonoidHom.fst _ _) p z) := by
    rw [← homologyMap_comp, ← homologyMap_comp]; rfl
  have e₂ : homologyMap k (MonoidHom.snd _ _) p (homologyMap k ((inStable R N).prodMap (inStable R N)) p z) =
      homologyMap k (inStable R N) p (homologyMap k (MonoidHom.snd _ _) p z) := by
    rw [← homologyMap_comp, ← homologyMap_comp]; rfl
  rw [BlockGroup.additivityDefect, LinearMap.sub_apply, LinearMap.sub_apply, mul_inStable, e₁, e₂, map_sub, map_sub,
    LinearMap.sub_apply, LinearMap.sub_apply, stableProd_level, stableProd_level, stableProd_level, levelProd_levelSum,
    add_sub_cancel_left, sub_self]

variable [Algebra ℚ k]

/-- **The product on rational K-theory** `K_p(R)_k × K_q(R)_k → K_{p+q}(R)_k`, for `p, q ≥ 1`. -/
def kProd (hp : p ≠ 0) (hq : q ≠ 0) : primitiveHomology k (stableGL R) p →ₗ[k] primitiveHomology k (stableGL R) q →ₗ[k]
    primitiveHomology k (stableGL R) n :=
  ((stableProd R k h hp hq).compl₁₂ (Submodule.subtype _) (Submodule.subtype _)).compr₂
    ((stableBlocks R).primitiveEquiv k (by omega : n ≠ 0)).symm.toLinearMap

/-- The product is the class of the tensor product, modulo the additivity relations. -/
theorem mkQ_kProd (hp : p ≠ 0) (hq : q ≠ 0) (x) (y) :
    ((stableBlocks R).additivity k n).mkQ (kProd R k h hp hq x y) = stableProd R k h hp hq x y :=
  ((stableBlocks R).primitiveEquiv k (by omega : n ≠ 0)).apply_symm_apply _

end

end KProduct
