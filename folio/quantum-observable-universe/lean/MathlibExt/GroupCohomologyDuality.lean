import Mathlib.Algebra.Module.Injective
import Mathlib.RepresentationTheory.Homological.GroupCohomology.Functoriality
import Mathlib.RepresentationTheory.Homological.GroupHomology.Functoriality
import Mathlib.RingTheory.SimpleModule.InjectiveProjective

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Group cohomology with dual coefficients is dual to group homology

Let `A` be a representation of a group `G` over a commutative ring `k`, and let `E` be a
`k`-module.  The group `G` acts on `Hom(A, E)` through `A`.  Evaluating cochains on chains gives a
pairing `H^n(G; Hom(A, E)) → Hom(H_n(G; A), E)`, and this file proves that it is an isomorphism
when `E` is an injective `k`-module.  Over a semisimple ring, in particular over a field, every
`E` is injective.

* `HomologicalComplex.DualData`: a complex `L` whose terms are `Hom(K_n, E)`, for a complex `K`.
* `HomologicalComplex.DualData.pairing`: the pairing of the homology of `L` with that of `K`.
* `HomologicalComplex.DualData.pairing_bijective`: it is perfect for `E` injective.
* `groupCohomology.dualPairing`, `groupCohomology.dualEquiv`: the case of group (co)homology.
* `groupCohomology.dualPairing_map`: the pairing is natural in the group and in `A`.
-/

open CategoryTheory

universe u

namespace HomologicalComplex

variable {k : Type u} [CommRing k] {ι : Type*} {c c' : ComplexShape ι}

/-- An identification of the terms of `L` with the modules `Hom(K_n, E)`, under which the
differential of `L` is the transpose of the differential of `K`. -/
structure DualData (K : HomologicalComplex (ModuleCat.{u} k) c)
    (L : HomologicalComplex (ModuleCat.{u} k) c') (E : Type u) [AddCommGroup E] [Module k E] where
  /-- The identification in degree `n`. -/
  equiv (n : ι) : L.X n ≃ₗ[k] (K.X n →ₗ[k] E)
  /-- The differentials are transposes of each other. -/
  equiv_d (i j : ι) (x : L.X i) : equiv j (L.d i j x) = equiv i x ∘ₗ (K.d j i).hom

section Elements

variable (K : HomologicalComplex (ModuleCat.{u} k) c)

theorem iCycles_injective (n : ι) : Function.Injective (K.iCycles n) :=
  (ModuleCat.mono_iff_injective _).1 inferInstance

theorem homologyπ_surjective (n : ι) : Function.Surjective (K.homologyπ n) :=
  (ModuleCat.epi_iff_surjective _).1 inferInstance

theorem d_iCycles (i j : ι) (z : K.cycles i) : K.d i j (K.iCycles i z) = 0 :=
  LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.iCycles_d i j)) z

theorem iCycles_toCycles (i j : ι) (x : K.X i) : K.iCycles j (K.toCycles i j x) = K.d i j x :=
  LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.toCycles_i i j)) x

theorem homologyπ_toCycles (i j : ι) (x : K.X i) : K.homologyπ j (K.toCycles i j x) = 0 :=
  LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.toCycles_comp_homologyπ i j)) x

/-- An element killed by the differential comes from a cycle. -/
theorem exists_iCycles_eq (i j : ι) (hj : c.next i = j) (x : K.X i) (hx : K.d i j x = 0) :
    ∃ z : K.cycles i, K.iCycles i z = x := by
  refine ⟨K.cyclesMk x j hj hx, ?_⟩
  exact K.i_cyclesMk x j hj hx

/-- A cycle with zero homology class is a boundary. -/
theorem exists_d_eq (i j : ι) (hi : c.prev j = i) (z : K.cycles j) (hz : K.homologyπ j z = 0) :
    ∃ x : K.X i, K.d i j x = K.iCycles j z := by
  have h := (ShortComplex.moduleCat_exact_iff _).1
    (ShortComplex.exact_of_g_is_cokernel (ShortComplex.mk _ _ (K.toCycles_comp_homologyπ i j))
      (K.homologyIsCokernel i j hi)) z hz
  obtain ⟨x, hx⟩ := h
  exact ⟨x, (K.iCycles_toCycles i j x).symm.trans (congrArg (K.iCycles j) hx)⟩

end Elements

namespace DualData

variable {K : HomologicalComplex (ModuleCat.{u} k) c}
  {L : HomologicalComplex (ModuleCat.{u} k) c'} {E : Type u} [AddCommGroup E] [Module k E]
  (D : DualData K L E)

/-- The pairing of cycles of `L` with cycles of `K`. -/
noncomputable def cyclesPairing (n : ι) : L.cycles n →ₗ[k] K.cycles n →ₗ[k] E :=
  LinearMap.lcomp k E (K.iCycles n).hom ∘ₗ (D.equiv n).toLinearMap ∘ₗ (L.iCycles n).hom

theorem cyclesPairing_apply (n : ι) (x : L.cycles n) (z : K.cycles n) :
    D.cyclesPairing n x z = D.equiv n (L.iCycles n x) (K.iCycles n z) := rfl

theorem cyclesPairing_eq_zero_left (n : ι) (x : L.cycles n) (hx : L.homologyπ n x = 0) :
    D.cyclesPairing n x = 0 := by
  obtain ⟨y, hy⟩ := L.exists_d_eq _ n rfl x hx
  refine LinearMap.ext fun z => ?_
  rw [cyclesPairing_apply, ← hy, D.equiv_d, LinearMap.comp_apply]
  exact (congrArg _ (K.d_iCycles _ _ z)).trans (map_zero _)

theorem cyclesPairing_eq_zero_right (n : ι) (x : L.cycles n) (z : K.cycles n)
    (hz : K.homologyπ n z = 0) : D.cyclesPairing n x z = 0 := by
  obtain ⟨y, hy⟩ := K.exists_d_eq _ n rfl z hz
  rw [cyclesPairing_apply, ← hy]
  refine (LinearMap.congr_fun (D.equiv_d n _ (L.iCycles n x)) y).symm.trans ?_
  rw [L.d_iCycles, map_zero, LinearMap.zero_apply]

/-- The pairing of the homology of `L` with the homology of `K`. -/
noncomputable def pairing (n : ι) : L.homology n →ₗ[k] K.homology n →ₗ[k] E :=
  let q := (K.homologyπ n).hom.quotKerEquivOfSurjective (K.homologyπ_surjective n)
  let q' := (L.homologyπ n).hom.quotKerEquivOfSurjective (L.homologyπ_surjective n)
  Submodule.liftQ _
    { toFun x := Submodule.liftQ _ (D.cyclesPairing n x)
        (fun z hz => D.cyclesPairing_eq_zero_right n x z hz) ∘ₗ q.symm.toLinearMap
      map_add' x y := by
        refine LinearMap.ext fun z => ?_
        obtain ⟨z, rfl⟩ := q.surjective z
        obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ z
        simp
      map_smul' r x := by
        refine LinearMap.ext fun z => ?_
        obtain ⟨z, rfl⟩ := q.surjective z
        obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ z
        simp }
    (fun x hx => by
      refine LinearMap.ext fun z => ?_
      obtain ⟨z, rfl⟩ := q.surjective z
      obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ z
      simp [D.cyclesPairing_eq_zero_left n x hx]) ∘ₗ q'.symm.toLinearMap

theorem pairing_π (n : ι) (x : L.cycles n) (z : K.cycles n) :
    D.pairing n (L.homologyπ n x) (K.homologyπ n z) =
      D.equiv n (L.iCycles n x) (K.iCycles n z) := by
  have h (M : HomologicalComplex (ModuleCat.{u} k) c) (z : M.cycles n) :
      ((M.homologyπ n).hom.quotKerEquivOfSurjective (M.homologyπ_surjective n)).symm
        (M.homologyπ n z) = Submodule.Quotient.mk z :=
    (LinearEquiv.symm_apply_eq _).2 rfl
  have h' : ((L.homologyπ n).hom.quotKerEquivOfSurjective (L.homologyπ_surjective n)).symm
        (L.homologyπ n x) = Submodule.Quotient.mk x :=
    (LinearEquiv.symm_apply_eq _).2 rfl
  simp only [pairing, LinearMap.comp_apply, LinearEquiv.coe_coe, h']
  exact congrArg (Submodule.liftQ _ (D.cyclesPairing n x)
    (fun z hz => D.cyclesPairing_eq_zero_right n x z hz)) (h K z)

/-- The pairing of homology is injective on the side of `L` when `E` is injective. -/
theorem pairing_injective [Module.Injective k E] (n : ι) : Function.Injective (D.pairing n) := by
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  obtain ⟨x, rfl⟩ := L.homologyπ_surjective n x
  have h (y : K.X n) (hy : K.d n (c.next n) y = 0) : D.equiv n (L.iCycles n x) y = 0 := by
    obtain ⟨z, rfl⟩ := K.exists_iCycles_eq n _ rfl y hy
    rw [← D.pairing_π, hx, LinearMap.zero_apply]
  let f := (K.d n (c.next n)).hom
  let g : (K.X n ⧸ LinearMap.ker f) →ₗ[k] E := Submodule.liftQ _ (D.equiv n (L.iCycles n x)) h
  obtain ⟨ψ, hψ⟩ := Module.Injective.out (R := k) (Q := E) (Submodule.liftQ _ f le_rfl)
    (LinearMap.ker_eq_bot.1 (Submodule.ker_liftQ_eq_bot _ _ _ le_rfl)) g
  have hd : L.d (c.next n) n ((D.equiv _).symm ψ) = L.iCycles n x := by
    refine (D.equiv n).injective ((D.equiv_d _ _ _).trans (LinearMap.ext fun y => ?_))
    rw [LinearEquiv.apply_symm_apply]
    exact hψ (Submodule.Quotient.mk y)
  rw [← L.iCycles_injective n ((L.iCycles_toCycles _ _ _).trans hd)]
  exact L.homologyπ_toCycles _ _ _

/-- Every functional on the homology of `K` comes from the homology of `L` when `E` is
injective. -/
theorem pairing_surjective [Module.Injective k E] (n : ι) :
    Function.Surjective (D.pairing n) := by
  intro θ
  obtain ⟨φ, hφ⟩ := Module.Injective.out (R := k) (Q := E) (K.iCycles n).hom
    (K.iCycles_injective n) (θ ∘ₗ (K.homologyπ n).hom)
  have hd (j : ι) : L.d n j ((D.equiv n).symm φ) = 0 := by
    refine (D.equiv j).injective ((D.equiv_d _ _ _).trans (LinearMap.ext fun y => ?_))
    rw [LinearEquiv.apply_symm_apply, map_zero]
    change φ (K.d j n y) = 0
    rw [← K.iCycles_toCycles]
    refine (hφ _).trans ?_
    exact (congrArg θ (K.homologyπ_toCycles j n y)).trans (map_zero θ)
  obtain ⟨x, hx⟩ := L.exists_iCycles_eq n _ rfl _ (hd _)
  refine ⟨L.homologyπ n x, LinearMap.ext fun z => ?_⟩
  obtain ⟨z, rfl⟩ := K.homologyπ_surjective n z
  rw [D.pairing_π, hx, LinearEquiv.apply_symm_apply]
  exact hφ z

theorem pairing_bijective [Module.Injective k E] (n : ι) : Function.Bijective (D.pairing n) :=
  ⟨D.pairing_injective n, D.pairing_surjective n⟩

end DualData

end HomologicalComplex

namespace groupCohomology

open Finsupp HomologicalComplex

variable {k G : Type u} [CommRing k] [Group G] (A : Rep k G) (E : Type u) [AddCommGroup E]
  [Module k E]

/-- The representation of `G` on `Hom(A, E)`, by `g f = f ∘ g⁻¹`. -/
noncomputable abbrev dualRep : Rep k G := (Rep.ihom A).obj (Rep.trivial k G E)

/-- Cochains with values in `Hom(A, E)` are the functionals on chains with values in `A`. -/
noncomputable def cochainsDualData : DualData (groupHomology.inhomogeneousChains A)
    (inhomogeneousCochains (dualRep A E)) E where
  equiv n := Finsupp.lsum (M := A) (N := E) (α := Fin n → G) k
  equiv_d i j f := by
    by_cases hij : i + 1 = j
    · subst hij
      refine Finsupp.lhom_ext fun g a => ?_
      rw [inhomogeneousCochains.d_def, groupHomology.inhomogeneousChains.d_def]
      refine (Finsupp.lsum_single k _ g a).trans ?_
      refine Eq.trans ?_ (congrArg (Finsupp.lsum (M := A) (N := E) k f)
        (groupHomology.inhomogeneousChains.d_single i g a)).symm
      rw [map_add, map_sum, Finsupp.lsum_single]
      simp only [map_smul, Finsupp.lsum_single]
      refine (LinearMap.add_apply _ _ a).trans (congrArg₂ (· + ·) rfl ?_)
      exact LinearMap.sum_apply _ _ a
    · rw [HomologicalComplex.shape _ _ _ hij, HomologicalComplex.shape _ _ _ hij]
      simp

/-- Evaluation of cohomology classes on homology classes. -/
noncomputable def dualPairing (n : ℕ) :
    groupCohomology (dualRep A E) n →ₗ[k] groupHomology A n →ₗ[k] E :=
  (cochainsDualData A E).pairing n

theorem dualPairing_π (n : ℕ) (x : cocycles (dualRep A E) n) (z : groupHomology.cycles A n) :
    dualPairing A E n (π _ n x) (groupHomology.π A n z) =
      Finsupp.lsum (M := A) (N := E) k (iCocycles _ n x) (groupHomology.iCycles A n z) :=
  (cochainsDualData A E).pairing_π n x z

/-- Group cohomology with coefficients in `Hom(A, E)` is the module of functionals on group
homology with coefficients in `A`, for an injective module `E` over any commutative ring. -/
noncomputable def dualEquiv [Module.Injective k E] (n : ℕ) :
    groupCohomology (dualRep A E) n ≃ₗ[k] (groupHomology A n →ₗ[k] E) :=
  LinearEquiv.ofBijective (dualPairing A E n) ((cochainsDualData A E).pairing_bijective n)

/-- Over a semisimple ring, in particular over a field, no condition on `E` is needed. -/
noncomputable def dualEquivOfIsSemisimpleRing [IsSemisimpleRing k] (n : ℕ) :
    groupCohomology (dualRep A E) n ≃ₗ[k] (groupHomology A n →ₗ[k] E) :=
  haveI := Module.injective_of_isSemisimpleRing k E
  dualEquiv A E n

section Naturality

variable {H : Type u} [Group H] {A} {B : Rep k H} (f : G →* H) (φ : A ⟶ (Action.res _ f).obj B)

/-- The transpose `Hom(B, E) → Hom(A, E)` of a map `A → B` over a homomorphism `G → H`. -/
noncomputable def dualRepMap : (Action.res _ f).obj (dualRep B E) ⟶ dualRep A E where
  hom := ModuleCat.ofHom (LinearMap.lcomp k E φ.hom.hom)
  comm g := by
    refine ModuleCat.hom_ext (LinearMap.ext fun x => LinearMap.ext fun a => ?_)
    exact (congrArg (fun b => (show B →ₗ[k] E from x) b) ((Rep.hom_comm_apply φ g⁻¹ a).trans
      (congrArg (fun h => B.ρ h (φ.hom a)) (map_inv f g)))).symm

/-- Evaluation is natural: pulling back a cohomology class is the transpose of pushing forward a
homology class. -/
theorem dualPairing_map (n : ℕ) (x : groupCohomology (dualRep B E) n) (z : groupHomology A n) :
    dualPairing A E n (map f (dualRepMap E f φ) n x) z =
      dualPairing B E n x (groupHomology.map f φ n z) := by
  obtain ⟨x, rfl⟩ := homologyπ_surjective _ n x
  obtain ⟨z, rfl⟩ := homologyπ_surjective _ n z
  have h₁ : map f (dualRepMap E f φ) n (π _ n x) = π _ n (cocyclesMap f (dualRepMap E f φ) n x) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (π_map f (dualRepMap E f φ) n)) x
  have h₂ : groupHomology.map f φ n (groupHomology.π _ n z) =
      groupHomology.π _ n (groupHomology.cyclesMap f φ n z) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (groupHomology.π_map f φ n)) z
  have h₃ : iCocycles _ n (cocyclesMap f (dualRepMap E f φ) n x) =
      (cochainsMap f (dualRepMap E f φ)).f n (iCocycles _ n x) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.cyclesMap_i (cochainsMap f (dualRepMap E f φ)) n)) x
  have h₄ : groupHomology.iCycles _ n (groupHomology.cyclesMap f φ n z) =
      (groupHomology.chainsMap f φ).f n (groupHomology.iCycles _ n z) :=
    LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      (HomologicalComplex.cyclesMap_i (groupHomology.chainsMap f φ) n)) z
  refine (congrArg (fun y => dualPairing A E n y _) h₁).trans ?_
  refine Eq.trans ?_ (congrArg (dualPairing B E n _) h₂).symm
  refine (dualPairing_π A E n _ z).trans (Eq.trans ?_ (dualPairing_π B E n x _).symm)
  rw [h₃, h₄]
  generalize groupHomology.iCycles _ n z = c
  generalize iCocycles _ n x = y
  have h : Finsupp.lsum (M := A) (N := E) k ((cochainsMap f (dualRepMap E f φ)).f n y) =
      Finsupp.lsum (M := B) (N := E) k y ∘ₗ ((groupHomology.chainsMap f φ).f n).hom := by
    refine Finsupp.lhom_ext fun g a => ?_
    refine (Finsupp.lsum_single k _ g a).trans ?_
    refine Eq.trans ?_ (congrArg (Finsupp.lsum (M := B) (N := E) k y)
      (groupHomology.chainsMap_f_single f φ n g a)).symm
    rw [Finsupp.lsum_single]
    rfl
  exact LinearMap.congr_fun h c

end Naturality

section Trivial

variable (G)

/-- The trivial representation on `E` is `Hom(k, E)` with the action through the trivial
representation on `k`. -/
noncomputable def trivialIsoDualRep : Rep.trivial k G E ≅ dualRep (Rep.trivial k G k) E :=
  Action.mkIso (LinearMap.ringLmapEquivSelf k k E).symm.toModuleIso fun g => by
    refine ModuleCat.hom_ext (LinearMap.ext fun x => LinearMap.ext fun a => ?_)
    rfl

/-- Cohomology with trivial coefficients in an injective module `E` is the module of functionals
on homology with coefficients in `k`. -/
noncomputable def trivialEquiv [Module.Injective k E] (n : ℕ) :
    groupCohomology (Rep.trivial k G E) n ≃ₗ[k] (groupHomology (Rep.trivial k G k) n →ₗ[k] E) :=
  ((functor k G n).mapIso (trivialIsoDualRep G E)).toLinearEquiv.trans (dualEquiv _ E n)

theorem trivialEquiv_apply [Module.Injective k E] (n : ℕ)
    (x : groupCohomology (Rep.trivial k G E) n) :
    trivialEquiv G E n x =
      dualPairing _ E n (map (MonoidHom.id G) (trivialIsoDualRep G E).hom n x) := rfl

variable {G} {H : Type u} [Group H] (f : G →* H)

/-- For trivial coefficients, restriction along `f : G → H` in cohomology is the transpose of the
map induced by `f` in homology. -/
theorem trivialEquiv_map [Module.Injective k E] (n : ℕ)
    (x : groupCohomology (Rep.trivial k H E) n) (z : groupHomology (Rep.trivial k G k) n) :
    trivialEquiv G E n (map (A := Rep.trivial k H E) (B := Rep.trivial k G E) f (𝟙 _) n x) z =
      trivialEquiv H E n x (groupHomology.map (A := Rep.trivial k G k) (B := Rep.trivial k H k)
        f (𝟙 _) n z) := by
  rw [trivialEquiv_apply, trivialEquiv_apply]
  refine Eq.trans (congrArg (fun y => dualPairing _ E n y z) ?_) (dualPairing_map E f _ n _ z)
  have h₁ := map_comp f (MonoidHom.id G) (A := Rep.trivial k H E) (B := Rep.trivial k G E)
    (𝟙 _) (trivialIsoDualRep G E).hom n
  have h₂ := map_comp (MonoidHom.id H) f (A := Rep.trivial k H E)
    (trivialIsoDualRep H E).hom (dualRepMap (A := Rep.trivial k G k) (B := Rep.trivial k H k)
      E f (𝟙 _)) n
  exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (h₁.symm.trans h₂)) x

end Trivial

end groupCohomology
