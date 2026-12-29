/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.IotaSomeEq
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# From a cell structure to a triangulation: `cis_injOn`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `cis_injOn`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

theorem cis_injOn {m : ℕ} (hm : 0 < m) :
    InjOn (fun i : Fin m => cis (((i : ℕ) : ℝ) * Fan.α m)) univ := by
  intro i _ j _ h
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have ha := Fan.α_pos hm
  simp only [cis] at h
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.1 h
  have hn' : ((i : ℕ) : ℝ) * Fan.α m = ((j : ℕ) : ℝ) * Fan.α m + n * (2 * Real.pi) := by
    have := congrArg Complex.im hn
    simpa [Complex.mul_im, mul_comm] using this
  have hαm : Fan.α m * m = 2 * Real.pi := by unfold Fan.α; field_simp
  rw [← hαm] at hn'
  have hij : ((i : ℕ) : ℝ) = (j : ℕ) + n * m := by
    have := mul_right_cancel₀ ha.ne' (show ((i : ℕ) : ℝ) * Fan.α m = ((j : ℕ) + n * m) * Fan.α m
      by linarith)
    exact this
  have hi := i.isLt; have hj := j.isLt
  have hz : (n : ℝ) = 0 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have : (n : ℝ) ≤ -1 := by
        have h' : n < (0 : ℤ) := by exact_mod_cast h
        exact_mod_cast (show n ≤ (-1 : ℤ) by omega)
      have : ((i : ℕ) : ℝ) < 0 := by
        have hjm : ((j : ℕ) : ℝ) < m := by exact_mod_cast hj
        nlinarith
      exact absurd this (not_lt.2 (by positivity))
    · have : (1 : ℝ) ≤ n := by
        have h' : (0 : ℤ) < n := by exact_mod_cast h
        exact_mod_cast (show (1 : ℤ) ≤ n by omega)
      have : (m : ℝ) ≤ ((i : ℕ) : ℝ) := by
        have : (0 : ℝ) ≤ ((j : ℕ) : ℝ) := by positivity
        nlinarith
      have him : ((i : ℕ) : ℝ) < m := by exact_mod_cast hi
      linarith
  rw [hz, zero_mul, add_zero] at hij
  exact Fin.ext (by exact_mod_cast hij)

end CellStructure

end MathlibExt.Rado
