import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import QOU.Core.GrothendieckPeriodConjecture

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge

open Polynomial QOU.Core.GrothendieckPeriod

section FieldProtonPinLock

end FieldProtonPinLock

/-! ## §2 — `(SC2)` Pure Tate Collapses (`Algebra.trdeg = 1`), Baker Prime Logs & Rational Cosine Exclusion -/
/-- Transcendence over `ℚ` is preserved under the canonical embedding `ℝ ↪ ℂ`. -/
theorem transcendental_complex_of_real {x : ℝ} (hx : Transcendental ℚ x) :
    Transcendental ℚ (x : ℂ) := by
  rintro ⟨p, hp_ne, hp_eval⟩
  apply hx
  refine ⟨p, hp_ne, ?_⟩
  have hhom : Polynomial.aeval (x : ℂ) p = ((Polynomial.aeval x p : ℝ) : ℂ) := by
    simpa using (Polynomial.aeval_algHom_apply (IsScalarTower.toAlgHom ℚ ℝ ℂ) x p)
  rw [hhom] at hp_eval
  exact Complex.ofReal_eq_zero.mp hp_eval

/-- Algebraicity over `ℚ` descends along `ℝ ↪ ℂ`: `IsAlgebraic ℚ (x : ℂ) → IsAlgebraic ℚ x`. -/
theorem isAlgebraic_real_of_complex {x : ℝ} (hx : IsAlgebraic ℚ (x : ℂ)) :
    IsAlgebraic ℚ x := by
  by_contra htr
  exact transcendental_complex_of_real htr hx

/-! ## §3 — Master Conditional `ℝ`/`ℂ` Discharge of `q₀^{(p)}` Transcendence & `cds1` under GPC -/
end QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge

