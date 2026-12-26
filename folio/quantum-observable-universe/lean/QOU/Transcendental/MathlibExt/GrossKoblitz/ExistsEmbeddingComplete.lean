import QOU.Transcendental.MathlibExt.GrossKoblitz.ExistsComplete

/-!
# Gross–Koblitz formula: `exists_embedding_complete`

One analytic step of the proof of the Gross–Koblitz formula (`QOU.Transcendental.MathlibExt.GrossKoblitz`).

Archimedean step: T2 exists_embedding_complete
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {K : Type*} [CommRing K] [IsDomain K] [Algebra ℤ_[p] K]

/-- `ℤ_p[π]` embeds in a complete ultrametric field over `ℚ_p`. -/
theorem exists_embedding_complete (hpK : (p : K) ≠ 0) {ϖ : K} (hϖ : ϖ ^ (p - 1) = -(p : K))
    {R : Subalgebra ℤ_[p] K} (hR : R = Algebra.adjoin ℤ_[p] ({ϖ} : Set K)) :
    ∃ (E : Type) (_ : NormedField E) (_ : NormedAlgebra ℚ_[p] E) (_ : CompleteSpace E)
      (_ : IsUltrametricDist E) (j : R →+* E),
      Function.Injective j ∧ ∀ x : ℤ_[p], j (algebraMap ℤ_[p] _ x) = intMap p E x := by
  subst hR
  have hinj := algebraMap_injective_of_ne_zero hpK
  have htow : ∀ x : ℤ_[p], algebraMap ℤ_[p] (PadicAlgCl p) x = algebraMap ℚ_[p] (PadicAlgCl p) x :=
    fun x => IsScalarTower.algebraMap_apply ℤ_[p] ℚ_[p] (PadicAlgCl p) x
  have hinj2 : Function.Injective (algebraMap ℤ_[p] (PadicAlgCl p)) :=
    fun x y hxy => Subtype.val_injective ((algebraMap ℚ_[p] (PadicAlgCl p)).injective
      (by rw [htow, htow] at hxy; exact hxy))
  have hint : IsIntegral ℤ_[p] ϖ := by
    refine IsIntegral.of_pow (n := p - 1) (by have := hp.out.one_lt; omega) ?_
    rw [hϖ, ← map_natCast (algebraMap ℤ_[p] K)]
    exact isIntegral_algebraMap.neg
  haveI : Algebra.IsIntegral ℤ_[p] (Algebra.adjoin ℤ_[p] ({ϖ} : Set K)) :=
    Algebra.IsIntegral.adjoin (by rintro _ rfl; exact hint)
  haveI : NoZeroSMulDivisors ℤ_[p] K := by
    haveI : Module.IsTorsionFree ℤ_[p] K := Module.isTorsionFree_iff_algebraMap_injective.mpr hinj
    exact noZeroSMulDivisors_iff_right_eq_zero_of_smul.mpr fun r hr m hm =>
      Module.IsTorsionFree.isSMulRegular (IsRegular.of_ne_zero hr) (show r • m = r • 0 by rw [hm, smul_zero])
  haveI : NoZeroSMulDivisors ℤ_[p] (PadicAlgCl p) := by
    haveI : Module.IsTorsionFree ℤ_[p] (PadicAlgCl p) := Module.isTorsionFree_iff_algebraMap_injective.mpr hinj2
    exact noZeroSMulDivisors_iff_right_eq_zero_of_smul.mpr fun r hr m hm =>
      Module.IsTorsionFree.isSMulRegular (IsRegular.of_ne_zero hr) (show r • m = r • 0 by rw [hm, smul_zero])
  let j₀ : Algebra.adjoin ℤ_[p] ({ϖ} : Set K) →ₐ[ℤ_[p]] PadicAlgCl p := IsAlgClosed.lift
  have hj₀ : Function.Injective j₀ := by
    rw [← AlgHom.coe_toRingHom, RingHom.injective_iff_ker_eq_bot]
    refine Ideal.eq_bot_of_comap_eq_bot (R := ℤ_[p]) ?_
    rw [Ideal.under_def, RingHom.comap_ker]
    refine (RingHom.injective_iff_ker_eq_bot _).mp ?_
    intro x y hxy
    refine hinj2 ?_
    rw [← j₀.commutes, ← j₀.commutes]; exact hxy
  letI : NormedAlgebra ℚ_[p] (PadicAlgCl p) := 
    { (inferInstance : Algebra ℚ_[p] (PadicAlgCl p)) with
      norm_smul_le := fun r x => by
        rw [Algebra.smul_def, norm_mul]
        exact (congrArg (· * ‖x‖) (PadicAlgCl.norm_extends p r)).le }
  obtain ⟨E, _, _, _, _, i, hi⟩ := exists_complete (p := p) (A := PadicAlgCl p)
  refine ⟨E, _, ‹_›, ‹_›, ‹_›, i.comp j₀.toRingHom, i.injective.comp hj₀, fun x => ?_⟩
  exact (congrArg i ((j₀.commutes x).trans (htow x))).trans (hi x)

end MoritaGamma
