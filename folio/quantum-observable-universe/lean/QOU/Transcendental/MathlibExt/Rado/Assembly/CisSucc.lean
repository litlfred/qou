/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PiZeroNeOne
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# From a cell structure to a triangulation: `cis_succ`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `cis_succ`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-! ### Boundary points of a cell (Claim A) -/

theorem cis_succ {m : ℕ} (hm : 0 < m) (i : Fin m) :
    cis (((Fan.succ hm i : ℕ) : ℝ) * Fan.α m) = cis ((((i : ℕ) : ℝ) + 1) * Fan.α m) := by
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  by_cases h : (i : ℕ) + 1 < m
  · simp [Fan.succ, Nat.mod_eq_of_lt h]
  · have him : (i : ℕ) + 1 = m := by have := i.isLt; omega
    have hs : (Fan.succ hm i : ℕ) = 0 := by simp [Fan.succ, him]
    rw [hs]
    have : (((i : ℕ) : ℝ) + 1) = m := by exact_mod_cast him
    rw [this, Fan.α, mul_div_cancel₀ _ hm']
    simp only [cis, Nat.cast_zero, zero_mul, Complex.ofReal_zero, Complex.exp_zero]
    rw [Complex.ofReal_mul, Complex.ofReal_ofNat]
    exact Complex.exp_two_pi_mul_I.symm

end CellStructure

end MathlibExt.Rado
