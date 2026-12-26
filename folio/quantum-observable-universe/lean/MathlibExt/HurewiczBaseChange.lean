import MathlibExt.HurewiczPrimitive
import MathlibExt.SplitChains

/-!
# Change of coefficients in the Hurewicz theorem

An additive map `φ : k → l` of coefficients induces `H_n(K; k) → H_n(K; l)` (`SSet.Hcoef`), natural in
`K` and compatible with the Hurewicz map. If `k` is a commutative algebra, free as a module over
`k₀`, then the coordinates `k → k₀` recover a class from its images over `k₀` (`SSet.exists_sum_Hcoef`).

* `SSet.hurewiczTensor_injective_of_basis`, `SSet.range_hurewiczTensor_of_basis`: if the Hurewicz map
  over `k₀` is injective with image the primitive classes, then so is the Hurewicz map over `k`.
* `SSet.hurewiczTensor_of_rat`: the same for every commutative `ℚ`-algebra, from `ℚ`.
-/

open CategoryTheory Opposite Simplicial TensorProduct

universe u

namespace SSet

open ChainTensor

section Coefficients

variable {k l : Type u} [CommRing k] [CommRing l] (φ : k →+ l) {K L : SSet.{u}} {n : ℕ}

theorem chainCoef_mem_Z (z : Z ((chains k).obj K) n) :
    chainCoef φ K n (z : ((chains k).obj K).X n) ∈ Z ((chains l).obj K) n := by
  cases n with
  | zero => exact mem_Z_zero _
  | succ n =>
    rw [mem_Z_succ]
    refine (chainCoef_d φ _).symm.trans ?_
    exact (congrArg _ ((mem_Z_succ _).1 z.2)).trans (map_zero _)

/-- An additive map of the coefficients, on cycles. -/
noncomputable def cycleCoef : Z ((chains k).obj K) n →+ Z ((chains l).obj K) n where
  toFun z := ⟨_, chainCoef_mem_Z φ z⟩
  map_zero' := Subtype.ext (map_zero _)
  map_add' _ _ := Subtype.ext (map_add _ _ _)

theorem cls_cycleCoef_eq {z w : Z ((chains k).obj K) n} (h : cls _ n z = cls _ n w) :
    cls _ n (cycleCoef φ z) = cls _ n (cycleCoef φ w) := by
  rw [← sub_eq_zero, ← map_sub] at h ⊢
  obtain ⟨v, hv⟩ := exists_of_cls_eq_zero _ h
  rw [← map_sub]
  refine (congrArg _ (Subtype.ext ?_)).trans (cls_d (chainCoef φ K (n + 1) v))
  exact (congrArg (chainCoef φ K n) hv).trans (chainCoef_d φ v)

variable (K n) in
/-- **An additive map of the coefficients, on homology.** -/
noncomputable def Hcoef : H k K n →+ H l K n :=
  AddMonoidHom.mk' (fun x => cls _ n (cycleCoef φ (cls_surjective _ n x).choose)) fun x y => by
    rw [← map_add, ← map_add]
    refine cls_cycleCoef_eq φ ?_
    rw [map_add, (cls_surjective _ n x).choose_spec, (cls_surjective _ n y).choose_spec,
      (cls_surjective _ n (x + y)).choose_spec]

theorem Hcoef_cls (z : Z ((chains k).obj K) n) :
    Hcoef φ K n (cls _ n z) = cls _ n (cycleCoef φ z) :=
  cls_cycleCoef_eq φ (cls_surjective _ n (cls _ n z)).choose_spec

theorem Hcoef_Hmap (f : K ⟶ L) (x : H k K n) :
    Hcoef φ L n (Hmap k f n x) = Hmap l f n (Hcoef φ K n x) := by
  obtain ⟨z, rfl⟩ := cls_surjective _ n x
  rw [Hcoef_cls]
  refine (congrArg _ (homologyMap_cls _ z)).trans ((Hcoef_cls φ _).trans ?_)
  refine Eq.trans (congrArg _ (Subtype.ext ?_)) (homologyMap_cls _ _).symm
  exact chainCoef_map φ f _

theorem Hcoef_mem_primH {x : K _⦋0⦌} {z : H k K n} (hz : z ∈ primH k x n) :
    Hcoef φ K n z ∈ primH l x n := by
  rw [mem_primH] at hz ⊢
  rw [← Hcoef_Hmap, hz, map_add, Hcoef_Hmap, Hcoef_Hmap]

theorem homologyClass_eq_cls (A : ChainComplex (ModuleCat.{u} k) ℕ) (m : ℕ)
    (z : LinearMap.ker (A.d (m + 1) m).hom) :
    ChainComplex.homologyClass A m z = cls A (m + 1) ⟨z.1, (mem_Z_succ _).2 z.2⟩ := by
  rw [cls_eq_homologyπ]
  refine congrArg (A.homologyπ (m + 1)) (ChainComplex.iCycles_injective A m ?_)
  refine (ChainComplex.iCycles_cyclesOfKer A m z).trans ?_
  exact (ShortComplex.moduleCatCyclesIso_inv_iCycles_apply (A.sc (m + 1))
    ⟨z.1, (mem_Z_succ _).2 z.2⟩).symm

theorem Hcoef_smul_sphereHomology {x : K _⦋0⦌} (c : k) (a : Sphere x (n + 1)) :
    Hcoef φ K (n + 2) (c • sphereHomology k x n a) = φ c • sphereHomology l x n a := by
  rw [sphereHomology, sphereHomology, homologyClass_eq_cls, homologyClass_eq_cls]
  refine (congrArg _ (map_smul _ c _).symm).trans ((Hcoef_cls φ _).trans
    (Eq.trans (congrArg _ (Subtype.ext ?_)) (map_smul _ (φ c) _)))
  change chainCoef φ K (n + 2) (c • (single a.1 - single _)) = φ c • (single a.1 - single _)
  rw [smul_sub, map_sub, chainCoef_smul_single, chainCoef_smul_single, smul_sub]

/-- **The Hurewicz map is natural in the coefficients.** -/
theorem Hcoef_hurewiczTensor [HornFilling K] {x : K _⦋0⦌} (t : k ⊗[ℤ] Additive (KanPi x (n + 1))) :
    Hcoef φ K (n + 2) (hurewiczTensor k x n t) =
      hurewiczTensor l x n (φ.toIntLinearMap.rTensor _ t) := by
  induction t using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul r a =>
    obtain ⟨a, rfl⟩ := Additive.ofMul.surjective a
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    exact Hcoef_smul_sphereHomology φ r a

end Coefficients

section Free

variable (k₀ : Type u) {k : Type u} [CommRing k₀] [CommRing k] [Algebra k₀ k] {ι : Type*}
  (b : Module.Basis ι k₀ k) {K : SSet.{u}} {n : ℕ}

/-- The coordinate `i` of the coefficients. -/
noncomputable def coordHom (i : ι) : k →+ k₀ := (b.coord i).toAddMonoidHom

/-- The inclusion of the coefficients. -/
noncomputable def inclHom (k : Type u) [CommRing k] [Algebra k₀ k] : k₀ →+ k :=
  (algebraMap k₀ k).toAddMonoidHom

theorem sum_coordHom (c : k) {s : Finset ι} (hs : (b.repr c).support ⊆ s) :
    ∑ i ∈ s, b i * inclHom k₀ k (coordHom k₀ b i c) = c := by
  refine Eq.trans ?_ (b.linearCombination_repr c)
  rw [Finsupp.linearCombination_apply, Finsupp.sum_of_support_subset _ hs _ (by simp)]
  exact Finset.sum_congr rfl fun i _ => by rw [Algebra.smul_def, mul_comm]; rfl

/-- Additive statements that hold for all large finite sets of indices. -/
theorem exists_sum_add {M : Type*} [AddCommMonoid M] (F : ι → M →+ M) {x y : M}
    (hx : ∃ s : Finset ι, ∀ t, s ⊆ t → ∑ i ∈ t, F i x = x)
    (hy : ∃ s : Finset ι, ∀ t, s ⊆ t → ∑ i ∈ t, F i y = y) :
    ∃ s : Finset ι, ∀ t, s ⊆ t → ∑ i ∈ t, F i (x + y) = x + y := by
  obtain ⟨s, hs⟩ := hx
  obtain ⟨s', hs'⟩ := hy
  obtain ⟨r, h, h'⟩ := exists_ge_ge s s'
  refine ⟨r, fun t ht => ?_⟩
  rw [Finset.sum_congr rfl fun i _ => (F i).map_add x y, Finset.sum_add_distrib,
    hs t (h.trans ht), hs' t (h'.trans ht)]

/-- A chain is recovered from its coordinates. -/
theorem exists_sum_chainCoef (z : ((chains k).obj K).X n) : ∃ s : Finset ι, ∀ t, s ⊆ t →
    ∑ i ∈ t, b i • chainCoef (inclHom k₀ k) K n (chainCoef (coordHom k₀ b i) K n z) = z := by
  let F (i : ι) : ((chains k).obj K).X n →+ ((chains k).obj K).X n :=
    (DistribMulAction.toAddMonoidHom _ (b i)).comp
      ((chainCoef (inclHom k₀ k) K n).comp (chainCoef (coordHom k₀ b i) K n))
  refine Finsupp.induction_linear (motive := fun z : K _⦋n⦌ →₀ k =>
    ∃ s : Finset ι, ∀ t, s ⊆ t → ∑ i ∈ t, F i z = z) z
    ⟨∅, fun t _ => Finset.sum_eq_zero fun i _ => (F i).map_zero⟩
    (fun x y hx hy => exists_sum_add F hx hy) fun x c => ⟨(b.repr c).support, fun t ht => ?_⟩
  rw [← Finsupp.smul_single_one x c]
  change ∑ i ∈ t, F i (c • single x) = c • (single x : ((chains k).obj K).X n)
  have h (i : ι) : F i (c • single x) =
      (b i * inclHom k₀ k (coordHom k₀ b i c)) • single x := by
    change b i • chainCoef _ K n (chainCoef _ K n (c • single x)) = _
    rw [chainCoef_smul_single, chainCoef_smul_single, smul_smul]
  rw [Finset.sum_congr rfl fun i _ => h i, ← Finset.sum_smul, sum_coordHom k₀ b c ht]

/-- **A homology class is recovered from its coordinates.** -/
theorem exists_sum_Hcoef (z : H k K n) : ∃ s : Finset ι,
    ∑ i ∈ s, b i • Hcoef (inclHom k₀ k) K n (Hcoef (coordHom k₀ b i) K n z) = z := by
  obtain ⟨z, rfl⟩ := cls_surjective _ n z
  obtain ⟨s, hs⟩ := exists_sum_chainCoef k₀ b (z : ((chains k).obj K).X n)
  refine ⟨s, ?_⟩
  have h (i : ι) : b i • Hcoef (inclHom k₀ k) K n (Hcoef (coordHom k₀ b i) K n (cls _ n z)) =
      cls _ n (b i • cycleCoef (inclHom k₀ k) (cycleCoef (coordHom k₀ b i) z)) := by
    rw [Hcoef_cls, Hcoef_cls, map_smul]
  rw [Finset.sum_congr rfl fun i _ => h i, ← map_sum]
  refine congrArg _ (Subtype.ext ?_)
  rw [AddSubmonoidClass.coe_finset_sum]
  exact hs s subset_rfl

/-- An element of a tensor product is recovered from its coordinates. -/
theorem exists_sum_rTensor {M : Type*} [AddCommGroup M] (z : k ⊗[ℤ] M) : ∃ s : Finset ι, ∀ t, s ⊆ t →
    ∑ i ∈ t, b i • (inclHom k₀ k).toIntLinearMap.rTensor M
      ((coordHom k₀ b i).toIntLinearMap.rTensor M z) = z := by
  let F (i : ι) : k ⊗[ℤ] M →+ k ⊗[ℤ] M := (DistribMulAction.toAddMonoidHom _ (b i)).comp
    (((inclHom k₀ k).toIntLinearMap.rTensor M).toAddMonoidHom.comp
      ((coordHom k₀ b i).toIntLinearMap.rTensor M).toAddMonoidHom)
  change ∃ s : Finset ι, ∀ t, s ⊆ t → ∑ i ∈ t, F i z = z
  induction z using TensorProduct.induction_on with
  | zero => exact ⟨∅, fun t _ => Finset.sum_eq_zero fun i _ => (F i).map_zero⟩
  | add x y hx hy => exact exists_sum_add F hx hy
  | tmul c a =>
    refine ⟨(b.repr c).support, fun t ht => ?_⟩
    have h (i : ι) : F i (c ⊗ₜ a) = (b i * inclHom k₀ k (coordHom k₀ b i c)) ⊗ₜ a := rfl
    rw [Finset.sum_congr rfl fun i _ => h i, ← TensorProduct.sum_tmul, sum_coordHom k₀ b c ht]

include b in
/-- **Injectivity of the Hurewicz map passes to a free algebra.** -/
theorem hurewiczTensor_injective_of_basis [HornFilling K] {x : K _⦋0⦌}
    (h : Function.Injective (hurewiczTensor k₀ x n)) : Function.Injective (hurewiczTensor k x n) := by
  refine (injective_iff_map_eq_zero _).2 fun t ht => ?_
  obtain ⟨s, hs⟩ := exists_sum_rTensor k₀ b t
  rw [← hs s subset_rfl]
  refine Finset.sum_eq_zero fun i _ => ?_
  have : (coordHom k₀ b i).toIntLinearMap.rTensor (Additive (KanPi x (n + 1))) t = 0 :=
    h (by rw [← Hcoef_hurewiczTensor, ht, map_zero, map_zero])
  rw [this, map_zero, smul_zero]

include b in
/-- **The description of the image of the Hurewicz map passes to a free algebra.** -/
theorem range_hurewiczTensor_of_basis [HornFilling K] {x : K _⦋0⦌}
    (h : LinearMap.range (hurewiczTensor k₀ x n) = primH k₀ x (n + 2)) :
    LinearMap.range (hurewiczTensor k x n) = primH k x (n + 2) := by
  refine le_antisymm ?_ fun z hz => ?_
  · rintro _ ⟨t, rfl⟩
    exact hurewiczTensor_mem_primH t
  · obtain ⟨s, hs⟩ := exists_sum_Hcoef k₀ b z
    rw [← hs]
    refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
    obtain ⟨t, ht⟩ := h.ge (Hcoef_mem_primH (coordHom k₀ b i) hz)
    exact ⟨_, (Hcoef_hurewiczTensor (inclHom k₀ k) t).symm.trans (congrArg _ ht)⟩

end Free

/-- A basis over `R` is a basis over an isomorphic ring. -/
noncomputable def basisOfRingEquiv {R R' k ι : Type*} [CommRing R] [CommRing R'] [CommRing k]
    [Algebra R k] [Algebra R' k] (e : R ≃+* R') (h : ∀ c, algebraMap R' k (e c) = algebraMap R k c)
    (b : Module.Basis ι R k) : Module.Basis ι R' k :=
  b.mapCoeffs e fun c x => by rw [Algebra.smul_def, Algebra.smul_def, h]

/-- **The rational Hurewicz theorem does not depend on the `ℚ`-algebra**: if it holds over `ℚ`, in the
universe of `k`, then it holds over every commutative `ℚ`-algebra `k`. -/
theorem hurewiczTensor_of_rat (k : Type u) [CommRing k] [Algebra ℚ k] {K : SSet.{u}} {n : ℕ}
    [HornFilling K] {x : K _⦋0⦌}
    (h : Function.Injective (hurewiczTensor (ULift.{u} ℚ) x n) ∧
      LinearMap.range (hurewiczTensor (ULift.{u} ℚ) x n) = primH (ULift.{u} ℚ) x (n + 2)) :
    Function.Injective (hurewiczTensor k x n) ∧
      LinearMap.range (hurewiczTensor k x n) = primH k x (n + 2) := by
  letI : Algebra (ULift.{u} ℚ) k := ((algebraMap ℚ k).comp ULift.ringEquiv.toRingHom).toAlgebra
  let b := basisOfRingEquiv (k := k) (ULift.ringEquiv.{0, u} (R := ℚ)).symm (fun _ => rfl)
    (Module.Basis.ofVectorSpace ℚ k)
  exact ⟨hurewiczTensor_injective_of_basis _ b h.1, range_hurewiczTensor_of_basis _ b h.2⟩

end SSet
