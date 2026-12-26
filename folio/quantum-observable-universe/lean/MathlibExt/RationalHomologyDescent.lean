import Mathlib.Algebra.Algebra.Rat
import Mathlib.Data.Real.Basic
import MathlibExt.GroupCohomologyNaturality
import MathlibExt.GroupHomologyBaseChange
import MathlibExt.RationalKGroup

/-!
# From real cohomology to rational homology

The real cohomology of a group is the dual of its real homology, and the real homology is the
extension of scalars of the rational homology.

* `GeneralLinear.homologyMap_bijective`: a homomorphism that induces a bijection in real cohomology
  induces a bijection in rational homology.
* `GeneralLinear.finrank_homology_of_bijective`: the dimension of the rational homology.
-/

namespace MathlibExt.GeneralLinear

open Module CategoryTheory

variable {G H : Type} [Group G] [Group H]

theorem homologyMap_real_bijective {f : G →* H} {n : ℕ}
    (h : Function.Bijective (groupCohomology.restrict ℝ f ℝ n)) :
    Function.Bijective (KTheory.homologyMap ℝ f n) := by
  refine LinearMap.dualMap_bijective_iff.1 ?_
  have := Module.injective_of_isSemisimpleRing ℝ ℝ
  let e := groupCohomology.trivialEquiv (k := ℝ) G ℝ n
  let e' := groupCohomology.trivialEquiv (k := ℝ) H ℝ n
  have h₁ : (KTheory.homologyMap ℝ f n).dualMap ∘ e' = e ∘ (groupCohomology.restrict ℝ f ℝ n).hom :=
    funext fun x => LinearMap.ext fun z =>
      (groupCohomology.trivialEquiv_map (k := ℝ) ℝ f n x z).symm
  rw [← Function.Bijective.of_comp_iff _ e'.bijective, h₁]
  exact e.bijective.comp h

/-- **Bijectivity passes from real cohomology to rational homology.** -/
theorem homologyMap_bijective {f : G →* H} {n : ℕ}
    (h : Function.Bijective (groupCohomology.restrict ℝ f ℝ n)) :
    Function.Bijective (KTheory.homologyMap ℚ f n) :=
  (groupHomology.map_bijective_iff_baseChange ℚ ℝ f n).1 (homologyMap_real_bijective h)

/-- The dimension of the rational homology is the dimension of the real cohomology. -/
theorem finrank_homology_of_bijective {B : Type} [AddCommMonoid B] [Module ℝ B]
    [Module.Finite ℝ B] {n : ℕ} (φ : B →ₗ[ℝ] groupCohomology (Rep.trivial ℝ G ℝ) n)
    (h : Function.Bijective φ) :
    Module.Finite ℚ (groupHomology (Rep.trivial ℚ G ℚ) n) ∧
      finrank ℚ (groupHomology (Rep.trivial ℚ G ℚ) n) = finrank ℝ B := by
  let V := groupHomology (Rep.trivial ℚ G ℚ) n
  have := Module.injective_of_isSemisimpleRing ℝ ℝ
  let e : B ≃ₗ[ℝ] Dual ℝ (TensorProduct ℚ ℝ V) :=
    ((LinearEquiv.ofBijective φ h).trans (groupCohomology.trivialEquiv (k := ℝ) G ℝ n)).trans
      (groupHomology.baseChangeIso ℚ ℝ G n).toLinearEquiv.symm.dualMap
  have h₁ : Module.Finite ℝ (TensorProduct ℚ ℝ V) :=
    (finite_dual_iff ℝ).1 (Module.Finite.equiv e)
  refine ⟨?_, ?_⟩
  · refine Module.rank_lt_aleph0_iff.1 ?_
    refine Cardinal.lift_lt_aleph0.1 ?_
    rw [← Module.rank_baseChange (R := ℝ)]
    exact Module.rank_lt_aleph0 ℝ _
  · exact (Module.finrank_baseChange (R := ℝ)).symm.trans
      (Subspace.dual_finrank_eq.symm.trans e.finrank_eq.symm)

end MathlibExt.GeneralLinear
