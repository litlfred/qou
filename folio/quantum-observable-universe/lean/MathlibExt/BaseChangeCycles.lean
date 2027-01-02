import MathlibExt.ClassForm
import MathlibExt.GroupHomologyBaseChange
import MathlibExt.GroupHomologyCoefficients

/-!
# Homology and cohomology classes on explicit cycles

* `groupHomology.baseChangeIso_cycClass`: the base change isomorphism on the class of a cycle.
* `groupCohomology.dualPairing_cycClass`: the pairing of cohomology with homology on a cocycle and a cycle.
* `KTheory.classForm_cycClass`: the linear form of a cohomology class on the class of a rational cycle.
-/

set_option autoImplicit false

open CategoryTheory TensorProduct

universe u v₁ v₂ u₁ u₂

namespace CategoryTheory.ShortComplex

variable {C : Type u₁} {D : Type u₂} [Category.{v₁} C] [Category.{v₂} D] [Limits.HasZeroMorphisms C]
  [Limits.HasZeroMorphisms D] (S : ShortComplex C) (F : C ⥤ D) [F.PreservesZeroMorphisms]
  [S.HasHomology] [(S.map F).HasHomology] [F.PreservesLeftHomologyOf S]

/-- The isomorphism of homology is compatible with the projections from the cycles. -/
theorem homologyπ_mapHomologyIso_hom : (S.map F).homologyπ ≫ (S.mapHomologyIso F).hom =
    (S.mapCyclesIso F).hom ≫ F.map S.homologyπ := by
  let h := S.leftHomologyData
  rw [h.mapHomologyIso_eq, h.mapCyclesIso_eq]
  change _ ≫ (h.map F).homologyIso.hom ≫ F.map h.homologyIso.inv =
    ((h.map F).cyclesIso.hom ≫ F.map h.cyclesIso.inv) ≫ _
  refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ F.map h.homologyIso.inv)
    (LeftHomologyData.homologyπ_comp_homologyIso_hom _ (h.map F))).trans
      ((Category.assoc _ _ _).trans (Eq.trans ?_ (Category.assoc _ _ _).symm)))
  refine congrArg (_ ≫ ·) ?_
  refine (F.map_comp _ _).symm.trans ((congrArg F.map ?_).trans (F.map_comp _ _))
  exact h.π_comp_homologyIso_inv

end CategoryTheory.ShortComplex

namespace groupHomology

variable (k A G : Type u) [CommRing k] [CommRing A] [Algebra k A] [Group G]

theorem chainsBaseChange_mapRange (n : ℕ) (z : (Fin n → G) →₀ k) :
    chainsBaseChange k A G n (z.mapRange (algebraMap k A) (map_zero _)) = (1 : A) ⊗ₜ[k] z := by
  induction z using Finsupp.induction_linear with
  | zero => rw [Finsupp.mapRange_zero, map_zero, tmul_zero]
  | add a b ha hb => rw [Finsupp.mapRange_add (map_add _), map_add, ha, hb, tmul_add]
  | single g r =>
    rw [Finsupp.mapRange_single, chainsBaseChange_single, Algebra.algebraMap_eq_smul_one, smul_tmul,
      Finsupp.smul_single, smul_eq_mul, mul_one]

variable [Module.Flat k A] {n : ℕ} {z : (Fin n → G) →₀ k}

/-- The extension of scalars of the class of a cycle. -/
theorem baseChangeIso_cycClass (hz : IsCyc (Rep.trivial k G k) n z)
    (hz' : IsCyc (Rep.trivial A G A) n (z.mapRange (algebraMap k A) (map_zero _))) :
    (baseChangeIso k A G n).hom (cycClass hz') = (1 : A) ⊗ₜ[k] cycClass hz := by
  let F := ModuleCat.baseChange k A
  let S := (inhomogeneousChains (Rep.trivial k G k)).sc n
  let c := cyclesMk (A := Rep.trivial k G k) n _ rfl z hz
  let x' : (S.map F).cycles := (S.mapCyclesIso F).inv.hom ((1 : A) ⊗ₜ[k] c)
  have h₁ : (HomologicalComplex.homologyMap (chainsIso k A G).hom n).hom (cycClass hz') = (S.map F).homologyπ x' := by
    refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.homologyπ_naturality (chainsIso k A G).hom n)) _).trans ?_
    refine congrArg (S.map F).homologyπ ((ModuleCat.mono_iff_injective (S.map F).iCycles).1 inferInstance ?_)
    refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.cyclesMap_i (chainsIso k A G).hom n)) _).trans ?_
    refine (congrArg ((chainsIso k A G).hom.f n) (iCycles_cycClass hz')).trans ?_
    refine (chainsBaseChange_mapRange k A G n z).trans ?_
    have e : (S.mapCyclesIso F).inv ≫ (S.map F).iCycles = F.map S.iCycles := by
      rw [Iso.inv_comp_eq, ShortComplex.mapCyclesIso_hom_iCycles]
    refine Eq.trans ?_ (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom e) ((1 : A) ⊗ₜ[k] c)).symm
    exact congrArg ((1 : A) ⊗ₜ[k] ·) (iCycles_cycClass hz).symm
  refine (congrArg (S.mapHomologyIso F).hom h₁).trans ?_
  refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (S.homologyπ_mapHomologyIso_hom F)) x').trans ?_
  exact congrArg (F.map S.homologyπ) (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (S.mapCyclesIso F).inv_hom_id) _)

end groupHomology

namespace groupCohomology

open groupHomology

section

variable {k G : Type u} [CommRing k] [Group G] (A : Rep k G) (E : Type u) [AddCommGroup E] [Module k E] {n : ℕ}

/-- The duality pairing of the classes of a cocycle and a cycle is the pairing of the two functions. -/
theorem dualPairing_cycClass (x : cocycles (dualRep A E) n) {z : (Fin n → G) →₀ A} (hz : IsCyc A n z) :
    dualPairing A E n (π _ n x) (cycClass hz) = Finsupp.lsum (M := A) (N := E) k (iCocycles _ n x) z :=
  (dualPairing_π A E n _ _).trans (congrArg _ (iCycles_cycClass hz))

/-- A map of coefficients is computed on cocycles by composition. -/
theorem map_π {B B' : Rep k G} (I : B ⟶ B') (x : cocycles B n) : ∃ x' : cocycles B' n,
    (∀ g, iCocycles _ n x' g = I.hom (iCocycles _ n x g)) ∧ (map (MonoidHom.id G) I n).hom (π _ n x) = π _ n x' :=
  ⟨cocyclesMap (MonoidHom.id G) I n x, fun g => congrFun (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.cyclesMap_i (cochainsMap (MonoidHom.id G) I) n)) x) g,
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (π_map (MonoidHom.id G) I n)) x⟩

end

variable {A G : Type u} (E : Type u) [CommRing A] [AddCommGroup E] [Module A E] [Module.Injective A E] [Group G] {n : ℕ}

/-- The linear form of a cohomology class with trivial coefficients, on cocycles and cycles. -/
theorem trivialEquiv_cycClass (x : cocycles (Rep.trivial A G E) n) {z : (Fin n → G) →₀ A}
    (hz : IsCyc (Rep.trivial A G A) n z) : trivialEquiv G E n (π _ n x) (cycClass hz) =
      Finsupp.linearCombination A (fun g => (iCocycles _ n x g : E)) z := by
  obtain ⟨x', hx', e⟩ := map_π (trivialIsoDualRep (k := A) G E).hom x
  have h := dualPairing_cycClass (Rep.trivial A G A) E x' hz
  rw [← e] at h
  refine (LinearMap.congr_fun (trivialEquiv_apply G E n (π _ n x)) (cycClass hz)).trans (h.trans ?_)
  refine (Finsupp.lsum_apply ..).trans (Eq.trans ?_ (Finsupp.linearCombination_apply ..).symm)
  exact Finsupp.sum_congr fun g _ => congrArg (fun f : A →ₗ[A] E => f (z g)) (hx' g)

end groupCohomology

namespace KTheory

open groupHomology

variable (k A E : Type u) {G : Type u} [CommRing k] [CommRing A] [Algebra k A] [Module.Flat k A] [AddCommGroup E]
  [Module A E] [Module k E] [IsScalarTower k A E] [Module.Injective A E] [Group G] {n : ℕ}

/-- The linear form of a cohomology class, on cocycles and cycles. -/
theorem classForm_cycClass (x : groupCohomology.cocycles (Rep.trivial A G E) n) {z : (Fin n → G) →₀ k}
    (hz : IsCyc (Rep.trivial k G k) n z) : classForm k A E G n (groupCohomology.π _ n x) (cycClass hz) =
      Finsupp.linearCombination k (fun g => (groupCohomology.iCocycles _ n x g : E)) z := by
  have hz' : IsCyc (Rep.trivial A G A) n (z.mapRange (algebraMap k A) (map_zero _)) :=
    IsCyc.coeff (A := Rep.trivial k G k) (B := Rep.trivial A G A) (σ := (algebraMap k A).toAddMonoidHom)
      (fun _ _ => rfl) hz
  have e := baseChangeIso_cycClass k A G hz hz'
  have e' : (baseChangeIso k A G n).toLinearEquiv.symm ((1 : A) ⊗ₜ[k] cycClass hz) = cycClass hz' :=
    (LinearEquiv.symm_apply_eq _).2 e.symm
  rw [classForm_apply, e', groupCohomology.trivialEquiv_cycClass, Finsupp.linearCombination_apply,
    Finsupp.linearCombination_apply]
  refine (Finsupp.sum_mapRange_index (h := fun g (a : A) => a • (groupCohomology.iCocycles _ n x g : E))
    fun _ => zero_smul _ _).trans ?_
  exact Finsupp.sum_congr fun g _ => algebraMap_smul A (z g) _

end KTheory
