/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic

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
that is `q = ±1` (`one_sub_cos_half_deficit_pos`). The polynomial identity doing the work is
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

Everything below those two definitions is proved here. The reading `ℓ = 2 ln q` (one spin-½ edge,
after Taylor–Woodward §9) is the audit's and stays a reading: this file does not derive it. No
measured value enters.
-/

namespace QOU.Nuclear.QTetFccDeficitClosedForm

section Generic

variable {K : Type*} [Field K]

/-- `[3]_q = q² + 1 + q⁻²`. -/
def qInt3 (q : K) : K := q ^ 2 + 1 + q⁻¹ ^ 2

/-- `[2]_{q²} = q² + q⁻²`. -/
def qInt2Sq (q : K) : K := q ^ 2 + q⁻¹ ^ 2

/-- `cosh ℓ` for `ℓ = 2 ln q`, written algebraically: `(q² + q⁻²)/2`. -/
def coshEdge (q : K) : K := (q ^ 2 + q⁻¹ ^ 2) / 2

/-- Face angle of an equilateral hyperbolic triangle of side `ℓ`, from `C = cosh ℓ`:
`cos α = C/(C+1)` (hyperbolic law of cosines). -/
def faceCos (C : K) : K := C / (C + 1)

/-- Angle of a regular spherical polygon of side `α`, from `c = cos α` and `k = cos²(π/n)`:
`cos θ = 1 − 4k/(1 + c)` (Napier's rule `cos(α/2) sin(θ/2) = cos(π/n)`). -/
def regularPolygonAngleCos (k c : K) : K := 1 - 4 * k / (1 + c)

/-- Tetrahedron: three faces at a vertex, `k = cos²(π/3) = 1/4`. -/
def tetDihedralCos (c : K) : K := regularPolygonAngleCos (1 / 4) c

/-- Octahedron: four faces at a vertex, `k = cos²(π/4) = 1/2`. -/
def octDihedralCos (c : K) : K := regularPolygonAngleCos (1 / 2) c

theorem tetDihedralCos_eq (c : K) (h2 : (2 : K) ≠ 0) (hc : 1 + c ≠ 0) :
    tetDihedralCos c = c / (1 + c) := by
  unfold tetDihedralCos regularPolygonAngleCos
  have h4 : (4 : K) * (1 / 4) = 1 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; field_simp
  rw [h4, eq_div_iff hc, sub_mul, one_div, inv_mul_cancel₀ hc]
  ring

theorem octDihedralCos_eq (c : K) (h2 : (2 : K) ≠ 0) (hc : 1 + c ≠ 0) :
    octDihedralCos c = (c - 1) / (c + 1) := by
  unfold octDihedralCos regularPolygonAngleCos
  have hc' : c + 1 ≠ 0 := by rwa [add_comm]
  have h4 : (4 : K) * (1 / 2) = 2 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; field_simp
  rw [h4, add_comm c 1, eq_div_iff hc, sub_mul, div_mul_cancel₀ _ hc]
  ring

/-- `[3]_q − 3 = (q − q⁻¹)² = h²`. -/
theorem qInt3_sub_three (q : K) (hq : q ≠ 0) : qInt3 q - 3 = (q - q⁻¹) ^ 2 := by
  unfold qInt3
  have : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  linear_combination (2 : K) * this

/-- The face-angle cosine at `ℓ = 2 ln q`: `cos α = (q⁴ + 1)/(q² + 1)²`. -/
theorem faceCos_coshEdge (q : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0) :
    faceCos (coshEdge q) = (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 := by
  unfold faceCos coshEdge
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have hsq : (q ^ 2 + 1) ^ 2 ≠ 0 := pow_ne_zero 2 hq1
  have hnum : (q ^ 2 + q⁻¹ ^ 2) / 2 = (q ^ 4 + 1) / (2 * q ^ 2) := by
    rw [inv_pow]; field_simp
  have hden : (q ^ 2 + q⁻¹ ^ 2) / 2 + 1 = (q ^ 2 + 1) ^ 2 / (2 * q ^ 2) := by
    rw [inv_pow]; field_simp; ring
  rw [hden, hnum, div_div_div_cancel_right₀ (mul_ne_zero h2 hq2)]

/-- `1 + cos α = 2[3]_q-numerator / (q²+1)²`. -/
theorem one_add_faceCos (q : K) (hq1 : q ^ 2 + 1 ≠ 0) :
    1 + (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 = 2 * (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 := by
  have hsq : (q ^ 2 + 1) ^ 2 ≠ 0 := pow_ne_zero 2 hq1
  field_simp
  ring

/-- `[3]_q = (q⁴ + q² + 1)/q²` and `[2]_{q²} = (q⁴ + 1)/q²`. -/
theorem qInt3_eq (q : K) (hq : q ≠ 0) : qInt3 q = (q ^ 4 + q ^ 2 + 1) / q ^ 2 := by
  unfold qInt3; rw [inv_pow]; field_simp

theorem qInt2Sq_eq (q : K) (hq : q ≠ 0) : qInt2Sq q = (q ^ 4 + 1) / q ^ 2 := by
  unfold qInt2Sq; rw [inv_pow]; field_simp

/-- **Tetrahedron.** `cos θ_T = [2]_{q²} / (2 [3]_q)`. -/
theorem tet_dihedral_cos_eq (q : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    tetDihedralCos (faceCos (coshEdge q)) = qInt2Sq q / (2 * qInt3 q) := by
  have hsq : (q ^ 2 + 1) ^ 2 ≠ 0 := pow_ne_zero 2 hq1
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have hc : 1 + (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 ≠ 0 := by
    rw [one_add_faceCos q hq1]; exact div_ne_zero (mul_ne_zero h2 h3) hsq
  rw [faceCos_coshEdge q hq h2 hq1, tetDihedralCos_eq _ h2 hc, one_add_faceCos q hq1,
    qInt2Sq_eq q hq, qInt3_eq q hq]
  rw [div_div_div_cancel_right₀ hsq, mul_div_assoc', div_div_div_cancel_right₀ hq2]

/-- **Octahedron.** `cos θ_O = −1 / [3]_q`. -/
theorem oct_dihedral_cos_eq (q : K) (hq : q ≠ 0) (h2 : (2 : K) ≠ 0) (hq1 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    octDihedralCos (faceCos (coshEdge q)) = -1 / qInt3 q := by
  have hsq : (q ^ 2 + 1) ^ 2 ≠ 0 := pow_ne_zero 2 hq1
  have hq2 : q ^ 2 ≠ 0 := pow_ne_zero 2 hq
  have hc : 1 + (q ^ 4 + 1) / (q ^ 2 + 1) ^ 2 ≠ 0 := by
    rw [one_add_faceCos q hq1]; exact div_ne_zero (mul_ne_zero h2 h3) hsq
  rw [faceCos_coshEdge q hq h2 hq1, octDihedralCos_eq _ h2 hc, qInt3_eq q hq]
  rw [div_eq_div_iff (by rwa [add_comm] at hc) (div_ne_zero h3 hq2)]
  field_simp
  ring

/-- `[2]_{q²} = [3]_q − 1`, so the tetrahedral cosine is `([3]_q − 1)/(2[3]_q)`, the argument of
`θ_T` in `halfDeficit`. -/
theorem qInt2Sq_eq_qInt3_sub_one (q : K) : qInt2Sq q = qInt3 q - 1 := by
  unfold qInt2Sq qInt3
  ring

end Generic

/-- The polynomial identity behind the deficit, over any commutative ring:
`(2x² − x + 1)² − (x+1)²(x−1)(3x−1) = x²(x − 3)²`. -/
theorem key_identity {R : Type*} [CommRing R] (x : R) :
    (2 * x ^ 2 - x + 1) ^ 2 - (x + 1) ^ 2 * ((x - 1) * (3 * x - 1)) = x ^ 2 * (x - 3) ^ 2 := by
  ring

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
    have : 0 ≤ q ^ 2 + q⁻¹ ^ 2 := by positivity
    linarith
  rw [one_sub_cos_half_deficit _ hx, qInt3_sub_three q hq]
  ring

end Real

end QOU.Nuclear.QTetFccDeficitClosedForm
