import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.Algebra.Homology.HomologySequenceLemmas
import Mathlib.CategoryTheory.Abelian.Exact

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Acyclic resolutions compute cohomological functors

A cohomological functor between abelian categories is a sequence of additive functors
`T⁰, T¹, …`, with `T⁰` left exact, and natural long exact sequences.  Let `C` be a cochain complex
that is exact in positive degrees, whose terms are acyclic: `T^i(C^j) = 0` for `i > 0`.  Then
`T^n(Z)` is the cohomology in degree `n` of the complex `T⁰(C)`, where `Z` is the kernel of
`C⁰ → C¹`.

* `CohomologicalFunctor`: cohomological functors.
* `CohomologicalFunctor.shift`: dimension shifting along the cycles of `C`.
* `CohomologicalFunctor.resolutionIso`: the comparison isomorphism.
-/

open CategoryTheory CategoryTheory.Limits

universe v₁ v₂ u₁ u₂

/-- A cohomological functor (δ-functor) in degrees `0, 1, 2, …`, left exact in degree `0`. -/
structure CohomologicalFunctor (𝒜 : Type u₁) (ℬ : Type u₂) [Category.{v₁} 𝒜] [Category.{v₂} ℬ]
    [Abelian 𝒜] [Abelian ℬ] where
  /-- The functor in degree `n`. -/
  T : ℕ → 𝒜 ⥤ ℬ
  /-- Every degree is additive. -/
  additive (n : ℕ) : (T n).Additive
  /-- The connecting homomorphism of a short exact sequence. -/
  δ {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j) :
    (T i).obj S.X₃ ⟶ (T j).obj S.X₁
  mono_map {S : ShortComplex 𝒜} (hS : S.ShortExact) : Mono ((T 0).map S.f)
  exact₂ {S : ShortComplex 𝒜} (hS : S.ShortExact) (i : ℕ) : (S.map (T i)).Exact
  map_δ {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j) :
    (T i).map S.g ≫ δ hS i j hij = 0
  exact₃ {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j) :
    (ShortComplex.mk _ _ (map_δ hS i j hij)).Exact
  δ_map {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j) :
    δ hS i j hij ≫ (T j).map S.f = 0
  exact₁ {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j) :
    (ShortComplex.mk _ _ (δ_map hS i j hij)).Exact
  δ_naturality {S S' : ShortComplex 𝒜} (φ : S ⟶ S') (hS : S.ShortExact) (hS' : S'.ShortExact)
    (i j : ℕ) (hij : i + 1 = j) :
    δ hS i j hij ≫ (T j).map φ.τ₁ = (T i).map φ.τ₃ ≫ δ hS' i j hij

namespace CohomologicalFunctor

attribute [instance] CohomologicalFunctor.additive

variable {𝒜 : Type u₁} {ℬ : Type u₂} [Category.{v₁} 𝒜] [Category.{v₂} ℬ] [Abelian 𝒜] [Abelian ℬ]
  (F : CohomologicalFunctor 𝒜 ℬ)

theorem epi_δ {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j)
    (h : IsZero ((F.T j).obj S.X₂)) : Epi (F.δ hS i j hij) :=
  (F.exact₁ hS i j hij).epi_f (h.eq_of_tgt _ _)

theorem mono_δ {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j)
    (h : IsZero ((F.T i).obj S.X₂)) : Mono (F.δ hS i j hij) :=
  (F.exact₃ hS i j hij).mono_g (h.eq_of_src _ _)

/-- `T⁰` turns the kernel of a morphism into a kernel. -/
theorem exists_lift {S : ShortComplex 𝒜} (hS : S.ShortExact) {W : ℬ}
    (f : W ⟶ (F.T 0).obj S.X₂) (hf : f ≫ (F.T 0).map S.g = 0) :
    ∃ l : W ⟶ (F.T 0).obj S.X₁, l ≫ (F.T 0).map S.f = f := by
  haveI := F.mono_map hS
  haveI : Mono (S.map (F.T 0)).f := F.mono_map hS
  exact ⟨(F.exact₂ hS 0).lift f hf, (F.exact₂ hS 0).lift_f f hf⟩

section Resolution

variable (C : CochainComplex 𝒜 ℕ)

/-- The sequence `0 → Zⁿ → Cⁿ → Zⁿ⁺¹ → 0` of cycles of a complex. -/
noncomputable abbrev cyclesSequence (n : ℕ) : ShortComplex 𝒜 :=
  ShortComplex.mk (C.iCycles n) (C.toCycles n (n + 1))
    (by rw [← cancel_mono (C.iCycles (n + 1)), Category.assoc, C.toCycles_i, C.iCycles_d,
      zero_comp])

variable {C}

theorem cyclesSequence_shortExact (hC : ∀ n, C.ExactAt (n + 1)) (n : ℕ) :
    (cyclesSequence C n).ShortExact where
  exact := by
    refine ShortComplex.exact_of_f_is_kernel _ (KernelFork.IsLimit.ofι' _ _ fun {W} f hf => ?_)
    have h : f ≫ C.d n (n + 1) = 0 := by
      rw [← C.toCycles_i n (n + 1), reassoc_of% hf, zero_comp]
    exact ⟨C.liftCycles f (n + 1) (by simp) h, C.liftCycles_i _ _ _ _⟩
  mono_f := by dsimp; infer_instance
  epi_g := by
    have h := ((C.exactAt_iff' n (n + 1) (n + 2) (by simp) (by simp)).1 (hC n)).epi_toCycles
    have h' : C.toCycles n (n + 1) = (C.sc' n (n + 1) (n + 2)).toCycles ≫
        (C.cyclesIsoSc' n (n + 1) (n + 2) (by simp) (by simp)).inv := by
      rw [← cancel_mono (C.iCycles (n + 1))]
      simp
    dsimp
    rw [h']
    infer_instance

variable (hC : ∀ n, C.ExactAt (n + 1)) (hT : ∀ i j, IsZero ((F.T (i + 1)).obj (C.X j)))

include hT in
theorem isIso_δ_cycles (n i : ℕ) :
    IsIso (F.δ (cyclesSequence_shortExact hC n) (i + 1) (i + 2) rfl) :=
  haveI := F.mono_δ (cyclesSequence_shortExact hC n) (i + 1) (i + 2) rfl (hT i n)
  haveI := F.epi_δ (cyclesSequence_shortExact hC n) (i + 1) (i + 2) rfl (hT (i + 1) n)
  isIso_of_mono_of_epi _

/-- Dimension shifting: the composite of the connecting maps
`T^{i+1}(Zⁿ) → T^{i+2}(Zⁿ⁻¹) → … → T^{i+1+n}(Z⁰)`. -/
noncomputable def shift : ∀ (n i m : ℕ), i + 1 + n = m →
    ((F.T (i + 1)).obj (C.cycles n) ⟶ (F.T m).obj (C.cycles 0))
  | 0, _, _, h => eqToHom (by rw [← h, Nat.add_zero])
  | n + 1, i, m, h => F.δ (cyclesSequence_shortExact hC n) (i + 1) (i + 2) rfl ≫
      shift n (i + 1) m (by omega)

theorem zero_add_one_add (n : ℕ) : 0 + 1 + n = n + 1 := by omega

include hT in
theorem isIso_shift : ∀ (n i m : ℕ) (h : i + 1 + n = m), IsIso (F.shift hC n i m h)
  | 0, _, _, _ => by unfold shift; infer_instance
  | n + 1, i, m, h => by
    haveI := F.isIso_δ_cycles hC hT n i
    haveI := isIso_shift n (i + 1) m (by omega)
    unfold shift
    infer_instance

/-- The complex `T⁰(C)`. -/
noncomputable abbrev mapComplex (C : CochainComplex 𝒜 ℕ) : CochainComplex ℬ ℕ :=
  ((F.T 0).mapHomologicalComplex _).obj C

/-- `T⁰(Zⁿ)` is the kernel of the differential of `T⁰(C)` in degree `n`. -/
noncomputable def isKernelMapCycles (n : ℕ) (w : (F.T 0).map (C.iCycles n) ≫
      (F.mapComplex C).d n (n + 1) = 0) :
    IsLimit (KernelFork.ofι (f := (F.mapComplex C).d n (n + 1)) ((F.T 0).map (C.iCycles n)) w) :=
  haveI : Mono ((F.T 0).map (C.iCycles n)) := F.mono_map (cyclesSequence_shortExact hC n)
  KernelFork.IsLimit.ofι' _ _ fun {W} f hf => by
    have h : f ≫ (F.T 0).map (C.toCycles n (n + 1)) = 0 := by
      haveI : Mono ((F.T 0).map (C.iCycles (n + 1))) :=
        F.mono_map (cyclesSequence_shortExact hC (n + 1))
      rw [← cancel_mono ((F.T 0).map (C.iCycles (n + 1))), Category.assoc, ← Functor.map_comp,
        C.toCycles_i, zero_comp]
      exact hf
    exact ⟨(F.exists_lift (cyclesSequence_shortExact hC n) f h).choose,
      (F.exists_lift (cyclesSequence_shortExact hC n) f h).choose_spec⟩

theorem map_iCycles_d (n m : ℕ) : (F.T 0).map (C.iCycles n) ≫ (F.mapComplex C).d n m = 0 := by
  refine ((F.T 0).map_comp _ _).symm.trans ?_
  rw [C.iCycles_d, Functor.map_zero]

theorem lift_zero_eq (w : (F.T 0).map (C.iCycles 0) ≫ (F.mapComplex C).d 0 1 = 0)
    (w' : (F.mapComplex C).d 0 0 ≫ (F.mapComplex C).d 0 1 = 0) :
    (F.isKernelMapCycles hC 0 w).lift (KernelFork.ofι ((F.mapComplex C).d 0 0) w') = 0 := by
  haveI : Mono ((F.T 0).map (C.iCycles 0)) := F.mono_map (cyclesSequence_shortExact hC 0)
  rw [← cancel_mono ((F.T 0).map (C.iCycles 0)), zero_comp]
  refine (Fork.IsLimit.lift_ι (F.isKernelMapCycles hC 0 w)).trans ?_
  exact (F.mapComplex C).shape 0 0 (by simp)

/-- The cohomology of `T⁰(C)` in degree `0`. -/
noncomputable def leftHomologyDataZero : ((F.mapComplex C).sc' 0 0 1).LeftHomologyData where
  K := (F.T 0).obj (C.cycles 0)
  H := (F.T 0).obj (C.cycles 0)
  i := (F.T 0).map (C.iCycles 0)
  π := 𝟙 _
  wi := F.map_iCycles_d 0 1
  hi := F.isKernelMapCycles hC 0 (F.map_iCycles_d 0 1)
  wπ := (Category.comp_id _).trans (F.lift_zero_eq hC _ _)
  hπ := CokernelCofork.IsColimit.ofId _ (F.lift_zero_eq hC _ _)

theorem lift_eq_map_toCycles (n : ℕ) (w : (F.T 0).map (C.iCycles (n + 1)) ≫
      (F.mapComplex C).d (n + 1) (n + 2) = 0)
    (w' : (F.mapComplex C).d n (n + 1) ≫ (F.mapComplex C).d (n + 1) (n + 2) = 0) :
    (F.isKernelMapCycles hC (n + 1) w).lift (KernelFork.ofι ((F.mapComplex C).d n (n + 1)) w') =
      (F.T 0).map (C.toCycles n (n + 1)) := by
  haveI : Mono ((F.T 0).map (C.iCycles (n + 1))) :=
    F.mono_map (cyclesSequence_shortExact hC (n + 1))
  rw [← cancel_mono ((F.T 0).map (C.iCycles (n + 1)))]
  refine (Fork.IsLimit.lift_ι (F.isKernelMapCycles hC (n + 1) w)).trans ?_
  rw [← Functor.map_comp, C.toCycles_i]
  rfl

/-- The cohomology of `T⁰(C)` in degree `n + 1` is `T¹(Zⁿ)`. -/
noncomputable def leftHomologyDataSucc (n : ℕ) :
    ((F.mapComplex C).sc' n (n + 1) (n + 2)).LeftHomologyData where
  K := (F.T 0).obj (C.cycles (n + 1))
  H := (F.T 1).obj (C.cycles n)
  i := (F.T 0).map (C.iCycles (n + 1))
  π := F.δ (cyclesSequence_shortExact hC n) 0 1 rfl
  wi := F.map_iCycles_d (n + 1) (n + 2)
  hi := F.isKernelMapCycles hC (n + 1) (F.map_iCycles_d (n + 1) (n + 2))
  wπ := by
    refine (congrArg (· ≫ _) (F.lift_eq_map_toCycles hC n _ _)).trans ?_
    exact F.map_δ (cyclesSequence_shortExact hC n) 0 1 rfl
  hπ :=
    haveI := F.epi_δ (cyclesSequence_shortExact hC n) 0 1 rfl (hT 0 n)
    CokernelCofork.IsColimit.ofπ' _ _ fun {W} g hg => by
      have h : (F.T 0).map (C.toCycles n (n + 1)) ≫ g = 0 :=
        (congrArg (· ≫ g) (F.lift_eq_map_toCycles hC n _ _)).symm.trans hg
      haveI : Epi (ShortComplex.mk _ _ (F.map_δ (cyclesSequence_shortExact hC n) 0 1 rfl)).g :=
        this
      exact ⟨(F.exact₃ (cyclesSequence_shortExact hC n) 0 1 rfl).desc g h,
        (F.exact₃ (cyclesSequence_shortExact hC n) 0 1 rfl).g_desc g h⟩

/-- An acyclic resolution computes a cohomological functor: if `C` is exact in positive degrees
and its terms are acyclic, then the cohomology of `T⁰(C)` in degree `n` is `Tⁿ(Z)`, for `Z` the
kernel of `C⁰ → C¹`. -/
noncomputable def resolutionIso :
    ∀ n : ℕ, (F.mapComplex C).homology n ≅ (F.T n).obj (C.cycles 0)
  | 0 => (F.mapComplex C).homologyIsoSc' 0 0 1 (by simp) (by simp) ≪≫
      (F.leftHomologyDataZero hC).homologyIso
  | n + 1 => (F.mapComplex C).homologyIsoSc' n (n + 1) (n + 2) (by simp) (by simp) ≪≫
      (F.leftHomologyDataSucc hC hT n).homologyIso ≪≫
      @asIso _ _ _ _ (F.shift hC n 0 (n + 1) (zero_add_one_add n))
        (F.isIso_shift hC hT n 0 (n + 1) (zero_add_one_add n))

/-- The class in `Tⁿ(Z⁰)` of an element of `T⁰(Zⁿ)`, by iterated connecting maps. -/
noncomputable def cyclesClass : ∀ n : ℕ,
    (F.T 0).obj (C.cycles n) ⟶ (F.T n).obj (C.cycles 0)
  | 0 => 𝟙 _
  | n + 1 => F.δ (cyclesSequence_shortExact hC n) 0 1 rfl ≫ F.shift hC n 0 (n + 1) (zero_add_one_add n)

variable (C) in
/-- The class in the cohomology of `T⁰(C)` of an element of `T⁰(Zⁿ)`. -/
noncomputable def cyclesToHomology (n : ℕ) :
    (F.T 0).obj (C.cycles n) ⟶ (F.mapComplex C).homology n :=
  (F.mapComplex C).liftCycles ((F.T 0).map (C.iCycles n)) (n + 1) (by simp)
    (F.map_iCycles_d n (n + 1)) ≫ (F.mapComplex C).homologyπ n

theorem lift_homologyIso {K : CochainComplex ℬ ℕ} {i j k : ℕ} (hi : (ComplexShape.up ℕ).prev j = i)
    (hk : (ComplexShape.up ℕ).next j = k) (h : (K.sc' i j k).LeftHomologyData) :
    K.liftCycles h.i k hk h.wi ≫ K.homologyπ j ≫ (K.homologyIsoSc' i j k hi hk).hom ≫
      h.homologyIso.hom = h.π := by
  rw [K.π_homologyIsoSc'_hom_assoc, h.homologyπ_comp_homologyIso_hom]
  have e : K.liftCycles h.i k hk h.wi ≫ (K.cyclesIsoSc' i j k hi hk).hom ≫ h.cyclesIso.hom =
      𝟙 _ := by
    rw [← cancel_mono h.i]
    simp
  rw [reassoc_of% e]

/-- The comparison isomorphism is given by the iterated connecting maps. -/
@[reassoc]
theorem cyclesToHomology_resolutionIso (n : ℕ) :
    F.cyclesToHomology C n ≫ (F.resolutionIso hC hT n).hom = F.cyclesClass hC n := by
  cases n with
  | zero =>
    refine (Category.assoc _ _ _).trans ?_
    exact lift_homologyIso (by simp) (by simp) (F.leftHomologyDataZero hC)
  | succ n =>
    have h := lift_homologyIso (by simp) (by simp) (F.leftHomologyDataSucc hC hT n)
    rw [cyclesToHomology, resolutionIso, cyclesClass]
    have h2 := congrArg (· ≫ F.shift hC n 0 (n + 1) (zero_add_one_add n)) h
    simp only [Category.assoc] at h2
    simp only [Iso.trans_hom, asIso_hom, Category.assoc]
    exact h2

include hC in
theorem epi_cyclesToHomology (n : ℕ) : Epi (F.cyclesToHomology C n) := by
  have hk := F.isKernelMapCycles hC n (F.map_iCycles_d n (n + 1))
  have : IsIso ((F.mapComplex C).liftCycles ((F.T 0).map (C.iCycles n)) (n + 1) (by simp)
      (F.map_iCycles_d n (n + 1))) := by
    have e : (F.mapComplex C).liftCycles ((F.T 0).map (C.iCycles n)) (n + 1) (by simp)
        (F.map_iCycles_d n (n + 1)) = (hk.conePointUniqueUpToIso
          ((F.mapComplex C).cyclesIsKernel n (n + 1) (by simp))).hom := by
      rw [← cancel_mono ((F.mapComplex C).iCycles n), HomologicalComplex.liftCycles_i]
      exact (IsLimit.conePointUniqueUpToIso_hom_comp hk _ WalkingParallelPair.zero).symm
    rw [e]
    infer_instance
  unfold cyclesToHomology
  infer_instance

section Naturality

variable {C' : CochainComplex 𝒜 ℕ} (hC' : ∀ n, C'.ExactAt (n + 1))
  (hT' : ∀ i j, IsZero ((F.T (i + 1)).obj (C'.X j))) (φ : C ⟶ C')

/-- The map of cycle sequences induced by a map of complexes. -/
noncomputable def cyclesSequenceMap (n : ℕ) : cyclesSequence C n ⟶ cyclesSequence C' n where
  τ₁ := HomologicalComplex.cyclesMap φ n
  τ₂ := φ.f n
  τ₃ := HomologicalComplex.cyclesMap φ (n + 1)
  comm₂₃ := by
    dsimp
    rw [← cancel_mono (C'.iCycles (n + 1))]
    simp

@[reassoc]
theorem shift_naturality : ∀ (n i m : ℕ) (h : i + 1 + n = m),
    F.shift hC n i m h ≫ (F.T m).map (HomologicalComplex.cyclesMap φ 0) =
      (F.T (i + 1)).map (HomologicalComplex.cyclesMap φ n) ≫ F.shift hC' n i m h
  | 0, i, m, h => by
    obtain rfl : i + 1 = m := h
    simp [shift]
  | n + 1, i, m, h => by
    have h₁ := F.δ_naturality (cyclesSequenceMap φ n) (cyclesSequence_shortExact hC n)
      (cyclesSequence_shortExact hC' n) (i + 1) (i + 2) rfl
    dsimp only [cyclesSequenceMap] at h₁
    unfold shift
    rw [Category.assoc, shift_naturality n (i + 1) m (by omega), reassoc_of% h₁]

@[reassoc]
theorem cyclesClass_naturality (n : ℕ) :
    F.cyclesClass hC n ≫ (F.T n).map (HomologicalComplex.cyclesMap φ 0) =
      (F.T 0).map (HomologicalComplex.cyclesMap φ n) ≫ F.cyclesClass hC' n := by
  cases n with
  | zero => simp [cyclesClass]
  | succ n =>
    have h₁ := F.δ_naturality (cyclesSequenceMap φ n) (cyclesSequence_shortExact hC n)
      (cyclesSequence_shortExact hC' n) 0 1 rfl
    dsimp only [cyclesSequenceMap] at h₁
    unfold cyclesClass
    rw [Category.assoc, F.shift_naturality hC hC', reassoc_of% h₁]

@[reassoc]
theorem cyclesToHomology_naturality (n : ℕ) :
    F.cyclesToHomology C n ≫ HomologicalComplex.homologyMap
        (((F.T 0).mapHomologicalComplex _).map φ) n =
      (F.T 0).map (HomologicalComplex.cyclesMap φ n) ≫ F.cyclesToHomology C' n := by
  unfold cyclesToHomology
  rw [Category.assoc, HomologicalComplex.homologyπ_naturality, ← Category.assoc,
    ← Category.assoc]
  refine congrArg (· ≫ _) ?_
  rw [← cancel_mono ((F.mapComplex C').iCycles n)]
  simp [← Functor.map_comp]

/-- The comparison isomorphism is natural in the resolution. -/
theorem resolutionIso_naturality (n : ℕ) :
    HomologicalComplex.homologyMap (((F.T 0).mapHomologicalComplex _).map φ) n ≫
        (F.resolutionIso hC' hT' n).hom =
      (F.resolutionIso hC hT n).hom ≫ (F.T n).map (HomologicalComplex.cyclesMap φ 0) := by
  haveI := F.epi_cyclesToHomology hC n
  rw [← cancel_epi (F.cyclesToHomology C n), F.cyclesToHomology_naturality_assoc,
    F.cyclesToHomology_resolutionIso, F.cyclesToHomology_resolutionIso_assoc,
    F.cyclesClass_naturality hC hC']

end Naturality

end Resolution

/-- A morphism of cohomological functors: natural maps in every degree that commute with the
connecting maps. -/
structure Hom (F F' : CohomologicalFunctor 𝒜 ℬ) where
  /-- The natural map in degree `n`. -/
  τ (n : ℕ) : F.T n ⟶ F'.T n
  comm {S : ShortComplex 𝒜} (hS : S.ShortExact) (i j : ℕ) (hij : i + 1 = j) :
    F.δ hS i j hij ≫ (τ j).app S.X₁ = (τ i).app S.X₃ ≫ F'.δ hS i j hij

section Morphisms

variable {F} {F' : CohomologicalFunctor 𝒜 ℬ} (t : Hom F F') {C : CochainComplex 𝒜 ℕ}
  (hC : ∀ n, C.ExactAt (n + 1)) (hT : ∀ i j, IsZero ((F.T (i + 1)).obj (C.X j)))
  (hT' : ∀ i j, IsZero ((F'.T (i + 1)).obj (C.X j)))

theorem Hom.shift_comm : ∀ (n i m : ℕ) (h : i + 1 + n = m),
    F.shift hC n i m h ≫ (t.τ m).app (C.cycles 0) =
      (t.τ (i + 1)).app (C.cycles n) ≫ F'.shift hC n i m h
  | 0, i, m, h => by
    obtain rfl : i + 1 = m := h
    simp [shift]
  | n + 1, i, m, h => by
    have h₁ := t.comm (cyclesSequence_shortExact hC n) (i + 1) (i + 2) rfl
    dsimp only at h₁
    unfold shift
    rw [Category.assoc, Hom.shift_comm n (i + 1) m (by omega), reassoc_of% h₁]

theorem Hom.cyclesClass_comm (n : ℕ) :
    F.cyclesClass hC n ≫ (t.τ n).app (C.cycles 0) =
      (t.τ 0).app (C.cycles n) ≫ F'.cyclesClass hC n := by
  cases n with
  | zero => simp [cyclesClass]
  | succ n =>
    have h₁ := t.comm (cyclesSequence_shortExact hC n) 0 1 rfl
    dsimp only at h₁
    unfold cyclesClass
    rw [Category.assoc, t.shift_comm hC, reassoc_of% h₁]

/-- The comparison isomorphism is natural in the cohomological functor. -/
theorem Hom.resolutionIso_comm (n : ℕ) :
    HomologicalComplex.homologyMap
        ((NatTrans.mapHomologicalComplex (t.τ 0) (ComplexShape.up ℕ)).app C) n ≫
        (F'.resolutionIso hC hT' n).hom =
      (F.resolutionIso hC hT n).hom ≫ (t.τ n).app (C.cycles 0) := by
  haveI := F.epi_cyclesToHomology hC n
  have h : F.cyclesToHomology C n ≫ HomologicalComplex.homologyMap
        ((NatTrans.mapHomologicalComplex (t.τ 0) (ComplexShape.up ℕ)).app C) n =
      (t.τ 0).app (C.cycles n) ≫ F'.cyclesToHomology C n := by
    unfold cyclesToHomology
    rw [Category.assoc, HomologicalComplex.homologyπ_naturality, ← Category.assoc,
      ← Category.assoc]
    refine congrArg (· ≫ _) ?_
    rw [← cancel_mono ((F'.mapComplex C).iCycles n)]
    simp
  rw [← cancel_epi (F.cyclesToHomology C n), reassoc_of% h,
    F'.cyclesToHomology_resolutionIso, F.cyclesToHomology_resolutionIso_assoc,
    t.cyclesClass_comm hC]

end Morphisms

end CohomologicalFunctor
