import MathlibExt.GroupCohomologyResolution

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Naturality in the group of the comparison with acyclic resolutions

Let `α : H → G` be a homomorphism of groups, `C` a resolution by acyclic representations of `G`, and
`C'` a resolution by acyclic representations of `H`.  A map from the restriction of `C` to `C'`
gives a map from the complex of the invariants of `G` in `C` to the complex of the invariants of `H`
in `C'`.  The comparison isomorphisms with the cohomology of the groups commute with this map and
with the map in group cohomology.

* `groupCohomology.ResMap`: a map from the restriction of a complex.
* `groupCohomology.δ_res`: the connecting homomorphisms commute with the maps for `α`.
* `groupCohomology.resolutionIso_res`: the comparison commutes with the maps for `α`.
-/

open CategoryTheory CategoryTheory.Limits

universe u

namespace groupCohomology

variable {k G H : Type u} [CommRing k] [Group G] [Group H] (α : H →* G)

/-- The connecting homomorphisms commute with the maps in cohomology for a homomorphism of
groups. -/
theorem δ_res {S : ShortComplex (Rep k G)} {S' : ShortComplex (Rep k H)}
    (τ₁ : (Rep.res α S.X₁) ⟶ S'.X₁) (τ₂ : (Rep.res α S.X₂) ⟶ S'.X₂)
    (τ₃ : (Rep.res α S.X₃) ⟶ S'.X₃) (h₁ : τ₁ ≫ S'.f = (Rep.resFunctor α).map S.f ≫ τ₂)
    (h₂ : τ₂ ≫ S'.g = (Rep.resFunctor α).map S.g ≫ τ₃) (hS : S.ShortExact) (hS' : S'.ShortExact)
    (i j : ℕ) (hij : i + 1 = j) :
    δ hS i j hij ≫ map α τ₁ j = map α τ₃ i ≫ δ hS' i j hij := by
  let φ : S.map (cochainsFunctor k G) ⟶ S'.map (cochainsFunctor k H) :=
    { τ₁ := cochainsMap α τ₁
      τ₂ := cochainsMap α τ₂
      τ₃ := cochainsMap α τ₃
      comm₁₂ := (cochainsMap_comp α (MonoidHom.id H) τ₁ S'.f).symm.trans
        ((congrArg (cochainsMap α) h₁).trans
          (cochainsMap_comp (MonoidHom.id G) α S.f τ₂))
      comm₂₃ := (cochainsMap_comp α (MonoidHom.id H) τ₂ S'.g).symm.trans
        ((congrArg (cochainsMap α) h₂).trans
          (cochainsMap_comp (MonoidHom.id G) α S.g τ₃)) }
  exact HomologicalComplex.HomologySequence.δ_naturality φ (map_cochainsFunctor_shortExact hS)
    (map_cochainsFunctor_shortExact hS') i j hij

/-- A map from the restriction along `α` of a complex of representations of `G` to a complex of
representations of `H`. -/
structure ResMap (C : CochainComplex (Rep k G) ℕ) (C' : CochainComplex (Rep k H) ℕ) where
  /-- The map in degree `n`. -/
  f (n : ℕ) : (Rep.res α (C.X n)) ⟶ C'.X n
  comm (n : ℕ) : f n ≫ C'.d n (n + 1) = (Rep.resFunctor α).map (C.d n (n + 1)) ≫ f (n + 1)

variable {α} {C : CochainComplex (Rep k G) ℕ} {C' : CochainComplex (Rep k H) ℕ} (φ : ResMap α C C')

namespace ResMap

/-- The map on the cycles. -/
noncomputable def cycles (n : ℕ) : (Rep.res α (C.cycles n)) ⟶ C'.cycles n :=
  C'.liftCycles ((Rep.resFunctor α).map (C.iCycles n) ≫ φ.f n) (n + 1) (by simp) (by
    rw [Category.assoc, φ.comm, ← Category.assoc, ← Functor.map_comp, C.iCycles_d]
    exact (congrArg (· ≫ φ.f (n + 1)) (show (Rep.resFunctor α).map 0 = 0 from rfl)).trans zero_comp)

theorem cycles_i (n : ℕ) :
    φ.cycles n ≫ C'.iCycles n = (Rep.resFunctor α).map (C.iCycles n) ≫ φ.f n :=
  C'.liftCycles_i _ _ _ _

theorem toCycles (n : ℕ) : φ.f n ≫ C'.toCycles n (n + 1) =
    (Rep.resFunctor α).map (C.toCycles n (n + 1)) ≫ φ.cycles (n + 1) := by
  rw [← cancel_mono (C'.iCycles (n + 1)), Category.assoc, C'.toCycles_i, Category.assoc,
    φ.cycles_i, ← Category.assoc, ← Functor.map_comp, C.toCycles_i, φ.comm]

/-- The map on the invariants. -/
noncomputable def invariantsMap (n : ℕ) :
    (invariantsComplex C).X n ⟶ (invariantsComplex C').X n :=
  ModuleCat.ofHom (((φ.f n).hom.toLinearMap ∘ₗ (C.X n).ρ.invariants.subtype).codRestrict
    (C'.X n).ρ.invariants fun x h => 
      (Rep.hom_comm_apply (φ.f n) h x.1).symm.trans (congrArg (φ.f n).hom (x.2 (α h))))

/-- The map of the complexes of invariants. -/
noncomputable def invariants : invariantsComplex C ⟶ invariantsComplex C' where
  f := φ.invariantsMap
  comm' i j hij := by
    obtain rfl : i + 1 = j := hij
    refine ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext ?_)
    exact LinearMap.congr_fun (congrArg (fun f : (Rep.res α (C.X i)) ⟶ C'.X (i + 1) =>
      f.hom.toLinearMap) (φ.comm i)) x.1

theorem comp_iCycles (n : ℕ) :
    map α (φ.cycles n) 0 ≫ map (MonoidHom.id H) (C'.iCycles n) 0 =
      map (MonoidHom.id G) (C.iCycles n) 0 ≫ map α (φ.f n) 0 := by
  refine (map_comp α (MonoidHom.id H) (φ.cycles n) (C'.iCycles n) 0).symm.trans ?_
  refine Eq.trans ?_ (map_comp (MonoidHom.id G) α (C.iCycles n) (φ.f n) 0)
  exact congrArg (fun f => map α f 0) (φ.cycles_i n)

theorem H0Iso_invariantsMap (n : ℕ) : (H0Iso (C.X n)).hom ≫ φ.invariantsMap n =
    map α (φ.f n) 0 ≫ (H0Iso (C'.X n)).hom := by
  refine (cancel_mono (shortComplexH0 (C'.X n)).f).1 ?_
  exact (Category.assoc _ _ _).trans
    ((Category.assoc _ _ _).trans (map_H0Iso_hom_f α (φ.f n))).symm

end ResMap

variable (hC : ∀ n, C.ExactAt (n + 1)) (hC' : ∀ n, C'.ExactAt (n + 1))

open CohomologicalFunctor in
theorem shift_res : ∀ (n i m : ℕ) (h : i + 1 + n = m),
    (cohomologicalFunctor k G).shift hC n i m h ≫ map α (φ.cycles 0) m =
      map α (φ.cycles n) (i + 1) ≫ (cohomologicalFunctor k H).shift hC' n i m h
  | 0, i, m, h => by
    obtain rfl : i + 1 = m := h
    simp only [CohomologicalFunctor.shift, eqToHom_refl]
    exact (Category.id_comp _).trans (Category.comp_id _).symm
  | n + 1, i, m, h => by
    have h₁ := δ_res α (S := cyclesSequence C n) (S' := cyclesSequence C' n) (φ.cycles n) (φ.f n)
      (φ.cycles (n + 1)) (φ.cycles_i n) (φ.toCycles n) (cyclesSequence_shortExact hC n)
      (cyclesSequence_shortExact hC' n) (i + 1) (i + 2) rfl
    unfold CohomologicalFunctor.shift
    refine (Category.assoc _ _ _).trans ((congrArg (_ ≫ ·) (shift_res n (i + 1) m _)).trans ?_)
    refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) h₁).trans ?_)
    exact Category.assoc _ _ _

open CohomologicalFunctor in
theorem cyclesClass_res (n : ℕ) :
    (cohomologicalFunctor k G).cyclesClass hC n ≫ map α (φ.cycles 0) n =
      map α (φ.cycles n) 0 ≫ (cohomologicalFunctor k H).cyclesClass hC' n := by
  cases n with
  | zero => exact (Category.id_comp _).trans (Category.comp_id _).symm
  | succ n =>
    have h₁ := δ_res α (S := cyclesSequence C n) (S' := cyclesSequence C' n) (φ.cycles n) (φ.f n)
      (φ.cycles (n + 1)) (φ.cycles_i n) (φ.toCycles n) (cyclesSequence_shortExact hC n)
      (cyclesSequence_shortExact hC' n) 0 1 rfl
    unfold CohomologicalFunctor.cyclesClass
    refine (Category.assoc _ _ _).trans ((congrArg (_ ≫ ·) (shift_res φ hC hC' n 0 _ _)).trans ?_)
    refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) h₁).trans ?_)
    exact Category.assoc _ _ _

variable (C) in
/-- The complex of the `H⁰` is the complex of the invariants. -/
noncomputable def zeroIso : (cohomologicalFunctor k G).mapComplex C ≅ invariantsComplex C :=
  (NatIso.mapHomologicalComplex (functorZeroIso k G) (ComplexShape.up ℕ)).app C

variable (C) in
/-- The class in the cohomology of the invariants of an element of `H⁰` of the cycles. -/
noncomputable def cyclesToInvariants (n : ℕ) :
    groupCohomology (C.cycles n) 0 ⟶ (invariantsComplex C).homology n :=
  (cohomologicalFunctor k G).cyclesToHomology C n ≫
    HomologicalComplex.homologyMap (zeroIso C).hom n

include hC in
theorem epi_cyclesToInvariants (n : ℕ) : Epi (cyclesToInvariants C n) := by
  have := (cohomologicalFunctor k G).epi_cyclesToHomology hC n
  have : IsIso (HomologicalComplex.homologyMap (zeroIso C).hom n) :=
    (HomologicalComplex.homologyMapIso (zeroIso C) n).isIso_hom
  exact @epi_comp _ _ _ _ _ _ ‹_› _ inferInstance

theorem cyclesToInvariants_resolutionIso
    (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1))) (n : ℕ) :
    cyclesToInvariants C n ≫ (resolutionIso hC hG n).hom =
      (cohomologicalFunctor k G).cyclesClass hC n := by
  refine Eq.trans ?_ ((cohomologicalFunctor k G).cyclesToHomology_resolutionIso hC hG n)
  refine (Category.assoc _ _ _).trans (congrArg (_ ≫ ·) ?_)
  refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) ?_).trans (Category.id_comp _))
  exact (HomologicalComplex.homologyMapIso (zeroIso C) n).hom_inv_id

set_option backward.isDefEq.respectTransparency false in
theorem cyclesToInvariants_res (n : ℕ) :
    cyclesToInvariants C n ≫ HomologicalComplex.homologyMap φ.invariants n =
      map α (φ.cycles n) 0 ≫ cyclesToInvariants C' n := by
  unfold cyclesToInvariants CohomologicalFunctor.cyclesToHomology
  simp only [Category.assoc, HomologicalComplex.homologyπ_naturality]
  simp only [← Category.assoc]
  refine congrArg (· ≫ _) ?_
  rw [← cancel_mono ((invariantsComplex C').iCycles n)]
  simp only [Category.assoc, HomologicalComplex.cyclesMap_i, HomologicalComplex.liftCycles_i_assoc,
    HomologicalComplex.cyclesMap_i_assoc]
  refine (congrArg (_ ≫ ·) (φ.H0Iso_invariantsMap n)).trans ?_
  refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) (φ.comp_iCycles n)).symm.trans ?_)
  exact Category.assoc _ _ _

/-- **The comparison with an acyclic resolution is natural in the group.** -/
theorem resolutionIso_res (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1)))
    (hH : ∀ i j, IsZero (groupCohomology (C'.X j) (i + 1))) (n : ℕ) :
    HomologicalComplex.homologyMap φ.invariants n ≫ (resolutionIso hC' hH n).hom =
      (resolutionIso hC hG n).hom ≫ map α (φ.cycles 0) n := by
  have := epi_cyclesToInvariants hC n
  rw [← cancel_epi (cyclesToInvariants C n), ← Category.assoc, cyclesToInvariants_res,
    Category.assoc, cyclesToInvariants_resolutionIso, ← Category.assoc,
    cyclesToInvariants_resolutionIso]
  exact (cyclesClass_res φ hC hC' n).symm

/-- **The comparison for augmented resolutions is natural in the group.** -/
theorem augmentedResolutionIso_res (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1)))
    (hH : ∀ i j, IsZero (groupCohomology (C'.X j) (i + 1))) {B : Rep k G} {B' : Rep k H}
    (ε : B ⟶ C.X 0) (ε' : B' ⟶ C'.X 0) (ψ : (Rep.res α B) ⟶ B')
    (hψ : ψ ≫ ε' = (Rep.resFunctor α).map ε ≫ φ.f 0)
    (hε : Function.Injective ε.hom) (w : ε ≫ C.d 0 1 = 0)
    (h : ∀ x : C.X 0, (C.d 0 1).hom x = 0 → ∃ b : B, ε.hom b = x)
    (hε' : Function.Injective ε'.hom) (w' : ε' ≫ C'.d 0 1 = 0)
    (h' : ∀ x : C'.X 0, (C'.d 0 1).hom x = 0 → ∃ b : B', ε'.hom b = x) (n : ℕ) :
    HomologicalComplex.homologyMap φ.invariants n ≫
        (augmentedResolutionIso ε' hC' hH hε' w' h' n).hom =
      (augmentedResolutionIso ε hC hG hε w h n).hom ≫ map α ψ n := by
  have h₀ {k G : Type u} [CommRing k] [Group G] {C : CochainComplex (Rep k G) ℕ} {B : Rep k G}
      (ε : B ⟶ C.X 0) (hε : Function.Injective ε.hom) (w : ε ≫ C.d 0 1 = 0)
      (h : ∀ x : C.X 0, (C.d 0 1).hom x = 0 → ∃ b : B, ε.hom b = x) :
      (cyclesZeroIso ε hε w h).hom ≫ C.iCycles 0 = ε :=
    IsLimit.conePointUniqueUpToIso_hom_comp _ _ WalkingParallelPair.zero
  let e := cyclesZeroIso ε hε w h
  let e' := cyclesZeroIso ε' hε' w' h'
  have h₁ : ψ ≫ e'.hom = (Rep.resFunctor α).map e.hom ≫ φ.cycles 0 := by
    rw [← cancel_mono (C'.iCycles 0), Category.assoc, h₀, hψ, Category.assoc, φ.cycles_i,
      ← Category.assoc, ← Functor.map_comp, h₀]
  have h₂ : φ.cycles 0 ≫ e'.inv = (Rep.resFunctor α).map e.inv ≫ ψ := by
    rw [Iso.comp_inv_eq, Category.assoc, h₁, ← Category.assoc, ← Functor.map_comp, e.inv_hom_id,
      CategoryTheory.Functor.map_id, Category.id_comp]
  have h₃ : map α (φ.cycles 0) n ≫ map (MonoidHom.id H) e'.inv n =
      map (MonoidHom.id G) e.inv n ≫ map α ψ n :=
    (map_comp α (MonoidHom.id H) (φ.cycles 0) e'.inv n).symm.trans
      ((congrArg (fun f => map α f n) h₂).trans (map_comp (MonoidHom.id G) α e.inv ψ n))
  refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _)
    (resolutionIso_res φ hC hC' hG hH n)).trans ?_)
  refine (Category.assoc _ _ _).trans ((congrArg (_ ≫ ·) h₃).trans ?_)
  exact (Category.assoc _ _ _).symm

/-- A commutative square of coefficients gives a commutative square in cohomology. -/
theorem map_square {B T : Rep k G} {B' T' : Rep k H} (i : B ⟶ T) (i' : B' ⟶ T')
    (ψ : (Rep.res α B) ⟶ B') (θ : (Rep.res α T) ⟶ T')
    (h : (Rep.resFunctor α).map i ≫ θ = ψ ≫ i') (n : ℕ) :
    map (MonoidHom.id G) i n ≫ map α θ n = map α ψ n ≫ map (MonoidHom.id H) i' n :=
  (map_comp (MonoidHom.id G) α i θ n).symm.trans
    ((congrArg (fun f => map α f n) h).trans (map_comp α (MonoidHom.id H) ψ i' n))

variable (k α) in
/-- The identity as a map from the restriction of a trivial representation to the trivial
representation. -/
def trivialRes (V : Type u) [AddCommGroup V] [Module k V] :
    (Rep.res α (Rep.trivial k G V)) ⟶ Rep.trivial k H V :=
  Rep.ofHom ⟨LinearMap.id, fun _ => rfl⟩

variable (k α) in
/-- The restriction map in cohomology with trivial coefficients. -/
noncomputable def restrict (V : Type u) [AddCommGroup V] [Module k V] (n : ℕ) :
    groupCohomology (Rep.trivial k G V) n ⟶ groupCohomology (Rep.trivial k H V) n :=
  map α (trivialRes k α V) n

end groupCohomology
