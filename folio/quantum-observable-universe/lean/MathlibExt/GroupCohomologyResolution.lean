import Mathlib.RepresentationTheory.Homological.GroupCohomology.LongExactSequence
import MathlibExt.AcyclicResolution
import MathlibExt.GroupCohomologyDuality

/-!
# Group cohomology from acyclic resolutions

Group cohomology of representations of `G` over a commutative ring `k` is a cohomological
functor, so it can be computed from any resolution by acyclic representations.  This file also
gives a criterion for acyclicity: a representation `A` with an averaging operator, a `G`-linear
retraction of the inclusion of `A` into `Fun(G, A)` as constant functions, has no cohomology in
positive degrees.

* `groupCohomology.cohomologicalFunctor`: group cohomology as a cohomological functor.
* `groupCohomology.resolutionIso`: `H^n` of the invariants of an acyclic resolution of `A` is
  `H^n(G; A)`.
* `Rep.exact_iff`: exactness of a short complex of representations, on elements.
* `groupCohomology.augmentedResolutionIso`: the comparison for an augmented resolution.
* `Rep.Averaging`: averaging operators.
* `groupCohomology.isZero_of_averaging`: vanishing of cohomology in positive degrees.
-/

open CategoryTheory CategoryTheory.Limits

universe u

variable {k G : Type u} [CommRing k] [Group G]

namespace groupCohomology

instance functor_additive (n : ℕ) : (functor k G n).Additive where
  map_add {A B f g} := by
    have h : cochainsMap (MonoidHom.id G) (f + g) =
        cochainsMap (MonoidHom.id G) f + cochainsMap (MonoidHom.id G) g :=
      (cochainsFunctor k G).map_add
    exact (congrArg (HomologicalComplex.homologyMap · n) h).trans
      (HomologicalComplex.homologyMap_add _ _ n)

variable (k G) in
/-- Group cohomology is a cohomological functor. -/
noncomputable def cohomologicalFunctor : CohomologicalFunctor (Rep k G) (ModuleCat k) where
  T := functor k G
  additive n := functor_additive n
  δ hS i j hij := δ hS i j hij
  mono_map hS := haveI := hS.mono_f; mono_map_0_of_mono _
  exact₂ hS i := mapShortComplex₂_exact hS i
  map_δ hS _ _ hij := (mapShortComplex₃ hS hij).zero
  exact₃ hS _ _ hij := mapShortComplex₃_exact hS hij
  δ_map hS _ _ hij := (mapShortComplex₁ hS hij).zero
  exact₁ hS _ _ hij := mapShortComplex₁_exact hS hij
  δ_naturality φ hS hS' i j hij := HomologicalComplex.HomologySequence.δ_naturality
    ((cochainsFunctor k G).mapShortComplex.map φ) (map_cochainsFunctor_shortExact hS)
    (map_cochainsFunctor_shortExact hS') i j hij

variable (k G) in
/-- Cohomology in degree `0` is the functor of invariants. -/
noncomputable def functorZeroIso : functor k G 0 ≅ Rep.invariantsFunctor k G :=
  NatIso.ofComponents H0Iso fun f => map_id_comp_H0Iso_hom f

/-- The complex of invariants of a complex of representations. -/
noncomputable abbrev invariantsComplex (C : CochainComplex (Rep k G) ℕ) :
    CochainComplex (ModuleCat k) ℕ :=
  ((Rep.invariantsFunctor k G).mapHomologicalComplex _).obj C

/-- If `C` is exact in positive degrees with acyclic terms, then the cohomology of the complex of
invariants of `C` is the cohomology of `G` with coefficients in the kernel of `C⁰ → C¹`. -/
noncomputable def resolutionIso {C : CochainComplex (Rep k G) ℕ} (hC : ∀ n, C.ExactAt (n + 1))
    (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1))) (n : ℕ) :
    (invariantsComplex C).homology n ≅ groupCohomology (C.cycles 0) n :=
  HomologicalComplex.homologyMapIso
      ((NatIso.mapHomologicalComplex (functorZeroIso k G) (ComplexShape.up ℕ)).app C).symm n ≪≫
    (cohomologicalFunctor k G).resolutionIso hC hG n

/-- The comparison is natural in the resolution. -/
theorem resolutionIso_naturality {C C' : CochainComplex (Rep k G) ℕ}
    (hC : ∀ n, C.ExactAt (n + 1)) (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1)))
    (hC' : ∀ n, C'.ExactAt (n + 1)) (hG' : ∀ i j, IsZero (groupCohomology (C'.X j) (i + 1)))
    (φ : C ⟶ C') (n : ℕ) :
    HomologicalComplex.homologyMap
        (((Rep.invariantsFunctor k G).mapHomologicalComplex _).map φ) n ≫
        (resolutionIso hC' hG' n).hom =
      (resolutionIso hC hG n).hom ≫
        map (MonoidHom.id G) (HomologicalComplex.cyclesMap φ 0) n := by
  have h := (cohomologicalFunctor k G).resolutionIso_naturality hC hG hC' hG' φ n
  have h' := congrArg (HomologicalComplex.homologyMap · n)
    ((NatIso.mapHomologicalComplex (functorZeroIso k G) (ComplexShape.up ℕ)).inv.naturality φ)
  simp only [HomologicalComplex.homologyMap_comp] at h'
  refine (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) h').trans ?_)
  refine (Category.assoc _ _ _).trans ((congrArg (_ ≫ ·) h).trans ?_)
  exact (Category.assoc _ _ _).symm

end groupCohomology

namespace Rep

theorem exact_iff (S : ShortComplex (Rep k G)) :
    S.Exact ↔ ∀ x : S.X₂, S.g.hom x = 0 → ∃ y : S.X₁, S.f.hom y = x :=
  (S.exact_map_iff_of_faithful (forget₂ (Rep k G) (ModuleCat k))).symm.trans
    (ShortComplex.moduleCat_exact_iff _)

theorem exactAt_iff (C : CochainComplex (Rep k G) ℕ) (n : ℕ) :
    C.ExactAt (n + 1) ↔
      ∀ x : C.X (n + 1), (C.d (n + 1) (n + 2)).hom x = 0 → ∃ y : C.X n, (C.d n (n + 1)).hom y = x :=
  (C.exactAt_iff' n (n + 1) (n + 2) (by simp) (by simp)).trans (exact_iff _)

/-- An averaging operator on a representation `A`: a linear map from all functions `G → A` to `A`
that sends the constant function at `a` to `a` and commutes with `G`, where `g` sends a function
`a` to `γ ↦ g a(g⁻¹ γ)`. -/
structure Averaging (A : Rep k G) where
  /-- The average of a function. -/
  avg : (G → A) →ₗ[k] A
  avg_const (a : A) : avg (fun _ => a) = a
  avg_smul (g : G) (a : G → A) : A.ρ g (avg a) = avg fun γ => A.ρ g (a (g⁻¹ * γ))

end Rep

namespace groupCohomology

variable {C : CochainComplex (Rep k G) ℕ} {B : Rep k G} (ε : B ⟶ C.X 0)

/-- An injective map onto the kernel of `C⁰ → C¹` identifies its source with that kernel. -/
noncomputable def cyclesZeroIso (hε : Function.Injective ε.hom) (w : ε ≫ C.d 0 1 = 0)
    (h : ∀ x : C.X 0, (C.d 0 1).hom x = 0 → ∃ b : B, ε.hom b = x) : B ≅ C.cycles 0 :=
  haveI : Mono ε := (Rep.mono_iff_injective ε).2 hε
  have hS : (ShortComplex.mk ε (C.d 0 1) w).Exact := (Rep.exact_iff _).2 h
  haveI : Mono (ShortComplex.mk ε (C.d 0 1) w).f := this
  hS.fIsKernel.conePointUniqueUpToIso (C.cyclesIsKernel 0 1 (by simp))

/-- If `0 → B → C⁰ → C¹ → ⋯` is exact and the `Cⁿ` are acyclic, then the cohomology of the
complex of invariants of `C` is `H^n(G; B)`. -/
noncomputable def augmentedResolutionIso (hC : ∀ n, C.ExactAt (n + 1))
    (hG : ∀ i j, IsZero (groupCohomology (C.X j) (i + 1))) (hε : Function.Injective ε.hom)
    (w : ε ≫ C.d 0 1 = 0) (h : ∀ x : C.X 0, (C.d 0 1).hom x = 0 → ∃ b : B, ε.hom b = x)
    (n : ℕ) : (invariantsComplex C).homology n ≅ groupCohomology B n :=
  resolutionIso hC hG n ≪≫ (functor k G n).mapIso (cyclesZeroIso ε hε w h).symm

end groupCohomology

namespace Fin

variable {α : Type*} {n : ℕ} (op : α → α → α) (a : α) (g : Fin (n + 1) → α)

theorem contractNth_zero_cons :
    contractNth 0 op (cons a g : Fin (n + 2) → α) = cons (op a (g 0)) (tail g) := by
  funext i
  refine Fin.cases ?_ (fun i => ?_) i
  · simp [contractNth]
  · simp [contractNth, tail]

theorem contractNth_succ_cons (j : Fin (n + 1)) :
    contractNth j.succ op (cons a g : Fin (n + 2) → α) = cons a (contractNth j op g) := by
  funext i
  refine Fin.cases ?_ (fun i => ?_) i
  · simp [contractNth]
  · simp [contractNth]

end Fin

namespace groupCohomology

open HomologicalComplex

variable {A : Rep k G} (P : A.Averaging)

/-- The contracting homotopy defined by an averaging operator. -/
noncomputable def averagingHomotopy {n : ℕ} (f : (Fin (n + 1) → G) → A) (g : Fin n → G) : A :=
  P.avg fun γ => A.ρ γ (f (Fin.cons γ⁻¹ g))

theorem d_averagingHomotopy {n : ℕ} (f : (Fin (n + 1) → G) → A)
    (hf : inhomogeneousCochains.d A (n + 1) f = 0) :
    inhomogeneousCochains.d A n (averagingHomotopy P f) = f := by
  funext g
  have h (γ : G) : A.ρ γ (f (Fin.cons (γ⁻¹ * g 0) (Fin.tail g))) + ∑ j : Fin (n + 1),
      (-1 : k) ^ ((j : ℕ) + 1) • A.ρ γ (f (Fin.cons γ⁻¹ (Fin.contractNth j (· * ·) g))) = f g := by
    have h₀ := (congrArg (A.ρ γ) (congrFun hf (Fin.cons γ⁻¹ g))).trans (map_zero (A.ρ γ))
    rw [inhomogeneousCochains.d_hom_apply, Fin.sum_univ_succ, Fin.contractNth_zero_cons] at h₀
    simp only [Fin.contractNth_succ_cons, Fin.cons_zero, Fin.cons_succ, map_add, map_sum,
      map_smul] at h₀
    rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel, map_one, Module.End.one_apply] at h₀
    rw [← sub_eq_zero, ← neg_eq_zero, ← h₀]
    simp only [Fin.val_zero, Fin.val_succ, pow_succ, pow_zero]
    simp only [mul_neg, mul_one, neg_neg, neg_smul, one_smul, Finset.sum_neg_distrib]
    abel
  rw [inhomogeneousCochains.d_hom_apply]
  unfold averagingHomotopy
  rw [P.avg_smul]
  simp only [← map_smul, ← map_sum, ← map_add]
  refine Eq.trans (congrArg P.avg (funext fun γ => ?_)) (P.avg_const (f g))
  refine Eq.trans ?_ (h γ)
  rw [Pi.add_apply, Finset.sum_apply]
  refine congrArg (· + _) ?_
  rw [← Module.End.mul_apply, ← map_mul, mul_inv_cancel_left, mul_inv_rev, inv_inv]
  rfl

include P in
/-- A representation with an averaging operator has no cohomology in positive degrees. -/
theorem isZero_of_averaging (n : ℕ) : IsZero (groupCohomology A (n + 1)) := by
  refine @ModuleCat.isZero_of_subsingleton _ _ _ ⟨fun x y => ?_⟩
  suffices h : ∀ x : groupCohomology A (n + 1), x = 0 from (h x).trans (h y).symm
  intro x
  obtain ⟨x, rfl⟩ := homologyπ_surjective _ (n + 1) x
  have h₀ := (inhomogeneousCochains A).d_iCycles (n + 1) (n + 2) x
  rw [inhomogeneousCochains.d_def] at h₀
  have h := d_averagingHomotopy P _ h₀
  rw [← inhomogeneousCochains.d_def] at h
  rw [← iCycles_injective _ _ ((iCycles_toCycles _ n (n + 1) _).trans h)]
  exact homologyπ_toCycles _ _ _ _

end groupCohomology
