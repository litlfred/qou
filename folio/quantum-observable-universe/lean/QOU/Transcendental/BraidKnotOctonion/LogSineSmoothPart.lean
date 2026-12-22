/-
# L4-1c(ii) — the smooth part is MONOTONE (bean qou-ph2s, epic qou-u1b5)

Last input of L4-1.  After the exact singular telescope (L4-1c(i)) the
whole remaining content of the second-order log-sine expansion is the
Riemann-sum defect of

    φ(x) := log(2 sin x / x) = log(2 sin x) − log x,   φ(0⁺) = log 2,

which the bean scoped as "a Lipschitz bound across the removable
singularity at 0", with `φ' = cot x − 1/x` (each term singular at 0, the
difference regular) as the expected obstacle.

**That obstacle is avoidable.**  The cell defects do not need a derivative
*bound* — they need a *sign*, and `φ` is strictly antitone on `(0, π)`.
Antitonicity comes from the single inequality `x·cos x < sin x`, proved
here from `ψ(x) = sin x − x·cos x` having `ψ(0) = 0` and
`ψ'(x) = x·sin x > 0`.  No behaviour of `φ` *at* `0` is ever needed: the
first cell is closed off instead by the elementary ceiling
`φ(u) ≤ log 2` (which is just `sin u ≤ u`).

So the pieces this file supplies are:

* `sin_sub_mul_cos_pos` — `x·cos x < sin x` on `(0, π)`;
* `strictAntiOn_phi` — `φ` strictly antitone on `(0, π)`, hence
  `φ(x_j) ≤ φ(u)` for every `u` in the cell `(x_{j−1}, x_j]`: each cell
  defect is `≤ 0`;
* `phi_le_log_two` — `φ(u) ≤ log 2` on `(0, π)`, the surrogate for the
  missing value at `0` that closes the first cell.

Together these squeeze the smooth half between `h·(φ(nh) − log 2)` and `0`
by telescoping — an `O(h)` two-sided bound with no derivative estimate
anywhere.

Archimedean step: T2 smooth_defect_squeeze (the smooth-part squeeze).

Archimedean step: T3 `sin_sub_mul_cos_pos`. The remaining 9 statement(s) of this file are one per module in the `LogSineSmoothPart/` chain; import `QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze` for all of them.
-/

/-
**REDUNDANT (2026-08-19) — L4-1's target was already proved on `main`, stronger,
before this file was written.**

`QOU.Knot.FigureEightVolume.kashaev_log_sum_asymptotic`
(`QOU/Knot/KashaevAsymptotic.lean`, on main since 2026-08-10, sorry-free) gives

    | ∑_{j=1}^{k} log(2 sin(jπ/N))
        − ( −(N/π)·Lob(kπ/N) + ½·log(2N·sin(kπ/N)) + (π/(12N))·cot(kπ/N) ) |
      ≤ 1/(144k²) + (7/12)(π/N)² + (π/N)²/(12·sin²(kπ/N))

— strictly stronger than the L4-1 target this file serves: it identifies the
`O(1/N)` term and its error is effective.  The decomposition L4-1 was organised
around is `KashaevEndpointSplit.sum_log_two_sin_split`, exact algebra with no
cell integrals and no telescope.

Kept, not deleted: the proofs here are correct and sorry-free.  **New
downstream work should cite `kashaev_log_sum_asymptotic`, not this file.**
Audit: `docs/audits/2026-08-19-l41-was-already-proved-on-main.md`.
-/

import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2

namespace QOU.Knot.FigureEightVolume

open Real

/-- The smooth part of the log-sine integrand, `φ(x) = log(2 sin x / x)`
    written as a difference (so no removable-singularity bookkeeping is
    needed; the value at `0` is never used). -/
noncomputable def phi (x : ℝ) : ℝ := Real.log (2 * Real.sin x) - Real.log x

/-- `x·cos x < sin x` on `(0, π)` — the single inequality behind `φ`'s
    monotonicity.  `ψ(x) = sin x − x·cos x` vanishes at `0` and has
    `ψ'(x) = x·sin x > 0` on the interval. -/
theorem sin_sub_mul_cos_pos {x : ℝ} (h0 : 0 < x) (hπ : x < π) :
    x * Real.cos x < Real.sin x := by
  have hpi := Real.pi_pos
  set ψ : ℝ → ℝ := fun t => Real.sin t - t * Real.cos t with hψ
  have hderiv : ∀ t : ℝ, HasDerivAt ψ (t * Real.sin t) t := by
    intro t
    have h1 : HasDerivAt Real.sin (Real.cos t) t := Real.hasDerivAt_sin t
    have h2 : HasDerivAt (fun s : ℝ => s * Real.cos s)
        (1 * Real.cos t + t * (-Real.sin t)) t :=
      (hasDerivAt_id t).mul (Real.hasDerivAt_cos t)
    have h3 := h1.sub h2
    convert h3 using 1
    ring
  have hmono : StrictMonoOn ψ (Set.Icc 0 π) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc _ _) ?_ ?_
    · exact (Continuous.sub Real.continuous_sin
        (continuous_id.mul Real.continuous_cos)).continuousOn
    · intro t ht
      rw [interior_Icc] at ht
      rw [(hderiv t).deriv]
      exact mul_pos ht.1 (Real.sin_pos_of_pos_of_lt_pi ht.1 ht.2)
  have h := hmono (Set.left_mem_Icc.mpr hpi.le)
    ⟨h0.le, hπ.le⟩ h0
  simp only [hψ, Real.sin_zero, zero_mul, sub_zero, sub_pos] at h
  linarith [h]

/-! ## Assembly — the telescoping two-sided bound -/

/-- The cell ceiling: `log 2` for the first cell (whose left endpoint is the
    unusable `0`), the previous grid value thereafter. -/
noncomputable def phiExt (h : ℝ) (j : ℕ) : ℝ :=
  if j = 0 then Real.log 2 else phi ((j : ℝ) * h)

end QOU.Knot.FigureEightVolume
