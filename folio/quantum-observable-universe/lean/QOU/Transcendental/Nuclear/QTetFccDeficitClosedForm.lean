/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic
import QOU.Core.QTetFccDeficitClosedForm

set_option autoImplicit false

/-!
# Closed form for the FCC edge deficit of regular hyperbolic q-cells

Follow-up to `docs/audits/2026-12-03-q-tetra-fcc-deficit.md` (issue #11074, PR #11079). That probe
built the regular hyperbolic tetrahedron and octahedron of edge `ℓ = 2 ln q` and measured the deficit
`δ = 2π − 2θ_T − 2θ_O` around one edge of the tetrahedral–octahedral (FCC) honeycomb. It found
`δ(q₀) = 0.8723°` and observed, numerically only, that `δ/ℓ² → 1/(2√2)` as `q → 1`.
This file gives the closed forms and the exact identity behind that coefficient.

Write `[3]_q = q² + 1 + q⁻²`, `[2]_{q²} = q² + q⁻²` and `h = q − q⁻¹`. With `ℓ = 2 ln q` one has
`cosh ℓ = [2]_{q²}/2`, and then

* `θ_T` : `cos θ_T = [2]_{q²} / (2 [3]_q)`        (`tet_dihedral_cos_eq`)
* `θ_O` : `cos θ_O = −1 / [3]_q`                    (`oct_dihedral_cos_eq`)
* `[3]_q − 3 = h²`                                  (`qInt3_sub_three`)
* with `x = [3]_q` and `D(x) = 2x² − x + 1 + (x+1)√((x−1)(3x−1))`,
  `1 − cos(δ/2) = (x − 3)² / (2 D(x)) = h⁴ / (2 D(x))`   (`one_sub_cos_half_deficit`,
  `one_sub_cos_half_deficit_q`), and `D(3) = 32` (`D_three`).

So `δ/2` is small exactly when `h²` is: `δ²/8 ≈ h⁴/64` gives `δ ≈ h² / (2√2)` to leading order. Since
`h² = ℓ² + O(ℓ⁴)`, this is the observed coefficient `1/(2√2)`. The deficit vanishes only at `x = 3`,
that is `q = ±1` (`one_sub_cos_half_deficit_pos`; the angle itself, `halfDeficit_q_pos`). The polynomial identity doing the work is
`(2x² − x + 1)² − (x+1)²(x−1)(3x−1) = x²(x − 3)²` (`key_identity`), over any commutative ring.

## Geometric input (cited, encoded as definitions)

The angle cosines are read off the vertex figure, which is classical \cite{ratcliffe}:
* the face angle `α` of an equilateral hyperbolic triangle of side `ℓ` has `cos α = C/(C+1)` with
  `C = cosh ℓ` (hyperbolic law of cosines) — `faceCos`;
* the vertex figure of a regular polyhedron with `n` faces at a vertex is a regular spherical `n`-gon
  of side `α`, whose angle `θ` (the dihedral angle) satisfies `cos(α/2)·sin(θ/2) = cos(π/n)`
  (Napier's rule). With `k = cos²(π/n)` this is `cos θ = 1 − 4k/(1 + cos α)` —
  `regularPolygonAngleCos`. The tetrahedron is `n = 3` (`k = 1/4`), the octahedron `n = 4`
  (`k = 1/2`).

The q-algebra (the two definitions, the dihedral cosines and `key_identity`) is in
`QOU.Core.QTetFccDeficitClosedForm`, over any commutative ring. This file keeps the one
archimedean step, the `arccos` evaluation `one_sub_cos_half_deficit`. The reading `ℓ = 2 ln q` (one spin-½ edge,
after Taylor–Woodward §9) is the audit's and stays a reading: this file does not derive it. No
measured value enters.

Archimedean step: T2 one_sub_cos_half_deficit
-/

namespace QOU.Nuclear.QTetFccDeficitClosedForm

section Real

open Real

/-- `D(x) = 2x² − x + 1 + (x+1)√((x−1)(3x−1))`. -/
noncomputable def D (x : ℝ) : ℝ := 2 * x ^ 2 - x + 1 + (x + 1) * √((x - 1) * (3 * x - 1))

theorem D_pos (x : ℝ) (hx : 1 ≤ x) : 0 < D x := by
  unfold D
  have h1 : 0 < 2 * x ^ 2 - x + 1 := by nlinarith
  have h2 : 0 ≤ (x + 1) * √((x - 1) * (3 * x - 1)) :=
    mul_nonneg (by linarith) (Real.sqrt_nonneg _)
  linarith

/-- `D(3) = 32`, so near `q = 1` the identity below reads `1 − cos(δ/2) ≈ h⁴/64`. -/
theorem D_three : D 3 = 32 := by
  unfold D
  have : √((3 - 1) * (3 * 3 - 1) : ℝ) = 4 := by
    rw [show ((3 - 1) * (3 * 3 - 1) : ℝ) = 4 ^ 2 by norm_num]
    exact Real.sqrt_sq (by norm_num)
  rw [this]
  norm_num

/-- Half the deficit, `δ/2 = θ_O' − θ_T` with `θ_O' = π − θ_O = arccos(1/x)` and
`θ_T = arccos((x−1)/(2x))`; at `x = [3]_q` these are the two angles above, since
`[2]_{q²} = [3]_q − 1`. So `δ = 2π − 2θ_T − 2θ_O = 2·halfDeficit x`. -/
noncomputable def halfDeficit (x : ℝ) : ℝ := arccos (1 / x) - arccos ((x - 1) / (2 * x))

/-- **The exact deficit identity.** For `x ≥ 1`, `1 − cos(δ/2) = (x − 3)² / (2 D(x))`. -/
theorem one_sub_cos_half_deficit (x : ℝ) (hx : 1 ≤ x) :
    1 - cos (halfDeficit x) = (x - 3) ^ 2 / (2 * D x) := by
  have hx0 : 0 < x := by linarith
  have ha1 : -1 ≤ 1 / x := by
    have : 0 < 1 / x := by positivity
    linarith
  have ha2 : 1 / x ≤ 1 := by rw [div_le_one hx0]; exact hx
  have hb1 : -1 ≤ (x - 1) / (2 * x) := by
    have : 0 ≤ (x - 1) / (2 * x) := div_nonneg (by linarith) (by linarith)
    linarith
  have hb2 : (x - 1) / (2 * x) ≤ 1 := by
    rw [div_le_one (by linarith)]; linarith
  set S := √((x - 1) * (3 * x - 1)) with hS
  have hSnn : 0 ≤ S := Real.sqrt_nonneg _
  have hSsq : S ^ 2 = (x - 1) * (3 * x - 1) :=
    Real.sq_sqrt (mul_nonneg (by linarith) (by linarith))
  -- the product of the two sines
  have hsin : sin (arccos (1 / x)) * sin (arccos ((x - 1) / (2 * x)))
      = (x + 1) * S / (2 * x ^ 2) := by
    rw [Real.sin_arccos, Real.sin_arccos, ← Real.sqrt_mul (by nlinarith [ha1, ha2])]
    have hrhs : 0 ≤ (x + 1) * S / (2 * x ^ 2) := by positivity
    rw [← Real.sqrt_sq hrhs]
    congr 1
    simp only [div_pow, mul_pow, one_pow]
    rw [hSsq]
    field_simp
    ring
  unfold halfDeficit
  rw [Real.cos_sub, Real.cos_arccos ha1 ha2, Real.cos_arccos hb1 hb2, hsin]
  have hD : 0 < D x := D_pos x hx
  have hDdef : D x = 2 * x ^ 2 - x + 1 + (x + 1) * S := rfl
  rw [eq_div_iff (by positivity)]
  -- (1 − cos)·2D = (x−3)², using (2x²−x+1)² − (x+1)²S² = x²(x−3)²
  have hkey := key_identity x
  rw [← hSsq] at hkey
  rw [hDdef]
  field_simp
  nlinarith [hkey]

/-- The deficit is strictly positive away from `x = 3`. -/
theorem one_sub_cos_half_deficit_pos (x : ℝ) (hx : 1 ≤ x) (h3 : x ≠ 3) :
    0 < 1 - cos (halfDeficit x) := by
  rw [one_sub_cos_half_deficit x hx]
  have : 0 < (x - 3) ^ 2 := by
    have : x - 3 ≠ 0 := sub_ne_zero.mpr h3
    positivity
  have := D_pos x hx
  positivity

/-- **In the q-variables.** For real `q ≠ 0`, with `h = q − q⁻¹`:
`1 − cos(δ/2) = h⁴ / (2 D([3]_q))`. -/
theorem one_sub_cos_half_deficit_q (q : ℝ) (hq : q ≠ 0) :
    1 - cos (halfDeficit (qInt3 q)) = (q - q⁻¹) ^ 4 / (2 * D (qInt3 q)) := by
  have hx : 1 ≤ qInt3 q := by
    unfold qInt3
    rw [Ring.inverse_eq_inv']
    have : 0 ≤ q ^ 2 + q⁻¹ ^ 2 := by positivity
    linarith
  have h3 := qInt3_sub_three q (isUnit_iff_ne_zero.mpr hq)
  rw [Ring.inverse_eq_inv'] at h3
  rw [one_sub_cos_half_deficit _ hx, h3]
  ring

/-- **The deficit angle itself is positive away from `q = ±1`.** For real `q ≠ 0` with `q² ≠ 1`,
`[3]_q > 3`, and then `δ/2 = arccos(1/x) − arccos((x−1)/(2x)) > 0` because `arccos` is strictly
decreasing on `[−1, 1]` and `1/x < (x−1)/(2x)` exactly when `x > 3`. -/
theorem halfDeficit_q_pos (q : ℝ) (hq : q ≠ 0) (hq1 : q ^ 2 ≠ 1) :
    0 < halfDeficit (qInt3 q) := by
  have h3 := qInt3_sub_three q (isUnit_iff_ne_zero.mpr hq)
  rw [Ring.inverse_eq_inv'] at h3
  have hh : q - q⁻¹ ≠ 0 := by
    intro h
    apply hq1
    have : q = q⁻¹ := sub_eq_zero.mp h
    have hqq : q * q = 1 := by
      calc q * q = q * q⁻¹ := by rw [← this]
        _ = 1 := mul_inv_cancel₀ hq
    nlinarith [hqq]
  have hx3 : 3 < qInt3 q := by
    have : 0 < (q - q⁻¹) ^ 2 := by positivity
    linarith
  set x := qInt3 q
  have hx0 : 0 < x := by linarith
  have hlt : 1 / x < (x - 1) / (2 * x) := by
    rw [div_lt_div_iff₀ hx0 (by linarith)]; nlinarith
  have ha1 : -1 ≤ 1 / x := by have : 0 < 1 / x := by positivity
                              linarith
  have hb2 : (x - 1) / (2 * x) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  unfold halfDeficit
  have := Real.arccos_lt_arccos ha1 hlt hb2
  linarith

end Real

end QOU.Nuclear.QTetFccDeficitClosedForm
