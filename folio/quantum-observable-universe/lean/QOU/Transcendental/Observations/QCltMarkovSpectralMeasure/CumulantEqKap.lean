import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.IterateDerivMul

/-!
# `QCltMarkovSpectralMeasure`, step 2 of 21: `cumulant_eq_kap`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 cumulant_eq_kap
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Cumulants

/-- **Cumulants of a law with an everywhere-finite mgf are the moment-recursion cumulants.**
If `x ↦ e^{tx}` is `μ`-integrable for every real `t`, then for every `r`
`cumulant μ r = kap (k ↦ ∫ x^k dμ) r`. -/
theorem cumulant_eq_kap (μ : Measure ℝ) [IsProbabilityMeasure μ]
    (hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) (r : ℕ) :
    cumulant μ r = kap (fun k => ∫ x, x ^ k ∂μ) r := by
  have hI : interior (integrableExpSet id μ) = Set.univ := by
    have : integrableExpSet id μ = Set.univ := Set.eq_univ_of_forall fun t => hexp t
    rw [this, interior_univ]
  have hM : ContDiff ℝ ∞ (mgf id μ) :=
    AnalyticOnNhd.contDiff (fun t _ => analyticAt_mgf (by rw [hI]; trivial))
  have hK : ContDiff ℝ ∞ (cgf id μ) :=
    AnalyticOnNhd.contDiff (fun t _ => analyticAt_cgf (by rw [hI]; trivial))
  have hMK : ∀ t, mgf id μ t = Real.exp (cgf id μ t) := fun t => (exp_cgf (hexp t)).symm
  have hdM : deriv (mgf id μ) = fun t => deriv (cgf id μ) t * mgf id μ t := by
    funext t
    have hKd : DifferentiableAt ℝ (cgf id μ) t := (hK.differentiable (by simp)) t
    rw [show mgf id μ = fun t => Real.exp (cgf id μ t) from funext hMK,
      (hKd.hasDerivAt.exp).deriv]
    ring
  have hdK : ContDiff ℝ ∞ (deriv (cgf id μ)) := by
    have := hK.iterate_deriv 1; simpa using this
  have hmom : ∀ k, iteratedDeriv k (mgf id μ) 0 = ∫ x, x ^ k ∂μ := by
    intro k
    rw [iteratedDeriv_mgf_zero (by rw [hI]; trivial)]
    rfl
  refine (kap_eq_of_rec (fun k => ∫ x, x ^ k ∂μ) (fun k => cumulant μ k) ?_ ?_ ?_ r).symm
  · simp [cumulant, cgf_zero]
  · simp
  · intro r
    (try dsimp only)
    rw [← hmom, iteratedDeriv_succ', hdM, iteratedDeriv_eq_iterate,
      iterate_deriv_mul hdK hM r]
    refine sum_congr rfl fun ⟨i, j⟩ _ => ?_
    dsimp only
    rw [← hmom, iteratedDeriv_eq_iterate, cumulant, iteratedDeriv_eq_iterate,
      Function.iterate_succ_apply]
    ring

end Cumulants

end QOU.Observations.QCltMarkovSpectralMeasure
