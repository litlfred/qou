import QOU.MassTheory.CentreFusionDataProcessing

/-!
# QOU.MassTheory.CouplerChartCancellation

**Why a coupler can drive the centre chart to zero, and why an orthogonal one stays bounded**
(mass-tower sibling M1, 2026-12-05; audit `docs/audits/2026-12-04-m1-centre-chart-fusion-loss.md` §4b,
probe `computations/probes/mtower/m1_brunnian_channel_anatomy_probe.py`).

In ratio form (`CentreFusionDataProcessing.channel_form`) the centre chart of a word is
`x = (Σ μ r)² / ((Σ μ)(Σ μ r²))`, with `r_J = t_J / d_J` the `E_Z` block coefficient and `μ_J = [J+1] d_J ≥ 0`.

1. **Cancellation bound** (`chart_le_cancel_sq`). Let `c` satisfy `|Σ μ r| ≤ c · Σ μ |r|`; `c` is the
   *cancellation ratio*, the part of the absolute first moment that survives the signs. Then
   `(Σ μ r)² ≤ c² (Σ μ)(Σ μ r²)`, i.e. `x ≤ c²`. A coupler whose block coefficients alternate in sign
   across channels (the real-`q₀` Brunnian coupler keeps 4–7 % at `k ≥ 3`) therefore has chart at most
   `0.0016`–`0.0043`, whatever the magnitudes.

2. **Orthogonal couplers have bounded trace** (`abs_trace_le_card`, `abs_weighted_trace_le`). If a block
   matrix `U` is orthogonal (`Uᵀ U = 1`), every diagonal entry has `|U_jj| ≤ 1`, so `|tr U| ≤ dim`; and in any
   positive state on the blocks (weights `w_J ≥ 0`) `|Σ w_J tr U_J| ≤ Σ w_J dim_J`, i.e. the normalised
   expectation lies in `[-1, 1]`. This is the polar (unitary) coupler, whose letters are `sign(λ)` on each
   channel with orthogonal recoupling; the real coupler's letters `±q^{e}` with `e ≠ 0` are not orthogonal
   at `q > 1` and its block traces are unbounded (probe: middle-channel coefficients up to `q^{O(J²)}`).

Everything is over an ordered commutative ring; no division, no reals.
-/

namespace QOU.MassTheory.CouplerChartCancellation

open Finset Matrix QOU.MassTheory.CentreFusionDataProcessing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **The chart is at most the squared cancellation ratio.** For weights `μ ≥ 0` and
`|Σ μ r| ≤ c · Σ μ |r|`: `(Σ μ r)² ≤ c² · (Σ μ) · (Σ μ r²)`. -/
theorem chart_le_cancel_sq {ι : Type*} (s : Finset ι) (μ r : ι → R) (c : R)
    (hμ : ∀ i ∈ s, 0 ≤ μ i)
    (hcancel : |∑ i ∈ s, μ i * r i| ≤ c * ∑ i ∈ s, μ i * |r i|) :
    (∑ i ∈ s, μ i * r i) ^ 2 ≤ c ^ 2 * ((∑ i ∈ s, μ i) * chiSum s μ r) := by
  have habs := wcs s μ (fun i => |r i|) hμ
  have hsq : ∑ i ∈ s, μ i * |r i| ^ 2 = chiSum s μ r := by
    unfold chiSum; exact sum_congr rfl fun i _ => by rw [sq_abs]
  rw [hsq] at habs
  have hA : 0 ≤ ∑ i ∈ s, μ i * |r i| :=
    sum_nonneg fun i hi => mul_nonneg (hμ i hi) (abs_nonneg _)
  have h1 : (∑ i ∈ s, μ i * r i) ^ 2 ≤ (c * ∑ i ∈ s, μ i * |r i|) ^ 2 := by
    rw [← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) hcancel 2
  calc (∑ i ∈ s, μ i * r i) ^ 2 ≤ (c * ∑ i ∈ s, μ i * |r i|) ^ 2 := h1
    _ = c ^ 2 * (∑ i ∈ s, μ i * |r i|) ^ 2 := by ring
    _ ≤ c ^ 2 * ((∑ i ∈ s, μ i) * chiSum s μ r) :=
        mul_le_mul_of_nonneg_left habs (sq_nonneg c)

/-- Each diagonal entry of an orthogonal matrix is at most one in absolute value. -/
theorem abs_diag_le_one {n : Type*} [Fintype n] [DecidableEq n] (U : Matrix n n R)
    (hU : Uᵀ * U = 1) (j : n) : |U j j| ≤ 1 := by
  have hcol : ∑ i, U i j ^ 2 = 1 := by
    have := congrFun (congrFun hU j) j
    simpa [Matrix.mul_apply, Matrix.transpose_apply, sq] using this
  have hle : U j j ^ 2 ≤ 1 := by
    rw [← hcol]
    exact single_le_sum (f := fun i => U i j ^ 2) (fun i _ => sq_nonneg _) (mem_univ j)
  have : |U j j| ^ 2 ≤ 1 ^ 2 := by rw [sq_abs, one_pow]; exact hle
  exact (pow_le_pow_iff_left₀ (abs_nonneg _) zero_le_one two_ne_zero).mp this

/-- **An orthogonal block has `|tr U| ≤ dim`.** -/
theorem abs_trace_le_card {n : Type*} [Fintype n] [DecidableEq n] (U : Matrix n n R)
    (hU : Uᵀ * U = 1) : |Matrix.trace U| ≤ Fintype.card n := by
  unfold Matrix.trace
  calc |∑ j, Matrix.diag U j| ≤ ∑ j, |U j j| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : n, (1 : R) := sum_le_sum fun j _ => abs_diag_le_one U hU j
    _ = Fintype.card n := by simp

/-- **In any positive state an orthogonal coupler has normalised expectation in `[-1, 1]`.** Blocks
`U_J` (orthogonal, of size `dim J`), weights `w_J ≥ 0`: `|Σ w_J tr U_J| ≤ Σ w_J dim_J`. -/
theorem abs_weighted_trace_le {ι : Type*} (s : Finset ι) (w : ι → R) (dim : ι → ℕ)
    (U : (J : ι) → Matrix (Fin (dim J)) (Fin (dim J)) R)
    (hw : ∀ J ∈ s, 0 ≤ w J) (hU : ∀ J ∈ s, (U J)ᵀ * U J = 1) :
    |∑ J ∈ s, w J * Matrix.trace (U J)| ≤ ∑ J ∈ s, w J * (dim J : R) := by
  calc |∑ J ∈ s, w J * Matrix.trace (U J)| ≤ ∑ J ∈ s, |w J * Matrix.trace (U J)| :=
        abs_sum_le_sum_abs _ _
    _ ≤ ∑ J ∈ s, w J * (dim J : R) := sum_le_sum fun J hJ => by
        rw [abs_mul, abs_of_nonneg (hw J hJ)]
        have := abs_trace_le_card (U J) (hU J hJ)
        simp only [Fintype.card_fin] at this
        exact mul_le_mul_of_nonneg_left this (hw J hJ)

/-- **A letter `ε qᵉ` with `e ≠ 0` is not orthogonal at `q > 1`.** On a one-dimensional channel
orthogonality is `λ² = 1`; for `λ = ε · qᵉ` (`ε = ±1`, `e > 0`, `q > 1`) one has `λ² = q^{2e} > 1`. -/
theorem sq_ne_one_of_pow {q ε : R} {e : ℕ} (hq : 1 < q) (he : 0 < e) (hε : ε ^ 2 = 1) :
    (ε * q ^ e) ^ 2 ≠ 1 := by
  rw [mul_pow, hε, one_mul, ← pow_mul]
  exact (one_lt_pow₀ hq (by omega)).ne'

end QOU.MassTheory.CouplerChartCancellation
