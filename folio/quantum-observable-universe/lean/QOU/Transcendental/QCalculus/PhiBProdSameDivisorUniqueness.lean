import QOU.Transcendental.QCalculus.FaddeevUniquenessCapstone
import QOU.Transcendental.QCalculus.PhiBProdHrRatio
import QOU.Transcendental.QCalculus.PhiBProdLociDensity
import QOU.Transcendental.QCalculus.PhiBProdZeroIsolation.PhiBProdOrderNeTop

/-!
# `Φ_b` is determined up to a constant by its shift equations and its divisor

The two shift equations alone do not determine `Φ_b`: multiplying a solution by
any function with periods `ib` and `i/b` gives another solution. Fixing the zeros
and poles removes that freedom. If `Φ₁` solves the same equations and has the
same order as `phiBProd` at every point, then `Φ₁ / phiBProd` has no zeros or
poles left, so it is entire. It is also doubly periodic, and an entire doubly
periodic function is constant.

No growth bound is assumed; this is the companion of
`PhiBProdLociDensity.phiBProd_uniqueUpToScalar_of_normalForm`, which assumes a
growth bound and nothing about the divisor. `faddeevPhi_proportional_of_same_divisor`
gives the general reduction, and its remaining hypotheses (non-vanishing order,
agreement with the pointwise quotient, dense periodicity loci) are proved here
for `phiBProd`.

Archimedean step: T3 phiBProd_uniqueUpToScalar_of_same_divisor

  -- Ref: [volkov2005] §1 (common meromorphic solutions of the two shift
  --   equations agree up to an elliptic factor)
  -- Ref: [leitner2026] bean qou-cons (the selection principle, divisor form)
-/

open Complex Set
open QOU.MathlibExt.PhiBProd
open QOU.MathlibExt.FaddeevQuantumDilogarithm
open QOU.QBeta.PhiBProdProductConvergence
open QOU.QBeta.PhiBProdDivisor

namespace QOU.QBeta.PhiBProdSameDivisorUniqueness

/-- **Uniqueness from the divisor.** Let `Φ₁` be a solution of the two shift
equations at `b = substrateB t`, in meromorphic normal form, with the same order
as `phiBProd b` at every point. Then `Φ₁` is a constant multiple of `phiBProd b`
wherever the latter is nonzero. -/
theorem phiBProd_uniqueUpToScalar_of_same_divisor {t : ℝ} (ht : 0 < t) {Φ₁ : ℂ → ℂ}
    [FaddeevPhi (substrateB t) Φ₁] (hNF : MeromorphicNFOn Φ₁ Set.univ)
    (hsame : ∀ z, meromorphicOrderAt Φ₁ z
      = meromorphicOrderAt (phiBProd (substrateB t)) z) :
    ∃ c, ∀ z, phiBProd (substrateB t) z ≠ 0 →
      Φ₁ z = c * phiBProd (substrateB t) z := by
  haveI : FaddeevPhi (substrateB t) (phiBProd (substrateB t)) :=
    faddeevPhi_phiBProd_substrate ht
  have hre := substrateB_re_pos ht
  have hβ : 0 < ((substrateB t) ^ 2).im := substrateB_sq_im_pos ht
  generalize substrateB t = b at *
  have hb : b ≠ 0 := by rintro rfl; simp at hre
  have hmer := phiBProd_meromorphicOn b hβ
  have hratio : ∀ z, phiBProd b z ≠ 0 →
      toMeromorphicNFOn (Φ₁ / phiBProd b) univ z = Φ₁ z / phiBProd b z := by
    intro z hz
    have hana := PhiBProdHrRatio.phiBProd_analyticAt_of_ne_zero b z hβ hz
    have hΦ₁ : AnalyticAt ℂ Φ₁ z :=
      (hNF (mem_univ z)).meromorphicOrderAt_nonneg_iff_analyticAt.mp
        (hsame z ▸ hana.meromorphicOrderAt_nonneg)
    rw [toMeromorphicNFOn_eq_toMeromorphicNFAt (hNF.meromorphicOn.div hmer) (mem_univ z),
      toMeromorphicNFAt_eq_self.mpr (hΦ₁.div hana hz).meromorphicNFAt]
    rfl
  have hZ := PhiBProdLociDensity.phiBProd_zeros_countable b hβ hb
  refine FaddeevUniquenessCapstone.faddeevPhi_proportional_of_same_divisor
    hβ.ne' hNF.meromorphicOn hmer
    (PhiBProdZeroIsolation.phiBProd_order_ne_top b hβ) hsame hratio
    (PeriodicDense.dense_compl_of_countable
      (((PhiBProdLociDensity.primaryPrefactor_zeros_countable b hb).union hZ).union
        (PhiBProdLociDensity.phiBProd_shift_zeros_countable b (I * b) hβ hb)))
    (PeriodicDense.dense_compl_of_countable
      (((PhiBProdLociDensity.dualPrefactor_zeros_countable b hb).union hZ).union
        (PhiBProdLociDensity.phiBProd_shift_zeros_countable b (I / b) hβ hb)))
    (fun z hz => ?_) (fun z hz => ?_) <;>
  · simp only [mem_compl_iff, mem_union, mem_setOf_eq, not_or] at hz
    exact ⟨hz.1.1, hz.1.2, hz.2⟩

end QOU.QBeta.PhiBProdSameDivisorUniqueness
