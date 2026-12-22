import QOU.Nuclear.TransferMatrixNoSurfaceTerm
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Archimedean `Real.log` & `A^{2/3}` wrappers for `TransferMatrixNoSurfaceTerm`

Archimedean step: T3 `spectral_ratio_tendsto`. The remaining 4 statement(s) of this file are one per module in the `TransferMatrixNoSurfaceTermReal/` chain; import `QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal.CumulantSumNoSurfaceTerm` for all of them.

-/

namespace QOU.Nuclear.TransferMatrixNoSurfaceTerm

open Filter Topology Finset

/-- **Spectral sum with a dominant term.** `Z_A / λ₀^A → c₀`. -/
theorem spectral_ratio_tendsto {m : ℕ} (c lam : Fin m → ℝ) (i₀ : Fin m) (hlam : 0 < lam i₀)
    (hdom : ∀ i, i ≠ i₀ → |lam i| < lam i₀) :
    Tendsto (fun A : ℕ => (∑ i, c i * lam i ^ A) / lam i₀ ^ A) atTop (𝓝 (c i₀)) := by
  have hterm : ∀ i, Tendsto (fun A : ℕ => c i * (lam i / lam i₀) ^ A) atTop
      (𝓝 (if i = i₀ then c i₀ else 0)) := by
    intro i
    split_ifs with h
    · subst h
      simp [div_self hlam.ne']
    · have hr : |lam i / lam i₀| < 1 := by
        rw [abs_div, abs_of_pos hlam, div_lt_one hlam]
        exact hdom i h
      simpa using (tendsto_pow_atTop_nhds_zero_of_abs_lt_one hr).const_mul (c i)
  have hsum := tendsto_finset_sum (s := (univ : Finset (Fin m))) fun i _ => hterm i
  simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true] at hsum
  refine hsum.congr fun A => ?_
  rw [Finset.sum_div]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [div_pow, mul_div_assoc]


end QOU.Nuclear.TransferMatrixNoSurfaceTerm
