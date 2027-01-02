import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Observations.local_substrate_q


/-!
# QOU.Experimental.local_substrate_q — Local value of q

In any sufficiently small neighbourhood U ⊂ M, the substrate parameter q is
the unique real root q > 1 of

  (1 - q⁻¹)² = Vol(4₁) / r,

where Vol(4₁) = 2 Cl₂(π/3) is the hyperbolic volume of the figure-eight knot
and r > Vol(4₁) is the ratio entering Cal_q. No numerical value of Vol(4₁),
r or q enters this file; the measured inputs and the resulting decimal value
of q live in the witness and the block's comparison text, not in Lean. The
former decimal check `codata_ratio_in_range` and the measured decimals of this
docstring are in fsh-guts `retired-lean/codata-ratio-in-range-2026-12-18/`.

LaTeX label: `prop:local-aether-q`

## References

- [leitner2026] §11-experimental-evidence/local-substrate-q

**Ground ring**: `ℝ` (archimedean realisation). See `GroundRingAnnotations.lean`.
-/

namespace QOU.Experimental



/-- Uniqueness: the equation `(1 - q⁻¹)² = c` for `c > 0` has a
    unique solution `q > 1`.

    From `(1 - q⁻¹)² = c`, taking positive square root:
    `1 - q⁻¹ = √c`, so `q⁻¹ = 1 - √c`, i.e. `q = 1/(1 - √c)`.
    For q > 1 we need `0 < √c < 1`, i.e. `0 < c < 1`. -/
-- Ref: [leitner2026] §11
theorem unique_q_solution (c : ℝ) (hc_pos : 0 < c) (hc_lt : c < 1) :
    ∃! (q : ℝ), 1 < q ∧ (1 - q⁻¹) ^ 2 = c := by
  use (1 - Real.sqrt c)⁻¹
  constructor
  · constructor
    · have hsqrt_pos : 0 < Real.sqrt c := Real.sqrt_pos.mpr hc_pos
      have hsqrt_lt : Real.sqrt c < 1 := by
        rw [show (1:ℝ) = Real.sqrt 1 by simp]
        exact Real.sqrt_lt_sqrt hc_pos.le hc_lt
      have h1 : 0 < 1 - Real.sqrt c := by linarith
      rw [one_lt_inv_iff₀]
      exact ⟨h1, by linarith⟩
    · rw [inv_inv]
      rw [sub_sq, one_pow, mul_one]
      ring_nf
      rw [Real.sq_sqrt hc_pos.le]
  · intro q' ⟨hq'_gt, hq'_eq⟩
    have hq'_pos : 0 < q' := by linarith
    have h_hbar : 0 < 1 - q'⁻¹ := by
      have : q'⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq'_gt
      linarith
    have h_sqrt : 1 - q'⁻¹ = Real.sqrt c := by
      rw [← Real.sqrt_sq h_hbar.le, hq'_eq]
    have : q'⁻¹ = 1 - Real.sqrt c := by linarith
    rw [← inv_inv q']
    congr 1

/-- **`prop:local-aether-q`, the mathematical content.** For any real `V`
    (the volume `Vol(4₁)`) and any real `r` (the ratio entering CAL-2) with
    `0 < V < r`, the equation `(1 - q⁻¹)² = V / r` has exactly one root `q > 1`,
    and that root is `(1 - √(V / r))⁻¹`. No numerical value of `V`, `r` or `q`
    enters: the hypothesis `V < r` is the only property of the input used. -/
-- Ref: [leitner2026] observations, `prop:local-aether-q`
theorem local_aether_q_unique_root (V r : ℝ) (hV : 0 < V) (hVr : V < r) :
    (∃! q : ℝ, 1 < q ∧ (1 - q⁻¹) ^ 2 = V / r) ∧
    ∀ q : ℝ, 1 < q → (1 - q⁻¹) ^ 2 = V / r → q = (1 - Real.sqrt (V / r))⁻¹ := by
  have hr : 0 < r := hV.trans hVr
  have hc_pos : 0 < V / r := div_pos hV hr
  have hc_lt : V / r < 1 := (div_lt_one hr).mpr hVr
  refine ⟨unique_q_solution (V / r) hc_pos hc_lt, fun q hq heq => ?_⟩
  have h_hbar : 0 < 1 - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  have h_sqrt : 1 - q⁻¹ = Real.sqrt (V / r) := by
    rw [← Real.sqrt_sq h_hbar.le, heq]
  have : q⁻¹ = 1 - Real.sqrt (V / r) := by linarith
  rw [← this, inv_inv]

end QOU.Experimental
