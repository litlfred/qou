import QOU.Transcendental.MathlibExt.GrossKoblitz.HasSumCoeffMul

/-!
# Gross–Koblitz formula: `hasSum_coeff_pow`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 hasSum_coeff_pow
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

theorem hasSum_coeff_pow {f : PowerSeries E} {u : E} (hf : HasSum (fun n => PowerSeries.coeff n f) u)
    (m : ℕ) : HasSum (fun n => PowerSeries.coeff n (f ^ m)) (u ^ m) := by
  induction m with
  | zero =>
    rw [pow_zero, pow_zero]
    convert hasSum_ite_eq 0 (1 : E) using 2 with n
    rw [PowerSeries.coeff_one]
  | succ m ih => rw [pow_succ, pow_succ]; exact hasSum_coeff_mul ih hf

end MoritaGamma
