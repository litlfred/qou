import MathlibExt.CoalgebraExp
import MathlibExt.HomologyCoalgebra
import MathlibExt.KanComplex.FibrationLow
import MathlibExt.KanComplex.Hurewicz

/-!
# Primitive homology classes of a simplicial set

* `SSet.primH k x n`: the classes `z ∈ H_n(X; k)` with `Δ_* z = z × x + x × z`, for a vertex `x`.
* `SSet.isPrimitive_ι_iff`: these are the primitive elements of the coalgebra `H_*(X; k)`.
* `SSet.hurewiczTensor_mem_primH`: the image of the Hurewicz map consists of primitive classes.
* `SSet.H_one_eq_zero`: `H_1(X; k) = 0` for a simply connected Kan complex.
-/

open CategoryTheory Opposite Simplicial MonoidalCategory TensorProduct ChainComplex

universe u

namespace SSet

open EZ Sphere Hurewicz

variable (k : Type u) [CommRing k] {X Y : SSet.{u}} (x : X _⦋0⦌)

/-- The primitive classes of `H_n(X; k)`, with respect to a vertex. -/
noncomputable def primH (n : ℕ) : Submodule k (H k X n) :=
  LinearMap.eqLocus (Hmap k (diag X) n) (Hmap k (atRight X x) n + Hmap k (atLeft X x) n)

variable {k x}

theorem mem_primH {n : ℕ} {z : H k X n} : z ∈ primH k x n ↔
    Hmap k (diag X) n z = Hmap k (atRight X x) n z + Hmap k (atLeft X x) n z := Iff.rfl

theorem crossT_point_right {Z : SSet.{u}} (z : HT k Z) (y : Y _⦋0⦌) :
    crossT k Z Y (z ⊗ₜ ι k Y 0 (point k y)) = HTmap k (atRight Z y) z := by
  refine LinearMap.congr_fun (f := crossT k Z Y ∘ₗ (TensorProduct.mk k _ _).flip _)
    (HT_hom_ext fun n z => ?_) z
  change crossT k Z Y (ι k Z n z ⊗ₜ ι k Y 0 (point k y)) = _
  rw [crossT_ι (add_zero n), cross_point_right, HTmap_ι]

theorem crossT_point_left {Z : SSet.{u}} (y : Y _⦋0⦌) (z : HT k Z) :
    crossT k Y Z (ι k Y 0 (point k y) ⊗ₜ z) = HTmap k (atLeft Z y) z := by
  refine LinearMap.congr_fun (f := crossT k Y Z ∘ₗ TensorProduct.mk k _ _ _)
    (HT_hom_ext fun n z => ?_) z
  change crossT k Y Z (ι k Y 0 (point k y) ⊗ₜ ι k Z n z) = _
  rw [crossT_ι (zero_add n), cross_point_left, HTmap_ι]

theorem π_HTmap (g : X ⟶ Y) (n : ℕ) (z : HT k X) :
    π k Y n (HTmap k g z) = Hmap k g n (π k X n z) :=
  DirectSum.lmap_apply (fun n => Hmap k g n) z n

/-- The class of a vertex is group-like. -/
theorem comul_point [IsSemisimpleRing k] (y : Y _⦋0⦌) :
    Coalgebra.comul (R := k) (ι k Y 0 (point k y)) = ι k Y 0 (point k y) ⊗ₜ ι k Y 0 (point k y) := by
  refine (crossT_bijective k Y Y).1 ((crossT_comulT _).trans ?_)
  rw [crossT_ι (add_zero 0), cross_point_right, HTmap_ι, Hmap_point, Hmap_point]
  congr 2
  exact Prod.ext rfl (pt_zero y).symm

theorem isPrimitive_ι_iff [IsSemisimpleRing k] {n : ℕ} {z : H k X n} :
    Coalgebra.IsPrimitive k (ι k X 0 (point k x)) (ι k X n z) ↔ z ∈ primH k x n := by
  rw [Coalgebra.IsPrimitive, ← (crossT_bijective k X X).1.eq_iff]
  have e : crossT k X X (Coalgebra.comul (ι k X n z)) = ι k (X ⊗ X) n (Hmap k (diag X) n z) :=
    (crossT_comulT _).trans (HTmap_ι _ _ _)
  rw [e, map_add, crossT_ι (add_zero n), crossT_ι (zero_add n), cross_point_right, cross_point_left,
    ← map_add, (ι_injective n).eq_iff]
  rfl

/-- The class of a sphere is natural. -/
theorem Hmap_sphereHomology (g : X ⟶ Y) {y : Y _⦋0⦌} (hy : g.app _ x = y) {n : ℕ}
    (a : Sphere x (n + 1)) (b : Sphere y (n + 1)) (hb : g.app _ a.1 = b.1) :
    Hmap k g (n + 2) (sphereHomology k x n a) = sphereHomology k y n b := by
  subst hy
  refine homologyMap_homologyClass (n + 1) ((chains k).map g) _ _ ?_
  refine (map_sub _ _ _).trans (congrArg₂ _ ((chains_map_single g _).trans (congrArg _ hb))
    ((chains_map_single g _).trans ?_))
  exact congrArg _ (app_pt g x _)

theorem pt_prod (x : X _⦋0⦌) (y : Y _⦋0⦌) (n : ℕ) :
    pt (X := X ⊗ Y) (x, y) n = (pt x n, pt y n) := rfl

/-- A pair of spheres. -/
def Sphere.pair {y : Y _⦋0⦌} {n : ℕ} (a : Sphere x n) (b : Sphere y n) :
    Sphere (X := X ⊗ Y) (x, y) n :=
  ⟨(a.1, b.1), fun i => Prod.ext (a.2 i) (b.2 i)⟩

/-- The class of a sphere is primitive. -/
theorem sphereHomology_mem_primH {n : ℕ} (a : Sphere x (n + 1)) :
    sphereHomology k x n a ∈ primH k x (n + 2) := by
  have h₁ : (atRight X x).app _ x = ((x, x) : (X ⊗ X : SSet.{u}) _⦋0⦌) := Prod.ext rfl (pt_zero x)
  have h₂ : (atLeft X x).app _ x = ((x, x) : (X ⊗ X : SSet.{u}) _⦋0⦌) := Prod.ext (pt_zero x) rfl
  rw [mem_primH, Hmap_sphereHomology (diag X) (y := (x, x)) rfl a (a.pair a) rfl,
    Hmap_sphereHomology (atRight X x) h₁ a (a.pair 1) rfl,
    Hmap_sphereHomology (atLeft X x) h₂ a (Sphere.pair 1 a) rfl]
  refine (sphereHomology_isProd k _ n ?_).trans (add_comm _ _)
  obtain ⟨z, hz⟩ := bounds_pair₀ a
  obtain ⟨w, hw⟩ := bounds_pair₁ a
  refine ⟨(z, w), fun j => ?_⟩
  have h : X.δ j z = (four a a 1 1 j).1 ∧ X.δ j w = (four 1 a a 1 j).1 := ⟨hz j, hw j⟩
  obtain ⟨j, hj⟩ := j
  rcases j with _ | _ | _ | _ | j <;> exact Prod.ext h.1 h.2

/-- **The image of the Hurewicz map consists of primitive classes.** -/
theorem hurewiczTensor_mem_primH [HornFilling X] {n : ℕ}
    (t : k ⊗[ℤ] Additive (KanPi x (n + 1))) : hurewiczTensor k x n t ∈ primH k x (n + 2) := by
  induction t using TensorProduct.induction_on with
  | zero => rw [map_zero]; exact zero_mem _
  | add a b ha hb => rw [map_add]; exact add_mem ha hb
  | tmul r a =>
    obtain ⟨a, rfl⟩ := Additive.ofMul.surjective a
    obtain ⟨a, rfl⟩ := KanPi.mk_surjective a
    exact Submodule.smul_mem _ r (sphereHomology_mem_primH a)

/-! ### Degree one -/

/-- If there is one simplex in dimension one, then the first homology is zero. -/
theorem H_one_eq_zero_of_subsingleton [Subsingleton (X _⦋1⦌)] (z : H k X 1) : z = 0 := by
  obtain ⟨⟨z, hz⟩, rfl⟩ := homologyClass_surjective _ _ z
  refine (homologyClass_eq_zero_iff _ _).2 (mem_of_single (LinearMap.range _) (fun a => ?_) z)
  refine ⟨single (X.σ 0 a), (chains_d_single (k := k) (X.σ 0 a)).trans ?_⟩
  rw [Fin.sum_univ_three, Subsingleton.elim (X.δ 0 _) a, Subsingleton.elim (X.δ 1 _) a,
    Subsingleton.elim (X.δ 2 _) a]
  simp

/-- The first homology of a simply connected Kan complex is zero. -/
theorem H_one_eq_zero [HornFilling X] (h₀ : IsConnectedAt x) (h₁ : Subsingleton (KanPi x 0))
    (z : H k X 1) : z = 0 := by
  have h₂ := eilenberg.subsingleton (x := x) (M := 1) le_rfl
  have h₃ := (eilenberg.deformation (M := 1) h₀ fun i hi => by
    obtain rfl : i = 0 := by omega
    exact h₁).quasiIso_ι k (K := eilenberg x 1) fun _ => rfl
  have h₄ : Function.Bijective
      (HomologicalComplex.homologyMap ((chains k).map (eilenberg x 1).ι) 1) :=
    ConcreteCategory.bijective_of_isIso _
  obtain ⟨z, rfl⟩ := h₄.2 z
  rw [H_one_eq_zero_of_subsingleton z, map_zero]

/-- The homology of degree zero of a connected simplicial set is generated by the class of a
vertex. -/
theorem H_zero_eq (h₀ : IsConnectedAt x) (z : H k X 0) : z = aug k X z • point k x := by
  have h : ∀ v, point k v = point k x := fun v => by
    obtain ⟨e, h1, h2⟩ := h₀ v
    refine sub_eq_zero.1 ((map_sub _ _ _).symm.trans (Eq.trans ?_ (ChainTensor.cls_d (single e))))
    refine congrArg (ChainTensor.cls _ 0) (Subtype.ext ?_)
    refine Eq.trans ?_ (chains_d_single (k := k) e).symm
    rw [Fin.sum_univ_two, h1, h2]
    simp [sub_eq_add_neg]
  have := H_zero_induction (S := LinearMap.ker (LinearMap.id - (aug k X).smulRight (point k x)))
    (fun v => by
      rw [LinearMap.mem_ker, LinearMap.sub_apply, LinearMap.smulRight_apply, aug_point, one_smul,
        sub_eq_zero]
      exact h v) z
  exact sub_eq_zero.1 this

end SSet
