import QOU.MassTheory.MTower.TriangularStrip
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The triangular strip — evaluation layer (`ℝ`)

Archimedean half (§7c) of `TriangularStrip.lean`, bean `qou-mx0b`.

* `tri_angles_close`: for `x, y > 0` with `xy < 1`, the three half-angles
  `θ₂ = arctan x`, `θ₃ = arctan y` and `θ₁ = arctan((1 − xy)/(x + y))` sum to `π/2`, so the
  triangle faces close and the weights `(a, b, d) = ((1 − xy)/(x + y), x, y)` are Kenyon's
  critical weights. On the matching curve `xy < 1` holds automatically (`tri_curve_xy_lt_one`).
* `tri_curve_exists_unique`: for `m² > 0` and every `y ≥ 0` with `2y² < m²` there is exactly one
  `x > 0` on the curve `2(x + y)² = m²(1 − xy)`. The triangular class is therefore a one-parameter
  family of critical strips whose Dirichlet reduction is `T` (with `tri_dirichlet_eq_ladder`).
  At `y = 0` it is the square strip (`tri_curve_square`); its mirror point `x = y` is unique
  (`tri_curve_mirror`).

No `sorry`, no axiom.
-/

namespace QOU.MassTheory.MTower.KenyonChainKron

open Real

/-- On the matching curve with `m² > 0`, `xy < 1`. -/
theorem tri_curve_xy_lt_one {m2 x y : ℝ} (hm : 0 < m2) (hx : 0 < x)
    (h : 2 * (x + y) ^ 2 = m2 * (1 - x * y)) : x * y < 1 := by
  by_contra hc
  push_neg at hc
  have h1 : m2 * (1 - x * y) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hm.le (by linarith)
  have hy : 0 < y := by
    by_contra hy; push_neg at hy; nlinarith
  have h2 : 0 < (x + y) ^ 2 := by positivity
  linarith

/-- The triangle faces close: `θ₁ + θ₂ + θ₃ = π/2`. -/
theorem tri_angles_close {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (hxy : x * y < 1) :
    Real.arctan ((1 - x * y) / (x + y)) + Real.arctan x + Real.arctan y = π / 2 := by
  have h1 := Real.arctan_add hxy
  have hpos : 0 < (x + y) / (1 - x * y) := div_pos (by linarith) (by linarith)
  have h2 := Real.arctan_inv_of_pos hpos
  rw [inv_div] at h2
  linarith

/-- **P2.** For every `y ≥ 0` with `2y² < m²` the curve `2(x + y)² = m²(1 − xy)` has exactly
one point with `x > 0`. -/
theorem tri_curve_exists_unique {m2 y : ℝ} (hm : 0 < m2) (hy : 0 ≤ y) (hym : 2 * y ^ 2 < m2) :
    ∃! x : ℝ, 0 < x ∧ 2 * (x + y) ^ 2 = m2 * (1 - x * y) := by
  -- the quadratic `2x² + B x + C = 0`, `B = (4 + m²) y ≥ 0`, `C = 2y² − m² < 0`
  set B := (4 + m2) * y with hB
  set C := 2 * y ^ 2 - m2 with hC
  have hB0 : 0 ≤ B := by positivity
  have hC0 : C < 0 := by linarith
  have hdisc : 0 ≤ B ^ 2 - 8 * C := by nlinarith
  set r := Real.sqrt (B ^ 2 - 8 * C) with hr
  have hr2 : r ^ 2 = B ^ 2 - 8 * C := Real.sq_sqrt hdisc
  have hrB : B < r := by
    rw [hr]
    calc B = Real.sqrt (B ^ 2) := (Real.sqrt_sq hB0).symm
      _ < Real.sqrt (B ^ 2 - 8 * C) := Real.sqrt_lt_sqrt (sq_nonneg _) (by linarith)
  refine ⟨(r - B) / 4, ⟨by linarith, ?_⟩, ?_⟩
  · nlinarith
  · rintro x ⟨hx, hx2⟩
    -- `F(t) = 2t² + Bt + C` is strictly increasing on `t ≥ 0`
    have e1 : 2 * x ^ 2 + B * x + C = 0 := by rw [hB, hC]; nlinarith
    have e2 : 2 * ((r - B) / 4) ^ 2 + B * ((r - B) / 4) + C = 0 := by nlinarith
    have hx' : 0 < (r - B) / 4 := by linarith
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · nlinarith
    · nlinarith

/-- **P1 + P2.** For every `y` with `0 < y` and `2y² < m²` there is an `x > 0` such that the
critical triangular weights `(a, b, d) = ((1 − xy)/(x + y), x, y)` close the faces and satisfy the
matching condition `2(b + d) = m² a` of `tri_dirichlet_eq_ladder`. Distinct `y` give distinct
diagonal conductances `d = y`: a one-parameter family. -/
theorem tri_family {m2 y : ℝ} (hm : 0 < m2) (hy : 0 < y) (hym : 2 * y ^ 2 < m2) :
    ∃ x : ℝ, 0 < x ∧ x * y < 1 ∧
      Real.arctan ((1 - x * y) / (x + y)) + Real.arctan x + Real.arctan y = π / 2 ∧
      2 * (x + y) = m2 * ((1 - x * y) / (x + y)) := by
  obtain ⟨x, ⟨hx, hcurve⟩, -⟩ := tri_curve_exists_unique hm hy.le hym
  have hxy := tri_curve_xy_lt_one hm hx hcurve
  refine ⟨x, hx, hxy, tri_angles_close hx hy hxy, ?_⟩
  exact (tri_matches_iff m2 x y (by linarith)).mpr hcurve

/-- **P2, square strip.** One cross edge per side forces the angle: the positive solution of
`2t² = m²` is unique. -/
theorem square_angle_unique {m2 t t' : ℝ} (ht : 0 < t) (ht' : 0 < t')
    (h : 2 * t ^ 2 = m2) (h' : 2 * t' ^ 2 = m2) : t = t' := by
  have : (t - t') * (t + t') = 0 := by nlinarith
  rcases mul_eq_zero.mp this with e | e
  · linarith
  · linarith

end QOU.MassTheory.MTower.KenyonChainKron
