import MathlibExt.QuantumKoszul.VanDenBergh
import Mathlib.CategoryTheory.Preadditive.Projective.Preserves
import Mathlib.Algebra.Category.ModuleCat.ChangeOfRings

set_option backward.isDefEq.respectTransparency false

/-!
# Hochschild homology with twisted coefficients

* `leftDerivedCompIso`: left derived functors commute with composition with an exact functor that preserves projectives.
* `hochschild R A j`: Hochschild homology `H_j (A, -)`, the `j`-th left derived functor of `N ↦ N / ⟨u n - n u⟩` on
  `A`-bimodules.
* `twistBimodule σ`: the bimodule `N^σ`, which is `N` with the right action `n · u = n σ (u)`.
* `hochschildTwistIso`: the derived functors of `N ↦ N / ⟨u n - n σ (u)⟩` are `N ↦ H_j (A, N^σ)`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.RigidDual Limits

noncomputable section

namespace MathlibExt.QuantumKoszul

section Comp

universe v₁ v₂ v₃ u₁ u₂ u₃

variable {C : Type u₁} [Category.{v₁} C] [Abelian C] [HasProjectiveResolutions C] {D : Type u₂} [Category.{v₂} D]
  [Abelian D] [HasProjectiveResolutions D] {E : Type u₃} [Category.{v₃} E] [Abelian E] (F : C ⥤ D) [F.Additive]
  [F.PreservesProjectiveObjects] [F.PreservesHomology] (G : D ⥤ E) [G.Additive]

/-- `L_j (G ∘ F) = L_j (G) ∘ F` for `F` exact and preserving projectives. -/
def leftDerivedCompIso (j : ℕ) : (F ⋙ G).leftDerived j ≅ F ⋙ G.leftDerived j :=
  NatIso.ofComponents (fun N => (projectiveResolution N).isoLeftDerivedObj (F ⋙ G) j ≪≫
    ((F.mapProjectiveResolution (projectiveResolution N)).isoLeftDerivedObj G j).symm) fun {N N'} f => by
      let φ := ProjectiveResolution.lift f (projectiveResolution N) (projectiveResolution N')
      have hφ : φ.f 0 ≫ (projectiveResolution N').π.f 0 = (projectiveResolution N).π.f 0 ≫ f :=
        ProjectiveResolution.lift_commutes_zero f _ _
      have h2 := ProjectiveResolution.isoLeftDerivedObj_inv_naturality (F.map f)
        (F.mapProjectiveResolution (projectiveResolution N)) (F.mapProjectiveResolution (projectiveResolution N'))
        ((F.mapHomologicalComplex _).map φ) (by
          have hφ' : F.map (φ.f 0) ≫ F.map ((projectiveResolution N').π.f 0) =
              F.map ((projectiveResolution N).π.f 0) ≫ F.map f := by rw [← F.map_comp, ← F.map_comp, hφ]
          simpa [Functor.mapProjectiveResolution] using hφ') G j
      have h1 := ProjectiveResolution.isoLeftDerivedObj_hom_naturality f (projectiveResolution N)
        (projectiveResolution N') φ hφ (F ⋙ G) j
      dsimp only [Iso.trans_hom, Iso.symm_hom, Functor.comp_map]
      rw [← Category.assoc, h1, Category.assoc, Category.assoc]
      exact congrArg (fun t => ((projectiveResolution N).isoLeftDerivedObj (F ⋙ G) j).hom ≫ t) h2.symm

end Comp

universe u

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A]

variable (R A) in
/-- **Hochschild homology** `H_j (A, -)`: the left derived functors of `N ↦ N / ⟨u n - n u⟩` on `A`-bimodules. -/
def hochschild (j : ℕ) : ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ) ⥤ AddCommGrpCat.{u} :=
  (twistedQuotient (AlgEquiv.refl : A ≃ₐ[R] A)).leftDerived j

/-- `u ⊗ v ↦ u ⊗ σ (v)`. -/
def envTwist (σ : A ≃ₐ[R] A) : A ⊗[R] Aᵐᵒᵖ ≃ₐ[R] A ⊗[R] Aᵐᵒᵖ :=
  Algebra.TensorProduct.congr AlgEquiv.refl (AlgEquiv.op σ)

theorem envTwist_tmul (σ : A ≃ₐ[R] A) (u v : A) : envTwist σ (u ⊗ₜ op v) = u ⊗ₜ op (σ v) := rfl

/-- The bimodule `N^σ`: the right action is `n · u = n σ (u)`. -/
def twistBimodule (σ : A ≃ₐ[R] A) : ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ) ⥤ ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ) :=
  (ModuleCat.restrictScalarsEquivalenceOfRingEquiv (envTwist σ).toRingEquiv).functor

instance (σ : A ≃ₐ[R] A) : (twistBimodule σ).IsEquivalence :=
  inferInstanceAs (ModuleCat.restrictScalarsEquivalenceOfRingEquiv (envTwist σ).toRingEquiv).functor.IsEquivalence

instance (σ : A ≃ₐ[R] A) : (twistBimodule σ).Additive :=
  inferInstanceAs (ModuleCat.restrictScalarsEquivalenceOfRingEquiv (envTwist σ).toRingEquiv).functor.Additive

/-- `N / ⟨u n - n σ (u)⟩` is the commutator quotient of `N^σ`. -/
def twistedQuotientTwistIso (σ : A ≃ₐ[R] A) :
    twistedQuotient σ ≅ twistBimodule σ ⋙ twistedQuotient (AlgEquiv.refl : A ≃ₐ[R] A) :=
  NatIso.ofComponents (fun N => AddEquiv.toAddCommGrpIso (QuotientAddGroup.quotientAddEquivOfEq (by
    have key : ∀ (u : A) (m' : N), (u ⊗ₜ[R] (1 : Aᵐᵒᵖ)) • m' = envTwist σ (u ⊗ₜ[R] (1 : Aᵐᵒᵖ)) • m' := fun u m' => by
      rw [← op_one, envTwist_tmul, map_one]
    refine congrArg AddSubgroup.closure (Set.ext fun m => exists_congr fun u => exists_congr fun m' => ?_)
    rw [key]
    rfl))) fun {N N'} f => by
      ext x
      obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective x
      rfl

/-- The derived functors of `N ↦ N / ⟨u n - n σ (u)⟩` are `N ↦ H_j (A, N^σ)`. -/
def hochschildTwistIso (σ : A ≃ₐ[R] A) (j : ℕ) :
    (twistedQuotient σ).leftDerived j ≅ twistBimodule σ ⋙ hochschild R A j :=
  leftDerivedIso (twistedQuotientTwistIso σ) j ≪≫ leftDerivedCompIso (twistBimodule σ) _ j

section Duality

variable {R A : Type u} [CommRing R] [Ring A] [HopfAlgebra R A] [HasExt.{u} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] {q : Rˣ}
  {l : R} {b c a : A} {χ : A →ₐ[R] R} {σ : A ≃ₐ[R] A} {T : A →ₗ[R] A}
  (h : Resolved q l (envDelta R A b) (envDelta R A c) (envDelta R A a) (augEnv R A))
  (t : Twisting (q * (q * l)) b c a χ σ) (hT : IsCoAntipode T)
  (hl : LeftRegular (q * (q * l)) (envDelta R A b) (envDelta R A c) (envDelta R A a))

include h t hT hl

/-- **Van den Bergh duality**: `H_j (A, N^σ) = Extⁱ (A, N)` for `i + j = 3`, naturally in the bimodule `N`. -/
theorem hochschild_duality (i j : ℕ) (hij : i + j = 3) :
    ∃ e : ∀ N : ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ), (hochschild R A j).obj ((twistBimodule σ).obj N) ≃+
        Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) N i,
      ∀ (N N' : ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ)) (f : N ⟶ N') (x : _),
        e N' ((hochschild R A j).map ((twistBimodule σ).map f) x) = (e N x).comp (Ext.mk₀ f) (add_zero i) := by
  obtain ⟨g, hg⟩ := vanDenBergh h t hT hl i j hij
  let ι := (hochschildTwistIso σ j).symm
  refine ⟨fun N => (ι.app N).addCommGroupIsoToAddEquiv.trans (g N), fun N N' f x => ?_⟩
  exact (congrArg (g N') (ConcreteCategory.congr_hom (ι.hom.naturality f) x)).trans (hg N N' f _)

/-- **Hochschild homology vanishes above degree `3`**, for all coefficients. -/
theorem hochschild_eq_zero (j : ℕ) (hj : 3 < j) (N : ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ)) (x : (hochschild R A j).obj N) :
    x = 0 := by
  let N' := (twistBimodule σ).objPreimage N
  let e := ((hochschild R A j).mapIso ((twistBimodule σ).objObjPreimageIso N).symm ≪≫
    ((hochschildTwistIso σ j).app N').symm).addCommGroupIsoToAddEquiv
  exact e.injective ((leftDerived_twistedQuotient_eq_zero h t hT hl j hj N' _).trans (map_zero e).symm)

end Duality

end MathlibExt.QuantumKoszul
