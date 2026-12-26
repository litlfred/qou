import QOU.Transcendental.MathlibExt.DilogReflection.HasDerivAtLiTwoTerm

/-! Chain step of `QOU.Transcendental.MathlibExt.DilogReflection`:
`hasDerivAt_LiTwo`. Statement and proof unchanged. -/

namespace DilogReflection
open scoped Topology
open _root_.QPochhammer
open Filter Set

/-- **Brick A.**  `d/dx Li₂(x) = −log(1-x)/x` for `0 < x < 1`.  Differentiates
    the `LiTwo` power series term-by-term on a compact subinterval `(−r, r)`
    with `x < r < 1`, where the derivative series is dominated by the summable
    geometric series `rⁿ`. -/
theorem hasDerivAt_LiTwo {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    HasDerivAt LiTwo (-Real.log (1 - x) / x) x := by
  set r : ℝ := (1 + x) / 2 with hr_def
  have hxr : x < r := by rw [hr_def]; linarith
  have hr1 : r < 1 := by rw [hr_def]; linarith
  have hr0 : 0 < r := by linarith
  set t : Set ℝ := Set.Ioo (-r) r with ht_def
  have ht_open : IsOpen t := isOpen_Ioo
  have ht_conn : IsPreconnected t := isPreconnected_Ioo
  have hxt : x ∈ t := by rw [ht_def]; exact ⟨by linarith, hxr⟩
  -- summable geometric bound
  have hu : Summable (fun k : ℕ => r ^ k) := summable_geometric_of_lt_one hr0.le hr1
  -- term bound on t
  have hbound : ∀ (k : ℕ) (y : ℝ), y ∈ t → ‖y ^ k / ((k : ℝ) + 1)‖ ≤ r ^ k := by
    intro k y hy
    rw [Real.norm_eq_abs, abs_div, abs_pow]
    have hyr : |y| ≤ r := by
      rw [ht_def] at hy; rw [abs_le]; exact ⟨hy.1.le, hy.2.le⟩
    have hden : |((k : ℝ) + 1)| = (k : ℝ) + 1 := abs_of_pos (by positivity)
    rw [hden]
    have h1 : |y| ^ k ≤ r ^ k := pow_le_pow_left₀ (abs_nonneg y) hyr k
    have hrk : (0 : ℝ) ≤ r ^ k := pow_nonneg hr0.le k
    calc |y| ^ k / ((k : ℝ) + 1) ≤ r ^ k / ((k : ℝ) + 1) := by gcongr
      _ ≤ r ^ k := by
          rw [div_le_iff₀ (by positivity)]; nlinarith [hrk]
  -- pointwise convergence at the base point x
  have hxabs : |x| < 1 := by rw [abs_of_pos hx0]; exact hx1
  have hg0 : Summable (fun k : ℕ => x ^ (k + 1) / ((k : ℝ) + 1) ^ 2) := by
    have hgeo : Summable (fun k : ℕ => |x| ^ k) :=
      summable_geometric_of_lt_one (abs_nonneg x) hxabs
    refine Summable.of_norm_bounded hgeo (fun k => ?_)
    rw [Real.norm_eq_abs, abs_div, abs_pow,
      abs_of_pos (show (0 : ℝ) < ((k : ℝ) + 1) ^ 2 by positivity)]
    have hxk : |x| ^ (k + 1) ≤ |x| ^ k := by
      rw [pow_succ]
      nlinarith [pow_nonneg (abs_nonneg x) k, abs_nonneg x, hxabs.le]
    have hb : |x| ^ (k + 1) / ((k : ℝ) + 1) ^ 2 ≤ |x| ^ (k + 1) := by
      rw [div_le_iff₀ (by positivity)]
      have hk0 : (0 : ℝ) ≤ (k : ℝ) := Nat.cast_nonneg k
      have hone : (1 : ℝ) ≤ ((k : ℝ) + 1) ^ 2 := by nlinarith [hk0]
      nlinarith [pow_nonneg (abs_nonneg x) (k + 1), hone]
    exact le_trans hb hxk
  have hkey := hasDerivAt_tsum_of_isPreconnected hu ht_open ht_conn
    (fun k y _ => hasDerivAt_LiTwo_term k y)
    (fun k y hy => hbound k y hy) hxt hg0 hxt
  -- rewrite the derivative value via Brick C
  have hval : ∑' k : ℕ, x ^ k / ((k : ℝ) + 1) = -Real.log (1 - x) / x :=
    dilogDerivSeries_tsum (ne_of_gt hx0) (by rw [abs_of_pos hx0]; exact hx1)
  rw [hval] at hkey
  exact hkey

end DilogReflection
