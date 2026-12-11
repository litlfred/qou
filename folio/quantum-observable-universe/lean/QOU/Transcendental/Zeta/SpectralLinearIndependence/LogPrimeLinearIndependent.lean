import QOU.Core.SpectralLISimple
import QOU.Core.SpectralLIGeneric
import MathlibExt.PrimePowerIndependence
import MathlibExt.MertensEpsZero
import QOU.Transcendental.Zeta.MertensForm
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Localization.Module

/-!
# `log_prime_linearIndependent`

One link of `QOU.Transcendental.Zeta.SpectralLinearIndependence`:
Linear independence on both sides of the explicit formula.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 log_prime_linearIndependent
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- **`log p` are `ℚ`-linearly independent** (the geometric side of the explicit formula).
Exponentiate a relation: `∏ p^{a_p} = 1` in `ℚ`, so every `a_p = 0` by unique factorisation. The
argument is the generic `QOU.Core.SpectralLIGeneric.linearIndependent_rat_of_exp`, applied at
`E = Real.exp`; this is the one archimedean statement of the module (`exp (log p) = p`). -/
theorem log_prime_linearIndependent :
    LinearIndependent ℚ (fun p : Nat.Primes => Real.log ((p : ℕ) : ℝ)) :=
  QOU.Core.SpectralLIGeneric.linearIndependent_rat_of_exp Real.exp Real.exp_zero Real.exp_add _
    fun p => Real.exp_log (by exact_mod_cast p.2.pos)

/-! ## Spectral side: zeros of `ζ` and of Dirichlet `L`-functions -/

end QOU.Transcendental.Zeta.SpectralLinearIndependence
