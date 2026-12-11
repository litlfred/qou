import Mathlib.Tactic

/-!
# The Whitehead deformation curve and the twist-knot filling polynomial

Human statement. In the four-tetrahedron triangulation of the Whitehead link complement
(SnapPy `L5a1`), keep cusp 0 complete and deform cusp 1. The deformation variety is a
rational curve: with `z = z₁`,

  `z₂ = 1/(2 − z)`, `z₃ = 1 − 1/z`, `z₄ = (z − 2)/(z − 1)`,

and every edge equation and both cusp-0 equations hold identically (`curve_solves`).
On this curve the cusp-1 holonomies are

  meridian `m = (z − 2)/(z(z − 1))`,  longitude `l = (z − 1)⁻⁴`  (`holonomy_meridian`,
  `holonomy_longitude`).

Put `w = z − 1`. Then `m = (w − 1)/(w(w + 1))` and `l = w⁻⁴`, so the `(1, n)` filling
`m · lⁿ = 1` (the twist knot `K_n`) is the polynomial equation

  `w^(4n+1) (w + 1) = w − 1`   (`filling_iff`, for `n ≥ 0`; `filling_iff_neg` for `n < 0`).

The complete point `w = i` solves it for every `n` (`complete_solves`: `i^(4n+1) = i`); the
geometric solution is the other root near `i`. Exponent `4n + 1 = ±(2c − 3)` is the
Gaussian integer of `TwistFillingQuadratic` (`(1+i)((1+2n) + 2n i) = 1 + (4n+1) i`).

Volume (Transcendental side, `TwistFillingVolume`): the shapes `z₂, z₄` lie in the
`D`-orbit of `w = z − 1` and `z₃` in that of `z`, so `Vol = 2D(z) + 2D(z − 1)`.

Pure field algebra; no ℝ, no π. The SnapPy gluing matrix is the input (rectangular form
`∏ zⱼ^{aⱼ}(1 − zⱼ)^{bⱼ} = 1`); this file proves the rational parameterisation solves it.
-/

set_option autoImplicit false

namespace QOU.Core.WhiteheadDeformationCurve

variable {F : Type*} [Field F]

/-- The four shapes along the deformation curve. -/
def z₂ (z : F) : F := 1 / (2 - z)
def z₃ (z : F) : F := 1 - 1 / z
def z₄ (z : F) : F := (z - 2) / (z - 1)

/-- Generic point of the curve: `z ∉ {0, 1, 2}`. -/
structure Generic (z : F) : Prop where
  h0 : z ≠ 0
  h1 : z - 1 ≠ 0
  h2 : 2 - z ≠ 0

/-- Edge and cusp-0 gluing equations hold identically along the curve. -/
theorem curve_solves (z : F) (g : Generic z) :
    z * z₄ z * (1 - z₂ z) * (1 - z₃ z) = 1 ∧
    (1 - z₂ z) * (1 - z₃ z) = z₂ z * z₃ z * (1 - z) * (1 - z₄ z) ∧
    z₄ z * (1 - z₂ z) * (1 - z₃ z) = z₃ z * (1 - z₄ z) ∧
    z₄ z ^ 2 * (1 - z₂ z) ^ 2 = z ^ 2 * z₃ z ^ 2 * (1 - z₄ z) ^ 2 := by
  have h0 := g.h0; have h1 := g.h1; have h2 := g.h2
  have h2' : z - 2 ≠ 0 := by intro h; apply h2; linear_combination -h
  unfold z₂ z₃ z₄
  refine ⟨?_, ?_, ?_, ?_⟩ <;> field_simp <;> ring

/-- Cusp-1 meridian holonomy `z₄(1 − z₃)`. -/
theorem holonomy_meridian (z : F) (g : Generic z) :
    z₄ z * (1 - z₃ z) = (z - 2) / (z * (z - 1)) := by
  have h0 := g.h0; have h1 := g.h1
  unfold z₃ z₄; field_simp; ring

/-- Cusp-1 longitude holonomy `z₂(1 − z₃)(1 − z₄) / (z₃(1 − z₁)(1 − z₂))`. -/
theorem holonomy_longitude (z : F) (g : Generic z) :
    z₂ z * (1 - z₃ z) * (1 - z₄ z) / (z₃ z * (1 - z) * (1 - z₂ z)) = 1 / (z - 1) ^ 4 := by
  have h0 := g.h0; have h1 := g.h1; have h2 := g.h2
  have h1' : 1 - z ≠ 0 := by intro h; apply h1; linear_combination -h
  have h3 : 1 - z ≠ 0 := h1'
  unfold z₂ z₃ z₄
  rw [div_eq_div_iff]
  · field_simp; ring
  · have : (1 : F) - 1 / (2 - z) = (1 - z) / (2 - z) := by field_simp; ring
    rw [this]
    have : (1 : F) - 1 / z = (z - 1) / z := by field_simp
    rw [this]
    exact mul_ne_zero (mul_ne_zero (div_ne_zero h1 h0) h3) (div_ne_zero h3 h2)
  · exact pow_ne_zero _ h1

/-- In `w = z − 1`: the `(1, n)` filling `m · lⁿ = 1` with `n ≥ 0` is
`w^(4n+1)(w + 1) = w − 1`. -/
theorem filling_iff (w : F) (hw0 : w ≠ 0) (hw1 : w + 1 ≠ 0) (n : ℕ) :
    (w - 1) / (w * (w + 1)) * (1 / w ^ 4) ^ n = 1 ↔ w ^ (4 * n + 1) * (w + 1) = w - 1 := by
  have hp : w ^ (4 * n + 1) ≠ 0 := pow_ne_zero _ hw0
  rw [one_div, inv_pow, ← pow_mul]
  constructor
  · intro h
    field_simp at h
    linear_combination -h
  · intro h
    field_simp
    linear_combination -h

/-- For `n < 0`, write `n = −(k+1)`; then `4n + 1 = −(4k + 3)` and the filling is
`(w − 1) w^(4k+3) = w + 1`. -/
theorem filling_iff_neg (w : F) (hw0 : w ≠ 0) (hw1 : w + 1 ≠ 0) (k : ℕ) :
    (w - 1) / (w * (w + 1)) * (w ^ 4) ^ (k + 1) = 1 ↔ (w - 1) * w ^ (4 * k + 3) = w + 1 := by
  rw [← pow_mul]
  have e : 4 * (k + 1) = (4 * k + 3) + 1 := by ring
  rw [e, pow_succ]
  constructor
  · intro h
    field_simp at h
    linear_combination h
  · intro h
    field_simp
    linear_combination h

/-- The complete point `w = i` (`i² = −1`) solves every filling polynomial: it is the
spurious root, `i^(4n+1) = i` and `i(i + 1) = i − 1`. -/
theorem complete_solves (i : F) (hi : i ^ 2 = -1) (n : ℕ) :
    i ^ (4 * n + 1) * (i + 1) = i - 1 := by
  have h4 : i ^ 4 = 1 := by
    have : i ^ 4 = (i ^ 2) ^ 2 := by ring
    rw [this, hi]; norm_num
  rw [pow_succ, pow_mul, h4, one_pow, one_mul]
  linear_combination hi

/-- `4₁` (`n = 1`): `w⁵(w+1) − (w−1) = (w² + 1)(w⁴ + w³ − w² − w + 1)`. -/
theorem fig8_factor (w : F) :
    w ^ 5 * (w + 1) - (w - 1) = (w ^ 2 + 1) * (w ^ 4 + w ^ 3 - w ^ 2 - w + 1) := by ring

/-- `5₂` (`n = −2`, `k = 1`): `(w−1)w⁷ − (w+1) = (w² + 1)(w³ − w − 1)(w³ − w² + 1)`;
the plastic cubic `w³ = w + 1` appears. -/
theorem fiveTwo_factor (w : F) :
    (w - 1) * w ^ 7 - (w + 1) = (w ^ 2 + 1) * (w ^ 3 - w - 1) * (w ^ 3 - w ^ 2 + 1) := by ring

/-- `6₁` (`n = 2`). -/
theorem sixOne_factor (w : F) :
    w ^ 9 * (w + 1) - (w - 1) =
      (w ^ 2 + 1) * (w ^ 8 + w ^ 7 - w ^ 6 - w ^ 5 + w ^ 4 + w ^ 3 - w ^ 2 - w + 1) := by ring

end QOU.Core.WhiteheadDeformationCurve
