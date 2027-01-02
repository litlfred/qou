import MathlibExt.GroupCohomologyResolution
import MathlibExt.GroupCohomologyDuality

/-!
# Explicit cocycles from a resolution with a contraction

An acyclic resolution of a representation computes group cohomology. When the underlying complex of modules
has a contraction with square zero, the cocycle of an invariant element is written down explicitly.

* `groupCohomology.exists_augmentedResolutionIso`: the isomorphism of the cohomology of the invariants with the group
  cohomology of the resolved module, with the cocycle of each invariant cycle.
-/

set_option autoImplicit false

open CategoryTheory CategoryTheory.Limits

universe u

namespace groupCohomology

open HomologicalComplex

variable {k G : Type u} [CommRing k] [Group G]

/-- A contraction of the underlying complex of modules, with square zero. -/
structure Contraction (C : CochainComplex (Rep k G) ℕ) where
  /-- The operators. -/
  op (i : ℕ) : C.X (i + 1) →ₗ[k] C.X i
  d_op (i : ℕ) (z : C.X (i + 1)) : (C.d (i + 1) (i + 2)).hom z = 0 → (C.d i (i + 1)).hom (op i z) = z
  op_op (i : ℕ) (z : C.X (i + 2)) : op i (op (i + 1) z) = 0

namespace Contraction

variable {C : CochainComplex (Rep k G) ℕ} (h : Contraction C) {M : Type u} [AddCommGroup M] [Module k M]

/-- The value `λ g₁ h g₂ h ⋯ g_j h c`. -/
noncomputable def path {n : ℕ} (c : C.X n) : ∀ (j i : ℕ) (_ : i + j = n) (_ : C.X i →ₗ[k] M) (_ : Fin j → G), M
  | 0, i, hi, l, _ => l ((eqToHom (congrArg C.X (hi.symm : n = i))).hom c)
  | j + 1, i, hi, l, g => path c j (i + 1) (by omega) (l ∘ₗ (C.X i).ρ (g 0) ∘ₗ h.op i) (Fin.tail g)

/-- The values of a cochain are given by `path`. -/
def Good {n : ℕ} (c : C.X n) (j i : ℕ) (hi : i + j = n) (x : (Fin j → G) → C.cycles i) : Prop :=
  ∀ l : C.X i →ₗ[k] M, l ∘ₗ h.op i = 0 → ∀ g, l ((C.iCycles i).hom (x g)) = h.path c j i hi l g

theorem exists_δ (hC : ∀ n, C.ExactAt (n + 1)) {n : ℕ} (c : C.X n) {j i : ℕ} (hi : i + 1 + j = n)
    (x : cocycles (C.cycles (i + 1)) j) (hx : h.Good (M := M) c j (i + 1) hi (iCocycles _ j x)) :
    ∃ x' : cocycles (C.cycles i) (j + 1), h.Good (M := M) c (j + 1) i (by omega) (iCocycles _ (j + 1) x') ∧
      (δ (CohomologicalFunctor.cyclesSequence_shortExact hC i) j (j + 1) rfl).hom (π _ j x) = π _ (j + 1) x' := by
  have hS := CohomologicalFunctor.cyclesSequence_shortExact hC i
  have hinj (i : ℕ) : Function.Injective (C.iCycles i).hom := (Rep.mono_iff_injective _).1 inferInstance
  have hcyc (i : ℕ) (z : C.cycles (i + 1)) : (C.d (i + 1) (i + 2)).hom ((C.iCycles (i + 1)).hom z) = 0 :=
    congrArg (fun F => F.hom z) (C.iCycles_d (i + 1) (i + 2))
  have hto (y : C.X i) : (C.iCycles (i + 1)).hom ((C.toCycles i (i + 1)).hom y) = (C.d i (i + 1)).hom y :=
    congrArg (fun F => F.hom y) (C.toCycles_i i (i + 1))
  let y : (Fin j → G) → C.X i := fun g => h.op i ((C.iCycles (i + 1)).hom (iCocycles _ j x g))
  have hy : (cochainsMap (MonoidHom.id G) (C.toCycles i (i + 1))).f j y = iCocycles _ j x := by
    refine funext fun g => hinj _ ?_
    exact (hto _).trans (h.d_op i _ (hcyc i _))
  have hz : (inhomogeneousCochains (C.cycles (i + 1))).d j (j + 1) (iCocycles _ j x) = 0 := d_iCycles _ _ _ x
  have hd : (cochainsMap (MonoidHom.id G) (C.toCycles i (i + 1))).f (j + 1)
      ((inhomogeneousCochains (C.X i)).d j (j + 1) y) = 0 := by
    have e := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
      ((cochainsMap (MonoidHom.id G) (C.toCycles i (i + 1))).comm j (j + 1))) y
    exact e.symm.trans ((congrArg _ hy).trans hz)
  have hex (g : Fin (j + 1) → G) : ∃ a : C.cycles i,
      (C.iCycles i).hom a = (inhomogeneousCochains (C.X i)).d j (j + 1) y g :=
    (Rep.exact_iff _).1 hS.exact _ (congrFun hd g)
  choose x' hx' using hex
  have e := δ_apply hS rfl (iCocycles _ j x) hz y hy x' (funext hx')
  refine ⟨_, ?_, Eq.trans (congrArg (δ hS j (j + 1) rfl).hom (congrArg (π _ j) ?_)) e⟩
  · intro l hl g
    have e₁ : iCocycles (C.cycles i) (j + 1) (cocyclesMkOfCompEqD hS (funext hx')) = x' := iCocycles_mk _ _
    rw [e₁, hx', inhomogeneousCochains.d_def]
    refine (congrArg l (inhomogeneousCochains.d_hom_apply (C.X i) j y g)).trans ?_
    rw [map_add, map_sum]
    have h₀ (a) : l (h.op i a) = 0 := LinearMap.congr_fun hl a
    rw [Finset.sum_eq_zero fun s _ => by rw [map_smul, h₀, smul_zero], add_zero]
    refine hx (l ∘ₗ (C.X i).ρ (g 0) ∘ₗ h.op i) (LinearMap.ext fun a => ?_) (Fin.tail g)
    change l ((C.X i).ρ (g 0) (h.op i (h.op (i + 1) a))) = 0
    rw [h.op_op, map_zero, map_zero]
  · exact (iCycles_injective _ _ (iCocycles_mk _ _)).symm

theorem exists_shift (hC : ∀ n, C.ExactAt (n + 1)) {n : ℕ} (c : C.X n) : ∀ (i j m : ℕ) (hm : j + 1 + i = m) (hn : i + (j + 1) = n)
    (x : cocycles (C.cycles i) (j + 1)) (_ : h.Good (M := M) c (j + 1) i hn (iCocycles _ _ x)),
    ∃ x' : cocycles (C.cycles 0) m, h.Good (M := M) c m 0 (by omega) (iCocycles _ m x') ∧
      ((cohomologicalFunctor k G).shift hC i j m hm).hom (π _ (j + 1) x) = π _ m x'
  | 0, j, m, hm, hn, x, hx => by
    obtain rfl : j + 1 = m := hm
    exact ⟨x, hx, rfl⟩
  | i + 1, j, m, hm, hn, x, hx => by
    obtain ⟨y, hy, e⟩ := h.exists_δ hC c hn x hx
    obtain ⟨x', hx', e'⟩ := exists_shift hC c i (j + 1) m (by omega) (by omega) y hy
    exact ⟨x', hx', (congrArg ((cohomologicalFunctor k G).shift hC i (j + 1) m (by omega)).hom e).trans e'⟩

theorem exists_cyclesClass (hC : ∀ n, C.ExactAt (n + 1)) (n : ℕ) (c : C.X n) (x : cocycles (C.cycles n) 0)
    (hx : ∀ g, (C.iCycles n).hom (iCocycles _ 0 x g) = c) :
    ∃ x' : cocycles (C.cycles 0) n, h.Good (M := M) c n 0 (by omega) (iCocycles _ n x') ∧
      ((cohomologicalFunctor k G).cyclesClass hC n).hom (π _ 0 x) = π _ n x' := by
  have hx₀ : h.Good (M := M) c 0 n rfl (iCocycles _ 0 x) := fun l _ g => congrArg l (hx g)
  cases n with
  | zero => exact ⟨x, hx₀, rfl⟩
  | succ n =>
    obtain ⟨y, hy, e⟩ := h.exists_δ hC c rfl x hx₀
    obtain ⟨x', hx', e'⟩ := h.exists_shift hC c n 0 (n + 1) (by omega) (by omega) y hy
    exact ⟨x', hx', (congrArg ((cohomologicalFunctor k G).shift hC n 0 (n + 1) _).hom e).trans e'⟩

end Contraction

/-- The class of an invariant closed element under the comparison with an acyclic resolution. -/
theorem exists_resolutionIso {C : CochainComplex (Rep k G) ℕ} (hC : ∀ n, C.ExactAt (n + 1))
    (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1))) (n : ℕ) (w : (invariantsComplex C).cycles n) :
    ∃ x : cocycles (C.cycles n) 0, (∀ g, (C.iCycles n).hom (iCocycles _ 0 x g) = ((invariantsComplex C).iCycles n w).1) ∧
      (resolutionIso hC hG n).hom ((invariantsComplex C).homologyπ n w) =
        ((cohomologicalFunctor k G).cyclesClass hC n).hom (π _ 0 x) := by
  have hinj : Function.Injective (C.iCycles n).hom := (Rep.mono_iff_injective _).1 inferInstance
  let a := (invariantsComplex C).iCycles n w
  have ha : (C.d n (n + 1)).hom a.1 = 0 := congrArg Subtype.val (d_iCycles (invariantsComplex C) n (n + 1) w)
  have hex : ∃ z : C.cycles n, (C.iCycles n).hom z = a.1 := by
    let S := ShortComplex.mk (C.iCycles n) (C.d n (n + 1)) (C.iCycles_d n (n + 1))
    have hS : S.Exact := S.exact_of_f_is_kernel (C.cyclesIsKernel n (n + 1) (by simp))
    exact (Rep.exact_iff S).1 hS a.1 ha
  obtain ⟨z, hz⟩ := hex
  have hz' (g : G) : (C.cycles n).ρ g z = z := hinj ((Rep.hom_comm_apply (C.iCycles n) g z).trans (by
    rw [hz]; exact a.2 g))
  let x := (cocyclesIso₀ (C.cycles n)).inv ⟨z, hz'⟩
  have e₀ : (H0Iso (C.cycles n)).hom (π _ 0 x) = ⟨z, hz'⟩ :=
    (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (π_comp_H0Iso_hom (C.cycles n))) x).trans
      (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (cocyclesIso₀ (C.cycles n)).inv_hom_id) _)
  refine ⟨x, fun g => ?_, ?_⟩
  · refine Eq.trans (congrArg _ ?_) hz
    exact congrFun (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (cocyclesIso₀_inv_comp_iCocycles (C.cycles n))) ⟨z, hz'⟩) g
  · let F := cohomologicalFunctor k G
    let φ := ((NatIso.mapHomologicalComplex (functorZeroIso k G) (ComplexShape.up ℕ)).app C).inv
    have e₁ : (F.cyclesToHomology C n).hom (π _ 0 x) = (homologyMap φ n).hom ((invariantsComplex C).homologyπ n w) := by
      refine Eq.trans ?_ (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (homologyπ_naturality φ n)) w).symm
      refine congrArg ((F.mapComplex C).homologyπ n) (iCycles_injective _ n ?_)
      refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom ((F.mapComplex C).liftCycles_i _ _ _ _)) (π _ 0 x)).trans ?_
      refine Eq.trans ?_ (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (cyclesMap_i φ n)) w).symm
      refine (H0Iso (C.X n)).toLinearEquiv.injective ?_
      refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (map_id_comp_H0Iso_hom (C.iCycles n))) (π _ 0 x)).trans ?_
      refine Eq.trans ?_ (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (H0Iso (C.X n)).inv_hom_id) a).symm
      exact (congrArg ((Rep.invariantsFunctor k G).map (C.iCycles n)).hom e₀).trans (Subtype.ext hz)
    refine Eq.trans (congrArg (F.resolutionIso hC hG n).hom e₁.symm) ?_
    exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (F.cyclesToHomology_resolutionIso hC hG n)) (π _ 0 x)

/-- **The class of an invariant closed element of an augmented acyclic resolution is given by an explicit cocycle.** -/
theorem exists_augmentedResolutionIso {C : CochainComplex (Rep k G) ℕ} {M : Type u} [AddCommGroup M] [Module k M]
    {B : Rep k G} (ε : B ⟶ C.X 0) (hC : ∀ n, C.ExactAt (n + 1))
    (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1))) (hε : Function.Injective ε.hom)
    (w : ε ≫ C.d 0 1 = 0) (hw : ∀ x : C.X 0, (C.d 0 1).hom x = 0 → ∃ b : B, ε.hom b = x)
    (h : Contraction C) (e : C.X 0 →ₗ[k] M) (he : e ∘ₗ h.op 0 = 0) (n : ℕ) (c : (invariantsComplex C).cycles n) :
    ∃ x : cocycles B n, (∀ g, e (ε.hom (iCocycles _ n x g)) =
        h.path ((invariantsComplex C).iCycles n c).1 n 0 (by omega) e g) ∧
      (augmentedResolutionIso ε hC hG hε w hw n).hom ((invariantsComplex C).homologyπ n c) = π _ n x := by
  obtain ⟨x, hx, e₁⟩ := exists_resolutionIso hC hG n c
  obtain ⟨x', hx', e₂⟩ := h.exists_cyclesClass (M := M) hC n _ x hx
  let I := (cyclesZeroIso ε hε w hw).inv
  refine ⟨cocyclesMap (MonoidHom.id G) I n x', fun g => ?_, ?_⟩
  · refine Eq.trans (congrArg e ?_) (hx' e he g)
    have e₃ : iCocycles _ n (cocyclesMap (MonoidHom.id G) I n x') g = I.hom (iCocycles _ n x' g) :=
      congrFun (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
        (cyclesMap_i (cochainsMap (MonoidHom.id G) I) n)) x') g
    rw [e₃]
    have e₄ : I ≫ ε = C.iCycles 0 := by
      have e₅ : (cyclesZeroIso ε hε w hw).hom ≫ C.iCycles 0 = ε :=
        IsLimit.conePointUniqueUpToIso_hom_comp _ _ WalkingParallelPair.zero
      rw [Iso.inv_comp_eq, e₅]
    exact congrArg (fun F => F.hom (iCocycles _ n x' g)) e₄
  · refine (congrArg ((functor k G n).map I).hom (e₁.trans e₂)).trans ?_
    exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (π_map (MonoidHom.id G) I n)) x'

end groupCohomology
