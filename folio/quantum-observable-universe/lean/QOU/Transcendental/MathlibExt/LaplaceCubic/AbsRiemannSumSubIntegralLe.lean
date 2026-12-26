/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# Left Riemann sums against the integral: `|hΣ g(x₀+kh) − ∫ g| ≤ h ∫ |g′|`

For `g` with a continuous derivative `g′` on `[x₀, x₀+nh]` (`h > 0`):

  `|h · Σ_{k<n} g(x₀ + kh) − ∫_{x₀}^{x₀+nh} g| ≤ h · ∫_{x₀}^{x₀+nh} |g′|`.

On one cell, `|g(x) − g(x₀+kh)| ≤ ∫_cell |g′|` by the fundamental theorem of calculus; integrate
over the cell and sum. This is the lattice step from the saddle sum `Σ_k` to the Laplace integral
(`LaplaceCubic.abs_lattice_laplace_cubic_le`).

Archimedean step: T3 abs_riemann_sum_sub_integral_le
-/

namespace MathlibExt

open MeasureTheory Set intervalIntegral

theorem abs_riemann_sum_sub_integral_le {g g' : ℝ → ℝ} {x₀ h : ℝ} (hh : 0 < h) (n : ℕ)
    (hd : ∀ x ∈ Icc x₀ (x₀ + n * h), HasDerivAt g (g' x) x)
    (hc : ContinuousOn g' (Icc x₀ (x₀ + n * h))) :
    |h * (∑ k ∈ Finset.range n, g (x₀ + k * h)) - ∫ x in x₀..(x₀ + n * h), g x|
      ≤ h * ∫ x in x₀..(x₀ + n * h), |g' x| := by
  induction n with
  | zero => simp
  | succ n ih =>
    set y := x₀ + n * h with hy
    have hy1 : x₀ + ((n + 1 : ℕ) : ℝ) * h = y + h := by rw [hy]; push_cast; ring
    have hx₀y : x₀ ≤ y := by
      have : (0:ℝ) ≤ n * h := by positivity
      rw [hy]; linarith
    have hsub : Icc x₀ y ⊆ Icc x₀ (x₀ + ((n + 1 : ℕ) : ℝ) * h) :=
      Icc_subset_Icc le_rfl (by rw [hy1]; linarith)
    have hcell : Icc y (y + h) ⊆ Icc x₀ (x₀ + ((n + 1 : ℕ) : ℝ) * h) :=
      Icc_subset_Icc hx₀y (by rw [hy1])
    have ih' := ih (fun x hx => hd x (hsub hx)) (hc.mono hsub)
    -- integrability
    have hgc : ContinuousOn g (Icc x₀ (x₀ + ((n + 1 : ℕ) : ℝ) * h)) :=
      fun x hx => (hd x hx).continuousAt.continuousWithinAt
    have hyh : y ≤ y + h := by linarith
    have iG1 : IntervalIntegrable g volume x₀ y :=
      (hgc.mono hsub).intervalIntegrable_of_Icc hx₀y
    have iG2 : IntervalIntegrable g volume y (y + h) :=
      (hgc.mono hcell).intervalIntegrable_of_Icc hyh
    have iD1 : IntervalIntegrable (fun x => |g' x|) volume x₀ y :=
      ((hc.mono hsub).abs).intervalIntegrable_of_Icc hx₀y
    have iD2 : IntervalIntegrable (fun x => |g' x|) volume y (y + h) :=
      ((hc.mono hcell).abs).intervalIntegrable_of_Icc hyh
    set M := ∫ x in y..(y + h), |g' x| with hM
    -- one cell
    have hpt : ∀ x ∈ Icc y (y + h), |g x - g y| ≤ M := by
      intro x hx
      have hxy : Icc y x ⊆ Icc y (y + h) := Icc_subset_Icc le_rfl hx.2
      have hft : ∫ t in y..x, g' t = g x - g y := by
        apply integral_eq_sub_of_hasDerivAt
        · intro t ht; rw [uIcc_of_le hx.1] at ht; exact hd t (hcell (hxy ht))
        · exact ((hc.mono hcell).mono hxy).intervalIntegrable_of_Icc hx.1
      rw [← hft]
      calc |∫ t in y..x, g' t| ≤ ∫ t in y..x, |g' t| := abs_integral_le_integral_abs hx.1
        _ ≤ M := by
          apply integral_mono_interval le_rfl hx.1 hx.2
          · exact Filter.Eventually.of_forall fun t => abs_nonneg _
          · exact iD2
    have hcellb : |(∫ x in y..(y + h), g x) - h * g y| ≤ h * M := by
      have e : (∫ x in y..(y + h), g x) - h * g y = ∫ x in y..(y + h), (g x - g y) := by
        rw [intervalIntegral.integral_sub iG2 intervalIntegrable_const,
          intervalIntegral.integral_const, smul_eq_mul]; ring
      rw [e]
      calc |∫ x in y..(y + h), (g x - g y)| ≤ ∫ x in y..(y + h), |g x - g y| :=
            abs_integral_le_integral_abs hyh
        _ ≤ ∫ _x in y..(y + h), M := by
            apply integral_mono_on hyh
            · exact ((((hgc.mono hcell).sub continuousOn_const).abs)).intervalIntegrable_of_Icc hyh
            · exact intervalIntegrable_const
            · exact hpt
        _ = h * M := by rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    -- sum
    rw [hy1, Finset.sum_range_succ, ← integral_add_adjacent_intervals iG1 iG2,
      ← integral_add_adjacent_intervals iD1 iD2]
    have : h * (∑ k ∈ Finset.range n, g (x₀ + k * h) + g y)
        - ((∫ x in x₀..y, g x) + ∫ x in y..(y + h), g x)
        = (h * (∑ k ∈ Finset.range n, g (x₀ + k * h)) - ∫ x in x₀..y, g x)
          - ((∫ x in y..(y + h), g x) - h * g y) := by ring
    rw [this, mul_add]
    exact (abs_sub _ _).trans (add_le_add ih' hcellb)

end MathlibExt
