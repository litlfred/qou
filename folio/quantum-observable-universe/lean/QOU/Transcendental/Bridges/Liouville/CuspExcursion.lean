import QOU.Core.CuspExcursion
import Mathlib.Analysis.Complex.UpperHalfPlane.MoebiusAction
import Mathlib.NumberTheory.Transcendental.Liouville.LiouvilleWith

/-!
# Bridges/Liouville/CuspExcursion — Liouville approximation as climbs up the modular horn

Owner, 2026-12-04 (Carl): "where is approximation living on? still some geometric object
there. horns? what is growth rate?"; "lean formalize all this so we can connect".

The modular surface `SL₂(ℤ)\ℍ` has finite area and one cusp of infinite length: a horn.
For a rational `m/n` (notation: `q` is the deformation parameter, rationals are `m/n`),
an element `g ∈ SL₂(ℤ)` with bottom row `(−n, m)` sends the cusp `m/n` to `∞`.

* `im_smul_eq_cuspHeight`: the point `z` lands at height
  `cuspHeight n (Re z − m/n) (Im z) = Im z / (n² ((Re z − m/n)² + (Im z)²))`.
  By `QOU.Core.CuspExcursion`, along the vertical geodesic over `x` this is at most
  `1/(2n²|x − m/n|)`, attained at `Im z = |x − m/n|`.
* `LiouvilleWith.frequently_deep_climb`: if `x` is Liouville with exponent `μ`
  (Mathlib `LiouvilleWith μ x`), then for infinitely many `n` the vertical geodesic over
  `x` climbs the cusp at some `m/n` above `n^{μ−2}/(2C)`. Exponent `μ = 2` (Roth, algebraic
  irrationals; almost every real) gives no growth; a Liouville number (every `μ`) climbs
  the horn arbitrarily fast relative to `n`.

Archimedean step: T3 im_smul_eq_cuspHeight

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Liouville.CuspExcursion

open QOU.Core.CuspExcursion UpperHalfPlane Filter
open scoped MatrixGroups

/-- Height reached at `x + iy` after moving the cusp `m/n` to `∞`, with `d = x − m/n`:
`y / (n² (d² + y²))`. The quotient is formed here, at the real place. -/
noncomputable def cuspHeight (n d y : ℝ) : ℝ := y / (n ^ 2 * (d ^ 2 + y ^ 2))

/-- The climb is at most `1/(2n²|d|)` (from `QOU.Core.CuspExcursion.climb_le`). -/
theorem cuspHeight_le {n d y : ℝ} (hn : n ≠ 0) (hd : d ≠ 0) (hy : 0 < y) :
    cuspHeight n d y ≤ 1 / (2 * n ^ 2 * |d|) := by
  unfold cuspHeight
  have : 0 < |d| := abs_pos.mpr hd
  rw [div_le_div_iff₀ (by positivity) (by positivity), one_mul]
  exact climb_le n d y

/-- The bound is attained at `y = |d|` (from `QOU.Core.CuspExcursion.climb_at_abs`). -/
theorem cuspHeight_at_abs {n d : ℝ} (hn : n ≠ 0) (hd : d ≠ 0) :
    cuspHeight n d |d| = 1 / (2 * n ^ 2 * |d|) := by
  unfold cuspHeight
  have : 0 < |d| := abs_pos.mpr hd
  rw [div_eq_div_iff (by positivity) (by positivity), one_mul]
  exact climb_at_abs n d

/-- **The horn reading.** Moving the cusp `m/n` to `∞` by `g ∈ SL₂(ℤ)` with bottom row
`(−n, m)`, the point `z` lands at height `cuspHeight n (Re z − m/n) (Im z)`. -/
theorem im_smul_eq_cuspHeight (g : SL(2, ℤ)) {n m : ℤ} (hn : n ≠ 0) (h10 : g 1 0 = -n)
    (h11 : g 1 1 = m) (z : ℍ) :
    (g • z).im = cuspHeight (n : ℝ) (z.re - m / n) z.im := by
  rw [ModularGroup.im_smul_eq_div_normSq, cuspHeight, ModularGroup.denom_apply, h10, h11]
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  congr 1
  rw [Complex.normSq_apply]
  simp only [Int.cast_neg, Complex.add_re,
    Complex.mul_re, Complex.neg_re, Complex.intCast_re, Complex.intCast_im, Complex.neg_im,
    Complex.add_im, Complex.mul_im, UpperHalfPlane.coe_re, UpperHalfPlane.coe_im]
  field_simp
  ring

/-- **Liouville exponent `μ` ⇒ frequent deep climbs.** If `x` is Liouville with exponent
`μ`, there is `C > 0` such that for infinitely many `n` some cusp `m/n` is reached at
height `1/(2n²|x − m/n|) > n^{μ−2}/(2C)` by the vertical geodesic over `x`. -/
theorem LiouvilleWith.frequently_deep_climb {μ x : ℝ} (h : LiouvilleWith μ x) :
    ∃ C : ℝ, 0 < C ∧ ∃ᶠ n : ℕ in atTop, ∃ m : ℤ, x ≠ m / n ∧
      (n : ℝ) ^ (μ - 2) / (2 * C) < 1 / (2 * (n : ℝ) ^ 2 * |x - m / n|) := by
  obtain ⟨C, hC0, hC⟩ := h.exists_pos
  refine ⟨C, hC0, hC.mono fun n ⟨hn1, m, hne, hlt⟩ => ⟨m, hne, ?_⟩⟩
  have hn : (0 : ℝ) < n := by exact_mod_cast hn1
  have hd : 0 < |x - m / n| := abs_pos.mpr (sub_ne_zero.mpr hne)
  have hpow : (n : ℝ) ^ (μ - 2) = (n : ℝ) ^ μ / (n : ℝ) ^ 2 := by
    rw [Real.rpow_sub hn, Real.rpow_two]
  have hnμ : 0 < (n : ℝ) ^ μ := Real.rpow_pos_of_pos hn μ
  rw [hpow, div_div, div_lt_div_iff₀ (by positivity) (by positivity)]
  rw [lt_div_iff₀ hnμ] at hlt
  nlinarith [hlt, sq_nonneg (n : ℝ), mul_pos hn hn]

end QOU.Transcendental.Bridges.Liouville.CuspExcursion
