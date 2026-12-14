import QOU.Transcendental.Observations.QCltBerryEsseenCited
import QOU.Observations.QCltMarkovTreeBound
import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.LinearAlgebra.Lagrange
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovSpectralMeasure`, step 1 of 21: `iterate_deriv_mul`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 iterate_deriv_mul
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure

open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

/-! The spectral weights and the Lagrange expansion are algebraic (any field) and live in
`QOU.Core.LagrangeSpectralWeight`; they are re-exported here under their old names. -/
export QOU.Core.LagrangeSpectralWeight (specWeight aeval_eq_sum phi_aeval phi_sq_nonneg)

/-! ## 1. Leibniz rule and the cumulant–moment recursion for a law with an entire mgf -/

section Cumulants

/-- General Leibniz rule for iterated derivatives of smooth real functions. -/
theorem iterate_deriv_mul {f g : ℝ → ℝ} (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g) (n : ℕ) :
    deriv^[n] (fun x => f x * g x) = fun x =>
      ∑ ij ∈ antidiagonal n, (n.choose ij.1 : ℝ) * (deriv^[ij.1] f x * deriv^[ij.2] g x) := by
  have hdf : ∀ k, Differentiable ℝ (deriv^[k] f) := fun k =>
    (hf.iterate_deriv k).differentiable (by simp)
  have hdg : ∀ k, Differentiable ℝ (deriv^[k] g) := fun k =>
    (hg.iterate_deriv k).differentiable (by simp)
  induction n with
  | zero => funext x; simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    funext x
    have key := sum_antidiagonal_choose_succ_nsmul (M := ℝ)
      (fun i j => deriv^[i] f x * deriv^[j] g x) n
    simp only [nsmul_eq_mul] at key
    rw [key]
    rw [deriv_fun_sum (fun ij _ => ((hdf ij.1 x).mul (hdg ij.2 x)).const_mul _)]
    rw [← sum_add_distrib]
    refine sum_congr rfl fun ⟨i, j⟩ hij => ?_
    dsimp only
    have hd : HasDerivAt (fun y => (n.choose i : ℝ) * (deriv^[i] f y * deriv^[j] g y))
        ((n.choose i : ℝ) * (deriv (deriv^[i] f) x * deriv^[j] g x
          + deriv^[i] f x * deriv (deriv^[j] g) x)) x :=
      ((hdf i x).hasDerivAt.mul (hdg j x).hasDerivAt).const_mul _
    rw [hd.deriv, n.choose_symm_of_eq_add (mem_antidiagonal.1 hij).symm,
      Function.iterate_succ_apply', Function.iterate_succ_apply']
    ring

end Cumulants
end QOU.Observations.QCltMarkovSpectralMeasure
