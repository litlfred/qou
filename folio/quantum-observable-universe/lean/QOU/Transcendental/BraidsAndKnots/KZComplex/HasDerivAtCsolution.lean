import QOU.Transcendental.BraidsAndKnots.KZComplex.IsUnitCpowA
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 5 of 11: `hasDerivAt_csolution`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_csolution
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


/-- **The complex local solution** `G(z) = H(z) z^A` on the slit disc. -/
theorem hasDerivAt_csolution {M H : ℕ → R} {r : ℝ} (hbM : BoundedOn M r) (hbH : BoundedOn H r)
    (hH : IsFormalGauge M H) {z : ℂ} (hz0 : z ∈ Complex.slitPlane) (hz : ‖z‖ < r) :
    HasDerivAt (fun u => cseries H u * cpowA (M 0) u)
      (z⁻¹ • (cseries M z * (cseries H z * cpowA (M 0) z))) z := by
  have hd := (hasDerivAt_cseries hbH hz).mul (hasDerivAt_cpowA (M 0) hz0)
  convert hd using 1
  have hg := gauge_cseries hbM hbH hH hz
  rw [← smul_deriv_cseries] at hg
  rw [← mul_assoc, ← hg, add_mul, smul_add, smul_mul_assoc, smul_smul,
    inv_mul_cancel₀ (Complex.slitPlane_ne_zero hz0), one_smul, mul_smul_comm, mul_assoc]


end QOU.KZ.KZComplex
