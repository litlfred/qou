/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# `|e^{−u} − e^{−v}| ≤ |u − v|·e^{−m}` when `u, v ≥ m`

The mean-value bound for `t ↦ e^{−t}`, from `1 − e^{−s} ≤ s`. It compares the Laplace integrand
`e^{−N f}` with its Gaussian model `e^{−Nκx²/2}` (`LaplaceCubic.abs_laplace_cubic_le`).

Archimedean step: T3 abs_exp_neg_sub_le
-/

namespace MathlibExt

open Real

theorem abs_exp_neg_sub_le {u v m : ℝ} (hu : m ≤ u) (hv : m ≤ v) :
    |Real.exp (-u) - Real.exp (-v)| ≤ |u - v| * Real.exp (-m) := by
  -- one ordered case
  have key : ∀ {s t : ℝ}, m ≤ s → s ≤ t →
      |Real.exp (-s) - Real.exp (-t)| ≤ |s - t| * Real.exp (-m) := by
    intro s t hs hst
    have h1 : Real.exp (-t) ≤ Real.exp (-s) := Real.exp_le_exp.mpr (by linarith)
    rw [abs_of_nonneg (by linarith), abs_of_nonpos (by linarith)]
    have h2 : Real.exp (-s) - Real.exp (-t) = Real.exp (-s) * (1 - Real.exp (-(t - s))) := by
      rw [mul_sub, mul_one, ← Real.exp_add]; ring_nf
    have h3 : 1 - Real.exp (-(t - s)) ≤ t - s := by
      have := Real.add_one_le_exp (-(t - s)); linarith
    have h4 : 0 ≤ 1 - Real.exp (-(t - s)) := by
      have := Real.exp_le_one_iff.mpr (show -(t - s) ≤ 0 by linarith); linarith
    have h5 : Real.exp (-s) ≤ Real.exp (-m) := Real.exp_le_exp.mpr (by linarith)
    rw [h2]
    calc Real.exp (-s) * (1 - Real.exp (-(t - s))) ≤ Real.exp (-m) * (t - s) :=
          mul_le_mul h5 h3 h4 (Real.exp_pos _).le
      _ = -(s - t) * Real.exp (-m) := by ring
  rcases le_total u v with h | h
  · exact key hu h
  · rw [abs_sub_comm, abs_sub_comm u v]; exact key hv h

end MathlibExt
