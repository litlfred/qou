import HeckeTemperleyLieb.TLPositiveTraceRealParameter
import Mathlib.Analysis.Complex.Order

/-!
# A strictly positive Markov trace over `ℂ` exists exactly when `q` is real

The statements of `HeckeTemperleyLieb.TLPositiveTraceReality` and
`HeckeTemperleyLieb.TLPositiveTraceRealParameter` at `F = ℝ`, `K = ℂ` with complex conjugation. The proof is an instance of the
statement over ordered commutative rings; no analysis is used.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25
-/

namespace QOU.HeckeTemperleyLieb.TLPositiveTraceComplex

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open scoped ComplexOrder

theorem zero_le_ofReal (x : ℝ) : 0 ≤ Complex.ofRealHom x ↔ 0 ≤ x := by simp

theorem exists_ofReal (a : ℂ) (ha : star a = a) : ∃ x, Complex.ofRealHom x = a :=
  ⟨a.re, Complex.conj_eq_iff_re.mp ha⟩

theorem isUnit_of_pos (x : ℝ) (hx : 0 < x) : IsUnit x := hx.ne'.isUnit

variable {q qi ε : ℂ} (hq : q * qi = 1) (hε : (q + qi) * ε = 1) (hδ : star (q + qi) = q + qi)

include hq hε in
/-- **Over `ℂ`.** If a Markov trace is positive on every number of strands, then `q` is real, or
`q ^ (2k) = 1` for some `k ≥ 3` and on `k - 1` strands there is a `p ≠ 0` with
`τ (rev p · p) = 0`. A strictly positive Markov trace exists exactly when `q` is real. -/
theorem positive_trace_and_real_q :
    (∀ T : MarkovTower (q + qi) ε, (∀ n, Positive T hδ n) → star q = q ∨
      ∃ n, q ^ (2 * (n + 3)) = 1 ∧
        ∃ p : TLFin ℂ (q + qi) (n + 1), p ≠ 0 ∧ T.τ (n + 1) (rev hδ p * p) = 0) ∧
    ((∃ T : MarkovTower (q + qi) ε, StrictlyPositive T hδ) ↔ star q = q) :=
  positive_trace_and_real_parameter Complex.ofRealHom zero_le_ofReal exists_ofReal isUnit_of_pos
    hq hε hδ

end QOU.HeckeTemperleyLieb.TLPositiveTraceComplex
