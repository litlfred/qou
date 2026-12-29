import QOU.Transcendental.MathlibExt.GrossKoblitz.SummableDworkSeries

/-!
# Gross–Koblitz formula: `hasSum_coeff_mul`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 hasSum_coeff_mul
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

/-- The value at `1` of a power series with summable coefficients is multiplicative. -/
theorem hasSum_coeff_mul {f g : PowerSeries E} {u v : E} (hf : HasSum (fun n => PowerSeries.coeff n f) u)
    (hg : HasSum (fun n => PowerSeries.coeff n g) v) :
    HasSum (fun n => PowerSeries.coeff n (f * g)) (u * v) := by
  haveI : NonarchimedeanRing E :=
    { is_nonarchimedean := NonarchimedeanAddGroup.is_nonarchimedean }
  have h := hf.mul_of_nonarchimedean hg
  have h1 := (Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd (A := ℕ)).hasSum_iff.mpr h
  have h2 := h1.sigma fun n => hasSum_fintype _
  convert h2 using 1
  ext n
  rw [PowerSeries.coeff_mul, ← Finset.sum_coe_sort]
  rfl

end MoritaGamma
