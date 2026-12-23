import QOU.Transcendental.MathlibExt.SubdivisionMesh
import Mathlib.Algebra.Homology.HomologySequence
import Mathlib.Algebra.Homology.HomologicalComplexAbelian
import Mathlib.AlgebraicTopology.SimplicialSet.Subcomplex

/-!
# Small singular chains

Let `X` be covered by the interiors of sets of a family. The singular simplices with image in one of
the sets carry the whole homology of `X` (`TopCat.isIso_homologyMap_small`).

* `ChainComplex.isIso_homologyMap_of_mono`: an injective chain map whose cokernel is exact is an
  isomorphism on homology, with the condition stated on elements.
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace ChainComplex

variable {k : Type u} [Ring k] {C D : ChainComplex (ModuleCat.{u} k) ℕ}

/-- Let `i : C ⟶ D` be injective in each degree. If every `z` whose boundary comes from `C` is the sum
of a boundary and an element that comes from `C`, then `i` is an isomorphism on homology. -/
theorem isIso_homologyMap_of_mono (i : C ⟶ D) [Mono i]
    (h : ∀ n (z : D.X n), (∀ m, ∃ y, i.f m y = D.d n m z) →
      ∃ w y, z = D.d (n + 1) n w + i.f n y) (n : ℕ) :
    IsIso (HomologicalComplex.homologyMap i n) := by
  let S := ShortComplex.mk i (cokernel.π i) (cokernel.condition i)
  have hS : S.ShortExact := { exact := ShortComplex.exact_cokernel i }
  have hz (n : ℕ) : IsZero ((cokernel i).homology n) := by
    have ex (m : ℕ) : (S.map (HomologicalComplex.eval _ _ m)).ShortExact :=
      hS.map_of_exact (HomologicalComplex.eval _ _ m)
    have sur (m : ℕ) : Function.Surjective ((cokernel.π i).f m) :=
      (ModuleCat.epi_iff_surjective _).mp (ex m).epi_g
    have ker (m : ℕ) (x : D.X m) (hx : (cokernel.π i).f m x = 0) : ∃ y, i.f m y = x :=
      (ShortComplex.moduleCat_exact_iff _).mp (ex m).exact x hx
    have key (z' : (cokernel i).X n) (hz' : ∀ m, (cokernel i).d n m z' = 0) :
        ∃ w, (cokernel i).d (n + 1) n w = z' := by
      obtain ⟨z, rfl⟩ := sur n z'
      obtain ⟨w, y, e⟩ := h n z fun m => ker m _
        ((ConcreteCategory.congr_hom ((cokernel.π i).comm n m) z).symm.trans (hz' m))
      refine ⟨(cokernel.π i).f (n + 1) w, ?_⟩
      have hy : (cokernel.π i).f n (i.f n y) = 0 :=
        ConcreteCategory.congr_hom (HomologicalComplex.congr_hom (cokernel.condition i) n) y
      rw [e, map_add, hy, add_zero]
      exact ConcreteCategory.congr_hom ((cokernel.π i).comm (n + 1) n) w
    rw [← HomologicalComplex.exactAt_iff_isZero_homology]
    cases n with
    | zero =>
      rw [HomologicalComplex.exactAt_iff' _ 1 0 0 (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff]
      exact fun z _ => key z fun m => by rw [(cokernel i).shape 0 m (by simp)]; rfl
    | succ n =>
      rw [HomologicalComplex.exactAt_iff' _ (n + 2) (n + 1) n (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff]
      refine fun z hz => key z fun m => ?_
      by_cases hm : m = n
      · subst hm; exact hz
      · rw [(cokernel i).shape _ _ (by simpa using fun h => hm h)]; rfl
  have : Mono (HomologicalComplex.homologyMap i n) :=
    (hS.homology_exact₁ (n + 1) n rfl).mono_g ((hz (n + 1)).eq_of_src _ _)
  have : Epi (HomologicalComplex.homologyMap i n) :=
    (hS.homology_exact₂ n).epi_f ((hz n).eq_of_tgt _ _)
  exact isIso_of_mono_of_epi _

end ChainComplex

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

/-- The singular simplices whose image lies in a set of the family. -/
def small (𝒰 : Set (Set X)) : (toSSet.obj X).Subcomplex where
  obj m := {s | ∃ U ∈ 𝒰, Set.range (toSSetObjEquiv X m s) ⊆ U}
  map θ := by
    rintro s ⟨U, hU, h⟩
    refine ⟨U, hU, ?_⟩
    rintro _ ⟨p, rfl⟩
    exact h ⟨_, rfl⟩

theorem contractibleSpace_simplex (n : ℕ) : ContractibleSpace (simplex.{u} n) := by
  refine contractible_iff_id_nullhomotopic _ |>.mpr ⟨vertices n 0, ⟨?_⟩⟩
  exact
    { toFun := fun p => comb ((simplexHomeo 1).symm (SimplexCategory.toTopObjOneHomeo.symm p.1))
        ![vertices.{u} n 0, p.2]
      continuous_toFun := by
        refine (simplexHomeo n).symm.continuous.comp
          (Continuous.subtype_mk (continuous_pi fun i => ?_) _)
        refine continuous_finset_sum _ fun j _ => Continuous.mul ?_ ?_
        · exact (continuous_apply j).comp (continuous_subtype_val.comp
            (SimplexCategory.toTopObjOneHomeo.symm.continuous.comp continuous_fst))
        · have h : Continuous fun y : simplex.{u} n => y.down.1 i :=
            (continuous_apply i).comp (continuous_subtype_val.comp continuous_uliftDown)
          fin_cases j
          · exact continuous_const
          · exact h.comp continuous_snd
      map_zero_left := fun x => by
        refine hom_ext_coord fun i => ?_
        rw [comb_apply, Fin.sum_univ_two]
        change unitInterval.toNNReal 0 * (vertices.{u} n 0).down.1 i +
          unitInterval.toNNReal (unitInterval.symm 0) * x.down.1 i = x.down.1 i
        rw [show unitInterval.toNNReal 0 = 0 from rfl, show unitInterval.symm 0 = 1 by simp,
          show unitInterval.toNNReal 1 = 1 from rfl, zero_mul, one_mul, zero_add]
      map_one_left := fun x => by
        refine hom_ext_coord fun i => ?_
        rw [comb_apply, Fin.sum_univ_two]
        change unitInterval.toNNReal 1 * (vertices.{u} n 0).down.1 i +
          unitInterval.toNNReal (unitInterval.symm 1) * x.down.1 i = (vertices.{u} n 0).down.1 i
        rw [show unitInterval.toNNReal 1 = 1 from rfl, show unitInterval.symm 1 = 0 by simp,
          show unitInterval.toNNReal 0 = 0 from rfl, zero_mul, one_mul, add_zero] }

variable (k) in
/-- The iterated subdivision. -/
noncomputable def sdIter : ℕ → (chains.{u} k ⟶ chains k)
  | 0 => 𝟙 _
  | N + 1 => sdIter N ≫ sd k

theorem sdIter_affine (N m n : ℕ) (z : ((SSet.chains k).obj (SSet.indiscrete (simplex.{u} n))).X m) :
    ((sdIter k N).app _).f m (((SSet.chains k).map (affine n)).f m z) =
      ((SSet.chains k).map (affine n)).f m ((SSet.indiscrete.sd k (centre n) m)^[N] z) := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [Function.iterate_succ_apply', ← sdDeg_affine, ← ih]
    rfl

theorem exists_boundary_simplex (n m : ℕ) (z : ((chains.{u} k).obj (simplex n)).X (m + 1))
    (hz : ((chains k).obj (simplex n)).d (m + 1) m z = 0) :
    ∃ w, ((chains k).obj (simplex n)).d (m + 2) (m + 1) w = z := by
  have := contractibleSpace_simplex.{u} n
  exact (ChainComplex.isZero_homology_succ_iff _ m).mp (isZero_homology_of_contractible m) z hz

variable (k) in
/-- The inclusion of the small chains. -/
noncomputable abbrev smallι (𝒰 : Set (Set X)) :
    (SSet.chains k).obj (small 𝒰).toSSet ⟶ (chains k).obj X := (SSet.chains k).map (small 𝒰).ι

/-- The small chains, as a submodule. -/
noncomputable def smallRange (𝒰 : Set (Set X)) (n : ℕ) : Submodule k (((chains k).obj X).X n) :=
  LinearMap.range ((smallι k 𝒰).f n).hom

theorem single_mem_smallRange {𝒰 : Set (Set X)} {n : ℕ} (s : (toSSet.obj X) _⦋n⦌)
    (h : s ∈ (small 𝒰).obj _) : SSet.single (k := k) s ∈ smallRange 𝒰 n :=
  ⟨SSet.single (K := (small 𝒰).toSSet) ⟨s, h⟩, SSet.chains_map_single (small 𝒰).ι _⟩

/-- Chains of a member of the family are small. -/
theorem map_mem_smallRange {𝒰 : Set (Set X)} {U : Set X} (hU : U ∈ 𝒰) {n : ℕ}
    (z : ((chains k).obj (of U)).X n) :
    ((chains k).map (ofHom ⟨Subtype.val, continuous_subtype_val⟩ : of U ⟶ X)).f n z ∈
      smallRange 𝒰 n := by
  let f : of U ⟶ X := ofHom ⟨Subtype.val, continuous_subtype_val⟩
  refine SSet.mem_of_single ((smallRange 𝒰 n).comap (((chains k).map f).f n).hom) (fun s => ?_) z
  change ((chains k).map f).f n (SSet.single s) ∈ smallRange 𝒰 n
  have e : ((chains k).map f).f n (SSet.single s) = SSet.single ((toSSet.map f).app _ s) :=
    SSet.chains_map_single _ _
  rw [e]
  refine single_mem_smallRange _ ⟨U, hU, ?_⟩
  rintro _ ⟨p, rfl⟩
  exact (toSSetObjEquiv (of U) (op ⦋n⦌) s p).2

/-- A small simplex comes from a member of the family. -/
theorem exists_lift {U : Set X} {n : ℕ} (f : simplex.{u} n ⟶ X) (h : ∀ t, f t ∈ U) :
    ∃ g : simplex.{u} n ⟶ of U, g ≫ (ofHom ⟨Subtype.val, continuous_subtype_val⟩ : of U ⟶ X) = f :=
  ⟨ofHom ⟨fun t => ⟨f t, h t⟩, f.hom.continuous.subtype_mk _⟩, rfl⟩

/-- Natural maps keep small chains small. -/
theorem natTrans_mem_smallRange {n m : ℕ} (T : AcyclicModels.deg (chains.{u} k) n ⟶
    AcyclicModels.deg (chains k) m) {𝒰 : Set (Set X)} {z : ((chains k).obj X).X n}
    (hz : z ∈ smallRange 𝒰 n) : T.app X z ∈ smallRange 𝒰 m := by
  obtain ⟨y, rfl⟩ := hz
  refine SSet.mem_of_single
    ((smallRange 𝒰 m).comap ((T.app X).hom ∘ₗ ((smallι k 𝒰).f n).hom)) ?_ y
  rintro ⟨s, U, hU, hs⟩
  change T.app X ((smallι k 𝒰).f n (SSet.single _)) ∈ smallRange 𝒰 m
  have e0 : (smallι k 𝒰).f n (SSet.single ⟨s, U, hU, hs⟩) = SSet.single s :=
    SSet.chains_map_single (small 𝒰).ι _
  rw [e0]
  obtain ⟨⟨f⟩⟩ : Nonempty {f : simplex.{u} n ⟶ X // toSing f = s} := ⟨⟨s.down, rfl⟩⟩
  rename_i hf
  subst hf
  obtain ⟨g, rfl⟩ := exists_lift f fun t => hs ⟨t.down, rfl⟩
  have e := chains_map_toSing (k := k) g (ofHom ⟨Subtype.val, continuous_subtype_val⟩ : of U ⟶ X)
  have n1 := ConcreteCategory.congr_hom (T.naturality
    (ofHom ⟨Subtype.val, continuous_subtype_val⟩ : of U ⟶ X)) (SSet.single (toSing g))
  refine (congrArg (T.app X) e.symm : _ = _) ▸ ?_
  exact (n1 : T.app X (((chains k).map _).f n _) = _) ▸ map_mem_smallRange hU _

/-- The iterated subdivision is homotopic to the identity, by a homotopy that keeps small chains
small. -/
theorem exists_htpy (N : ℕ) (X : TopCat.{u}) :
    ∃ H : ∀ n, ((chains.{u} k).obj X).X n →ₗ[k] ((chains k).obj X).X (n + 1),
      (∀ 𝒰 n z, z ∈ smallRange 𝒰 n → H n z ∈ smallRange 𝒰 (n + 1)) ∧
      (∀ z, ((chains k).obj X).d 1 0 (H 0 z) = ((sdIter k N).app X).f 0 z - z) ∧
      ∀ n z, ((chains k).obj X).d (n + 2) (n + 1) (H (n + 1) z) +
        H n (((chains k).obj X).d (n + 1) n z) = ((sdIter k N).app X).f (n + 1) z - z := by
  obtain ⟨a, b⟩ := AcyclicModels.htpy_spec (S := chains.{u} k) (T := chains k)
    (fun n => simplex.{u} n) (chainsFree k) (sdIter k N - 𝟙 _) ⟨0, by
      rw [map_zero]
      have h : ((sdIter k N).app _).f 0 (chainsFree k 0).gen = (chainsFree k 0).gen := by
        rw [gen_eq, sdIter_affine, SSet.indiscrete.sd, LinearMap.id_coe, Function.iterate_id]; rfl
      exact (sub_eq_zero.mpr h).symm⟩ (fun n z hz => exists_boundary_simplex (n + 1) n z hz)
  exact ⟨fun n => ((AcyclicModels.htpy (T := chains k) _ (chainsFree k) (sdIter k N - 𝟙 _) n).app X).hom,
    fun 𝒰 n z hz => natTrans_mem_smallRange _ hz,
    fun z => ConcreteCategory.congr_hom (NatTrans.congr_app a X) z,
    fun n z => ConcreteCategory.congr_hom (NatTrans.congr_app (b n) X) z⟩

/-- After enough subdivisions every chain is small. -/
theorem exists_sdIter_mem (𝒰 : Set (Set X)) (hc : ∀ x, ∃ U ∈ 𝒰, x ∈ interior U) {n : ℕ}
    (z : ((chains k).obj X).X n) :
    ∃ N₀, ∀ N ≥ N₀, ((sdIter k N).app X).f n z ∈ smallRange 𝒰 n := by
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨0, fun N _ => by
      change ((sdIter k N).app X).f n 0 ∈ _
      rw [map_zero]; exact zero_mem _⟩
  | add a b ha hb =>
    obtain ⟨A, hA⟩ := ha
    obtain ⟨B, hB⟩ := hb
    refine ⟨max A B, fun N hN => ?_⟩
    have := add_mem (hA N ((le_max_left _ _).trans hN)) (hB N ((le_max_right _ _).trans hN))
    rwa [← map_add] at this
  | single s c =>
    obtain ⟨f⟩ := s
    change simplex n ⟶ X at f
    obtain ⟨N₀, h⟩ := exists_iterate_sd_mem_span (k := k) n
      ((fun U : Set X => f ⁻¹' interior U) '' 𝒰)
      (by rintro _ ⟨U, _, rfl⟩; exact isOpen_interior.preimage f.hom.continuous)
      (fun x => by
        obtain ⟨U, hU, hx⟩ := hc (f x)
        exact ⟨_, ⟨U, hU, rfl⟩, hx⟩)
    refine ⟨N₀, fun N hN => ?_⟩
    have e : (Finsupp.single (⟨f⟩ : (toSSet.obj X) _⦋n⦌) c : ((chains k).obj X).X n) =
        c • ((chains k).map f).f n (chainsFree k n).gen := by
      rw [chains_map_gen]
      exact (Finsupp.smul_single_one _ _).symm
    have e2 : ((sdIter k N).app X).f n (((chains k).map f).f n (chainsFree k n).gen) =
        ((chains k).map f).f n (((sdIter k N).app _).f n (chainsFree k n).gen) :=
      ConcreteCategory.congr_hom (HomologicalComplex.congr_hom ((sdIter k N).naturality f) n) _
    refine (congrArg (((sdIter k N).app X).f n) e).symm ▸ ?_
    rw [map_smul, e2, gen_eq, sdIter_affine]
    refine Submodule.smul_mem _ _ ?_
    have := Submodule.mem_map_of_mem (f := (((chains k).map f).f n).hom ∘ₗ
      (((SSet.chains k).map (affine n)).f n).hom) (h N hN)
    rw [Submodule.map_span] at this
    refine Submodule.span_le.mpr ?_ this
    rintro _ ⟨_, ⟨w, ⟨_, ⟨U, hU, rfl⟩, hw⟩, rfl⟩, rfl⟩
    change ((chains k).map f).f n (((SSet.chains k).map (affine n)).f n (SSet.single w)) ∈ _
    rw [SSet.chains_map_single]
    refine (chains_map_toSing (k := k) (affineMap w) f).symm ▸ single_mem_smallRange _ ⟨U, hU, ?_⟩
    rintro _ ⟨p, rfl⟩
    exact interior_subset (hw ⟨⟨p⟩, rfl⟩)

/-- **Small simplices.** If the interiors of the sets of a family cover `X`, the simplices that lie in
one of the sets carry the homology of `X`. -/
theorem isIso_homologyMap_small (𝒰 : Set (Set X)) (hc : ∀ x, ∃ U ∈ 𝒰, x ∈ interior U) (n : ℕ) :
    IsIso (HomologicalComplex.homologyMap (smallι k 𝒰) n) := by
  have : Mono (smallι k 𝒰) := by
    refine HomologicalComplex.mono_of_mono_f _ fun i => ?_
    rw [ModuleCat.mono_iff_injective]
    exact Finsupp.mapDomain_injective Subtype.val_injective
  refine ChainComplex.isIso_homologyMap_of_mono _ (fun n z hz => ?_) n
  obtain ⟨N, hN⟩ := exists_sdIter_mem (k := k) 𝒰 hc z
  obtain ⟨H, hs, h0, h1⟩ := exists_htpy (k := k) N X
  obtain ⟨y, hy⟩ := hN N le_rfl
  replace hy : (smallι k 𝒰).f n y = ((sdIter k N).app X).f n z := hy
  cases n with
  | zero =>
    refine ⟨-H 0 z, y, ?_⟩
    rw [map_neg, h0, hy]
    abel
  | succ n =>
    obtain ⟨b, hb⟩ := hz n
    obtain ⟨c, hc'⟩ := hs 𝒰 n _ ⟨b, hb⟩
    replace hc' : (smallι k 𝒰).f (n + 1) c = _ := hc'
    refine ⟨-H (n + 1) z, y - c, ?_⟩
    rw [map_neg, map_sub, hy, hc', eq_sub_of_add_eq (h1 n z)]
    abel

end TopCat
