import Mathlib.Algebra.Homology.ShortComplex.ExactFunctor
import Mathlib.LinearAlgebra.DirectSum.Finsupp
import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality
import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic

/-!
# Extension of scalars in group homology

Let `A` be a flat algebra over a commutative ring `k` and let `G` be a group.  Then `H_n(G; A)` is
`A ⊗ H_n(G; k)`, and this identification is natural in `G`.  If `A` is faithfully flat, then a
homomorphism of groups induces a bijection in homology with coefficients in `k` if and only if it
does so with coefficients in `A`.

* `ModuleCat.baseChange`: the functor `A ⊗ -`, which is exact when `A` is flat.
* `groupHomology.baseChangeIso`: the identification.
* `groupHomology.baseChangeIso_naturality`: it is natural.
* `groupHomology.map_bijective_iff_baseChange`: the statement for bijections.
-/

open CategoryTheory TensorProduct

universe u

namespace ModuleCat

variable (k A : Type u) [CommRing k] [CommRing A] [Algebra k A]

/-- The functor `A ⊗ -` from `k`-modules to `A`-modules. -/
noncomputable def baseChange : ModuleCat.{u} k ⥤ ModuleCat.{u} A where
  obj M := ModuleCat.of A (A ⊗[k] M)
  map f := ModuleCat.ofHom (f.hom.baseChange A)
  map_id _ := ModuleCat.hom_ext LinearMap.baseChange_id
  map_comp _ _ := ModuleCat.hom_ext (LinearMap.baseChange_comp _ _)

instance : (baseChange k A).Additive where
  map_add := ModuleCat.hom_ext (LinearMap.baseChange_add _ _)

/-- The functor `A ⊗ -` is exact when `A` is flat. -/
instance [Module.Flat k A] : (baseChange k A).PreservesHomology := by
  refine ((baseChange k A).exact_tfae.out 2 3).1 fun S hS => ?_
  have h₀ := (ShortComplex.moduleCat_exact_iff _).1 hS
  have h₁ : Function.Exact S.f.hom S.g.hom := fun y => ⟨fun h => h₀ y h, fun ⟨x, hx⟩ =>
    hx ▸ LinearMap.congr_fun (congrArg ModuleCat.Hom.hom S.zero) x⟩
  refine (ShortComplex.moduleCat_exact_iff _).2 fun y hy => ?_
  exact (Module.Flat.lTensor_exact A h₁ y).1 hy

theorem bijective_map_baseChange_iff [Module.FaithfullyFlat k A] {M N : ModuleCat.{u} k}
    (f : M ⟶ N) :
    Function.Bijective ((baseChange k A).map f).hom ↔ Function.Bijective f.hom :=
  and_congr (Module.FaithfullyFlat.lTensor_injective_iff_injective k A f.hom)
    (Module.FaithfullyFlat.lTensor_surjective_iff_surjective k A f.hom)

end ModuleCat

namespace groupHomology

variable (k A G : Type u) [CommRing k] [CommRing A] [Algebra k A] [Group G]

/-- The chains with coefficients in `A` map to the extension of scalars of the chains with
coefficients in `k`. -/
noncomputable def chainsBaseChange (n : ℕ) :
    ((Fin n → G) →₀ A) →ₗ[A] A ⊗[k] ((Fin n → G) →₀ k) :=
  Finsupp.lsum A fun g => LinearMap.toSpanSingleton A _ (1 ⊗ₜ[k] Finsupp.single g 1)

omit [Group G] in
theorem chainsBaseChange_single (n : ℕ) (g : Fin n → G) (a : A) :
    chainsBaseChange k A G n (Finsupp.single g a) = a ⊗ₜ[k] Finsupp.single g 1 := by
  rw [chainsBaseChange, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply, smul_tmul',
    smul_eq_mul, mul_one]

omit [Group G] in
theorem chainsBaseChange_bijective (n : ℕ) : Function.Bijective (chainsBaseChange k A G n) := by
  let ψ : A ⊗[k] ((Fin n → G) →₀ k) →ₗ[A] ((Fin n → G) →₀ A) :=
    LinearMap.liftBaseChange A (Finsupp.mapRange.linearMap (Algebra.linearMap k A))
  have hψ (a : A) (g : Fin n → G) (c : k) :
      ψ (a ⊗ₜ[k] Finsupp.single g c) = Finsupp.single g (a * algebraMap k A c) := by
    rw [LinearMap.liftBaseChange_tmul, Finsupp.mapRange.linearMap_apply, Finsupp.mapRange_single,
      Finsupp.smul_single, smul_eq_mul, Algebra.linearMap_apply]
  refine Function.bijective_iff_has_inverse.2 ⟨ψ, fun x => ?_, fun y => ?_⟩
  · refine LinearMap.congr_fun (f := ψ ∘ₗ chainsBaseChange k A G n) (g := LinearMap.id)
      (Finsupp.lhom_ext fun g a => ?_) x
    rw [LinearMap.comp_apply, chainsBaseChange_single, hψ, map_one, mul_one, LinearMap.id_apply]
  · refine LinearMap.congr_fun (f := chainsBaseChange k A G n ∘ₗ ψ) (g := LinearMap.id)
      (TensorProduct.AlgebraTensorModule.ext fun a x => ?_) y
    induction x using Finsupp.induction_linear with
    | zero => rw [tmul_zero, map_zero, map_zero]
    | add x y hx hy => rw [tmul_add, map_add, map_add, hx, hy]
    | single g c =>
      rw [LinearMap.comp_apply, hψ, chainsBaseChange_single, LinearMap.id_apply, mul_comm,
        ← Algebra.smul_def, smul_tmul, Finsupp.smul_single, smul_eq_mul, mul_one]

variable {G} in
theorem d_trivial_single (n : ℕ) (g : Fin (n + 1) → G) (a : A) :
    inhomogeneousChains.d (Rep.trivial A G A) n (Finsupp.single g a) =
      Finsupp.single (fun i => g i.succ) a + ∑ j : Fin (n + 1),
        Finsupp.single (Fin.contractNth j (· * ·) g) ((-1 : A) ^ ((j : ℕ) + 1) * a) := by
  refine (inhomogeneousChains.d_single (A := Rep.trivial A G A) n g a).trans ?_
  refine congrArg (_ + ·) (Finset.sum_congr rfl fun j _ => ?_)
  exact Finsupp.smul_single _ _ _

theorem chainsBaseChange_d (n : ℕ) :
    chainsBaseChange k A G n ∘ₗ (inhomogeneousChains.d (Rep.trivial A G A) n).hom =
      (inhomogeneousChains.d (Rep.trivial k G k) n).hom.baseChange A ∘ₗ
        chainsBaseChange k A G (n + 1) := by
  refine Finsupp.lhom_ext fun g a => ?_
  have h (j : ℕ) (x : (Fin n → G)) : (((-1 : A) ^ j * a) ⊗ₜ[k] Finsupp.single x (1 : k)) =
      a ⊗ₜ[k] Finsupp.single x ((-1 : k) ^ j * 1) := by
    rw [← smul_eq_mul (a := (-1 : k) ^ j), ← Finsupp.smul_single, ← smul_tmul, Algebra.smul_def,
      map_pow, map_neg, map_one]
  refine (congrArg (chainsBaseChange k A G n) (d_trivial_single A n g a)).trans ?_
  refine Eq.trans ?_ (congrArg ((inhomogeneousChains.d (Rep.trivial k G k) n).hom.baseChange A)
    (chainsBaseChange_single k A G (n + 1) g a)).symm
  refine Eq.trans ?_ (congrArg (a ⊗ₜ[k] ·) (d_trivial_single k n g 1)).symm
  rw [map_add, map_sum, tmul_add, tmul_sum, chainsBaseChange_single]
  refine congrArg (_ + ·) (Finset.sum_congr rfl fun j _ => ?_)
  rw [chainsBaseChange_single, h]

/-- The chain complex with coefficients in `A` is the extension of scalars of the chain complex
with coefficients in `k`. -/
noncomputable def chainsIso : inhomogeneousChains (Rep.trivial A G A) ≅
    ((ModuleCat.baseChange k A).mapHomologicalComplex _).obj
      (inhomogeneousChains (Rep.trivial k G k)) :=
  HomologicalComplex.Hom.isoOfComponents
    (fun n => (LinearEquiv.ofBijective _ (chainsBaseChange_bijective k A G n)).toModuleIso) (by
      rintro _ j rfl
      refine ModuleCat.hom_ext ?_
      rw [Functor.mapHomologicalComplex_obj_d, inhomogeneousChains.d_def, inhomogeneousChains.d_def]
      exact (chainsBaseChange_d k A G j).symm)

variable [Module.Flat k A]

/-- The homology with coefficients in `A` is the extension of scalars of the homology with
coefficients in `k`. -/
noncomputable def baseChangeIso (n : ℕ) : groupHomology (Rep.trivial A G A) n ≅
    (ModuleCat.baseChange k A).obj (groupHomology (Rep.trivial k G k) n) :=
  HomologicalComplex.homologyMapIso (chainsIso k A G) n ≪≫
    ((inhomogeneousChains (Rep.trivial k G k)).sc n).mapHomologyIso (ModuleCat.baseChange k A)

variable {G} {H : Type u} [Group H] (f : G →* H)

theorem baseChangeIso_naturality (n : ℕ) :
    map (A := Rep.trivial A G A) (B := Rep.trivial A H A) f (𝟙 _) n ≫
        (baseChangeIso k A H n).hom =
      (baseChangeIso k A G n).hom ≫ (ModuleCat.baseChange k A).map
        (map (A := Rep.trivial k G k) (B := Rep.trivial k H k) f (𝟙 _) n) := by
  let F := ModuleCat.baseChange k A
  let φ := chainsMap (A := Rep.trivial k G k) (B := Rep.trivial k H k) f (𝟙 _)
  let ψ := chainsMap (A := Rep.trivial A G A) (B := Rep.trivial A H A) f (𝟙 _)
  have h₁ : ψ ≫ (chainsIso k A H).hom =
      (chainsIso k A G).hom ≫ (F.mapHomologicalComplex _).map φ := by
    refine HomologicalComplex.hom_ext _ _ fun n => ModuleCat.hom_ext ?_
    refine Finsupp.lhom_ext fun g a => ?_
    refine (congrArg (chainsBaseChange k A H n) (chainsMap_f_single f _ n g a)).trans ?_
    refine (chainsBaseChange_single k A H n _ a).trans ?_
    refine Eq.trans ?_ (congrArg ((φ.f n).hom.baseChange A)
      (chainsBaseChange_single k A G n g a)).symm
    exact congrArg (a ⊗ₜ[k] ·) (chainsMap_f_single (A := Rep.trivial k G k)
      (B := Rep.trivial k H k) f (𝟙 _) n g (1 : k)).symm
  have h₂ := ShortComplex.mapHomologyIso_hom_naturality
    ((HomologicalComplex.shortComplexFunctor _ _ n).map φ) F
  have h₃ := (HomologicalComplex.homologyMap_comp ψ (chainsIso k A H).hom n).symm.trans
    ((congrArg (fun g => HomologicalComplex.homologyMap g n) h₁).trans
      (HomologicalComplex.homologyMap_comp _ _ n))
  refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) h₃).trans ?_)
  refine (Category.assoc _ _ _).trans ((congrArg (_ ≫ ·) h₂).trans ?_)
  exact (Category.assoc _ _ _).symm

/-- **Bijectivity in homology descends along a faithfully flat extension of scalars.** -/
theorem map_bijective_iff_baseChange [Module.FaithfullyFlat k A] (n : ℕ) :
    Function.Bijective (map (A := Rep.trivial A G A) (B := Rep.trivial A H A) f (𝟙 _) n).hom ↔
      Function.Bijective
        (map (A := Rep.trivial k G k) (B := Rep.trivial k H k) f (𝟙 _) n).hom := by
  rw [← ModuleCat.bijective_map_baseChange_iff k A]
  have h : (baseChangeIso k A H n).toLinearEquiv ∘ (map f (𝟙 (Rep.trivial A G A)) n).hom =
      ((ModuleCat.baseChange k A).map (map f (𝟙 (Rep.trivial k G k)) n)).hom ∘
        (baseChangeIso k A G n).toLinearEquiv :=
    congrArg (fun f => ⇑(ModuleCat.Hom.hom f)) (baseChangeIso_naturality k A f n)
  have h₁ := (baseChangeIso k A H n).toLinearEquiv.bijective
  have h₂ := (baseChangeIso k A G n).toLinearEquiv.bijective
  rw [← Function.Bijective.of_comp_iff' h₁, ← Function.Bijective.of_comp_iff _ h₂]
  exact iff_of_eq (congrArg Function.Bijective h)

end groupHomology
