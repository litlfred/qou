import QOU.Transcendental.MathlibExt.SmallChains.ExistsLift

/-!
# SmallChains: `natTrans_mem_smallRange`

* `natTrans_mem_smallRange`: natural maps keep small chains small.
* `exists_htpy`: the iterated subdivision is homotopic to the identity, by a homotopy that keeps
  small chains small.
* `exists_sdIter_mem`: after enough subdivisions every chain is small.
* `isIso_homologyMap_small`: **Small simplices.** If the interiors of the sets of a family cover
  `X`, the simplices that lie in one of the sets carry the homology of `X`.
-/

open CategoryTheory Opposite Simplicial Limits

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X : TopCat.{u}}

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
  have e := chains_map_toSing (k := k) g (subι U)
  have n1 := ConcreteCategory.congr_hom (T.naturality
    (subι U)) (SSet.single (toSing g))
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
