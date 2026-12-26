import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The coefficients of the dilogarithm, over a field

**Algebraic part, moved out of `QOU.Transcendental.QCalculus.ComplexDilogarithm`**
(per-theorem transcendental strangler, milestone `qou-tnz0`, bean `qou-tnz8`;
`skills/local/qou-lean-rules.md` §7e). Names and namespace are kept; that module imports
this one, so importers are unchanged. The coefficients were stated in `ℂ`; they are the
same elements of any field, and `ℂ` is the instance the power series uses.

* `cLiTwoCoeff n`: `c₀ = 0` and `cₙ = (n²)⁻¹`, the coefficients of `Li₂ z = Σ cₙ zⁿ`;
* `cLiTwoCoeff_zero`, `cLiTwoCoeff_succ`: `c₀ = 0` and `c_{k+1} = ((k + 1)²)⁻¹`.

No `sorry`, no axiom, no analysis.
-/

namespace QOU.MathlibExt

/-- The coefficients of `Li₂` in standard indexing: `c₀ = 0`, `cₙ = 1/n²`. -/
def cLiTwoCoeff {K : Type*} [Field K] (n : ℕ) : K := if n = 0 then 0 else ((n : K) ^ 2)⁻¹

variable {K : Type*} [Field K]

@[simp] theorem cLiTwoCoeff_zero : cLiTwoCoeff (K := K) 0 = 0 := by simp [cLiTwoCoeff]

theorem cLiTwoCoeff_succ (k : ℕ) :
    cLiTwoCoeff (K := K) (k + 1) = (((k : K) + 1) ^ 2)⁻¹ := by
  simp only [cLiTwoCoeff, Nat.succ_ne_zero, if_false]
  push_cast
  ring_nf

end QOU.MathlibExt
