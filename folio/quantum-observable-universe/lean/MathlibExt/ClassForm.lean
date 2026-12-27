import MathlibExt.GroupCohomologyNaturality
import MathlibExt.GroupHomologyBaseChange
import MathlibExt.RationalKGroup

/-!
# Cohomology classes as linear forms on homology with smaller coefficients

Let `A` be a flat commutative algebra over a commutative ring `k` and let `E` be an injective
`A`-module. Then `H^n(G; E)` is the module of the `k`-linear maps `H_n(G; k) → E`, naturally in the
group `G`: this is the duality `H^n(G; E) ≃ Hom_A(H_n(G; A), E)` and the extension of scalars
`H_n(G; A) = A ⊗ H_n(G; k)`.

* `KTheory.classForm`: the isomorphism.
* `KTheory.classForm_restrict`: naturality.
-/

open CategoryTheory TensorProduct

universe u

namespace KTheory

variable (k A : Type u) [CommRing k] [CommRing A] [Algebra k A] [Module.Flat k A]
  (E : Type u) [AddCommGroup E] [Module k E] [Module A E] [IsScalarTower k A E] [Module.Injective A E]
  {G H : Type u} [Group G] [Group H]

variable (G) in
/-- A class of `H^n(G; E)` as a `k`-linear map `H_n(G; k) → E`. -/
noncomputable def classForm (n : ℕ) : groupCohomology (Rep.trivial A G E) n ≃ₗ[A]
    (groupHomology (Rep.trivial k G k) n →ₗ[k] E) :=
  ((groupCohomology.trivialEquiv (k := A) G E n).trans
    ((groupHomology.baseChangeIso k A G n).toLinearEquiv.congrLeft E A)).trans
      (LinearMap.liftBaseChangeEquiv A).symm

theorem classForm_apply (n : ℕ) (x : groupCohomology (Rep.trivial A G E) n)
    (z : groupHomology (Rep.trivial k G k) n) : classForm k A E G n x z =
      groupCohomology.trivialEquiv (k := A) G E n x
        ((groupHomology.baseChangeIso k A G n).toLinearEquiv.symm ((1 : A) ⊗ₜ[k] z)) := rfl

/-- The isomorphism is natural in the group. -/
theorem classForm_restrict (f : G →* H) (n : ℕ) (x : groupCohomology (Rep.trivial A H E) n)
    (z : groupHomology (Rep.trivial k G k) n) :
    classForm k A E G n (groupCohomology.restrict A f E n x) z =
      classForm k A E H n x (homologyMap k f n z) := by
  rw [classForm_apply, classForm_apply]
  refine (groupCohomology.trivialEquiv_map (k := A) E f n x _).trans (congrArg _ ?_)
  refine (LinearEquiv.eq_symm_apply _).2 ?_
  refine (LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    (groupHomology.baseChangeIso_naturality k A f n)) _).trans ?_
  refine (congrArg ((ModuleCat.baseChange k A).map _).hom
    (LinearEquiv.apply_symm_apply (groupHomology.baseChangeIso k A G n).toLinearEquiv _)).trans rfl

end KTheory
