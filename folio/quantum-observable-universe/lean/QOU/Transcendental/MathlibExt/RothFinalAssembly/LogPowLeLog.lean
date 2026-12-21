import QOU.Transcendental.MathlibExt.RothIntegerChain
import QOU.Transcendental.MathlibExt.RothIntegerChain.RothContradictionInt
import QOU.Transcendental.MathlibExt.RothNormalisation
import QOU.Transcendental.MathlibExt.RothSiegelBound
import Mathlib.RingTheory.Localization.Integral
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic

/-!
# `RothFinalAssembly`, step 1 of 3: `log_pow_le_log`

Split from `QOU.Transcendental.MathlibExt.RothFinalAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.MathlibExt.RothFinalAssembly`. Names and namespaces are unchanged.

Archimedean step: `log_pow_le_log`
-/

set_option autoImplicit false



open NumberField Finset

-- The same local instance Mathlib's own `SiegelsLemma` uses: `auxMatrixInt`'s sup norm, which
-- `siegelHeight` is defined from, needs a `Norm` on matrices.

namespace MvPolynomial

section Logs

/-- `H^k ≤ N`, in logs.  The selection's new clause, made usable. -/
theorem log_pow_le_log {Hh N k : ℕ} (hH : 2 ≤ Hh) (hpow : Hh ^ k ≤ N) :
    (k : ℝ) * Real.log Hh ≤ Real.log N := by
  have hHpos : (0 : ℝ) < (Hh : ℝ) := by
    have : 0 < Hh := by omega
    exact_mod_cast this
  have hcast : ((Hh : ℝ)) ^ k ≤ (N : ℝ) := by exact_mod_cast hpow
  have h := Real.log_le_log (by positivity) hcast
  rwa [Real.log_pow] at h

end Logs
end MvPolynomial
