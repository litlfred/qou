import Mathlib.Tactic

/-!
# QOU.Core.FiveTwoFormalGaussian — the algebraic half of Ohtsuki's `5₂` asymptotics

Ohtsuki's Theorem 1.1 (library `104171-qt-83`) says
`⟨5₂⟩_N = e^{Nζ} N^{3/2} ω (1 + Σ_{i ≤ d} κ_i ħ^i + O(ħ^{d+1}))`, `ħ = 2π√−1/N`,
and prints `ω` and `κ₁`. His proof has two halves:

1. **analytic** — Poisson summation, and that the sum is dominated by one saddle
   point, with the steepest-descent error estimate;
2. **algebraic** — the formal Gaussian expansion of the summand at that saddle,
   which produces `ω` and every `κ_i` as rational functions of the shape.

This file does the algebraic half, over any field of characteristic `0`. Nothing here
uses `ℝ`, `ℂ`, a limit or a measured value; the residual analytic input stays in
`QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` as `OhtsukiAsymptotic`.

## The summand

Ohtsuki's formula (7), rewritten with `(q)_n (q̄)_{N−1−n} = N` and
`(q̄)_m = (−1)^m q^{−m(m+1)/2} (q)_m`, is

    ⟨5₂⟩_N = N² q · Σ_{i,j ≥ 0, i+j < N}  q^{−ij} / ((q)_i (q)_j²).

With `x = q^i`, `y = q^j` and `log (q)_n = ħ⁻¹(π²/6 − Li₂(x)) + ½ log(1 − x)
+ ½ log N + iπ/4 − ħ/24 − Σ_m B_{2m}/(2m)! ħ^{2m−1} Li_{2−2m}(x)` (Euler–Maclaurin;
the constant part was checked to `10⁻²⁸` in `computations/probes/five_two_kappa/`), the
summand is `exp(V/ħ + W₀ + Σ ħ^{2m−1} W_m)` with

    V  = Li₂(x) + 2 Li₂(y) − uv,     W₀ = −½ log(1 − x) − log(1 − y),
    W_m = B_{2m}/(2m)! · (Li_{2−2m}(x) + 2 Li_{2−2m}(y)).

## Results

* `saddle_iff` — the critical equations `(1 − x) y = 1`, `x (1 − y)² = 1` hold exactly
  when `x = 1 − 1/y` and `(y − 1)³ = y`: **Ohtsuki's cubic is the saddle equation**.
* `hessDet_eq` — the Hessian determinant of `V` at the saddle is `−(2y + 1)`
  (an identity, before the cubic is used). So the saddle is non-degenerate
  (`hessDet_ne_zero`), and `|N(2y+1)| = 23` explains the powers of `23` below.
* `gaussPrefactor_eq` — the Gaussian prefactor `−1/(det H · (1 − x)(1 − y)²)` equals
  `(y − 1)/(2y + 1)`, i.e. `ω² = √−1 (y₀ − 1)/(2y₀ + 1)`: Ohtsuki's `ω`, derived.
* `twoLoop_add_eq_kappa1` and `kappa1_eq_ohtsuki` — the two-loop Feynman formula
  (`twoLoop`, Wick contractions of the cubic and quartic vertices) plus the
  constant `9/8` (`q` contributes `1`, the three Pochhammer constants `3/24`)
  equals Ohtsuki's printed `κ₁ = ((37/4)y² − (31/6)y + 35/8)/(2y+1)³ + 1`.
  **κ₁ is now a theorem, not a transcription.**
* `kappa2`, `kappa3`, `kappa4` — the next three coefficients, which Ohtsuki does not
  print, as exact elements of `ℚ(y₀)`. They come from the same formal Gaussian
  expansion carried to order `ħ⁴` by exact arithmetic
  (`computations/probes/five_two_kappa/gauss_exact.py`), and agree with
  high-precision values of `⟨5₂⟩_N` (`N = 150…500`) to 13 digits for `κ₂` and
  10 digits for `κ₃`. They are definitions here; the Wick computation that produces
  them is in the script, not yet in Lean.

## Base ring (§7c)

`{F : Type*} [Field F] [CharZero F]`. `CharZero` is used only to exclude `2y + 1 = 0`
(which would force `23 = 0`).

-- Ref: [ohtsuki2016] Ohtsuki, On the asymptotic expansion of the Kashaev invariant of the 5₂ knot, Quantum Topol. 7 (2016) 669-735, doi:10.4171/QT/83.
-- Ref: [dimofte-garoufalidis2013] Dimofte, Garoufalidis, The quantum content of the gluing equations, Geom. Topol. 17 (2013) 1253-1315.
-/

namespace QOU.Core.FiveTwoFormalGaussian

variable {F : Type*} [Field F]

/-! ## Rational polylogarithms `Li_{−n}` -/

/-- `Li₀(z) = z/(1 − z)`. -/
def li0 (z : F) : F := z / (1 - z)
/-- `Li₋₁(z) = z/(1 − z)²`. -/
def liM1 (z : F) : F := z / (1 - z) ^ 2
/-- `Li₋₂(z) = z(1 + z)/(1 − z)³`. -/
def liM2 (z : F) : F := z * (1 + z) / (1 - z) ^ 3

/-- Ohtsuki's cubic `(y − 1)³ = y`. -/
def IsOhtsukiCubic (y : F) : Prop := y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0

theorem cubic_ne_zero {y : F} (h : IsOhtsukiCubic y) : y ≠ 0 := by
  intro hy; rw [IsOhtsukiCubic, hy] at h; norm_num at h

theorem cubic_ne_one {y : F} (h : IsOhtsukiCubic y) : y ≠ 1 := by
  intro hy; rw [IsOhtsukiCubic, hy] at h; norm_num at h

theorem cubic_two_mul_add_one_ne_zero [CharZero F] {y : F} (h : IsOhtsukiCubic y) :
    2 * y + 1 ≠ 0 := by
  intro hc
  have hy : y = -(1 / 2 : F) := by linear_combination hc / 2
  rw [IsOhtsukiCubic, hy] at h
  norm_num at h

/-- The saddle `x`-coordinate `x = 1 − 1/y`. -/
def saddleX (y : F) : F := 1 - y⁻¹

/-! ## The saddle equations are Ohtsuki's cubic -/

/-- **The critical-point equations of `V = Li₂(x) + 2Li₂(y) − uv`**, exponentiated:
`∂_u V = 0 ⇔ (1 − x) y = 1` and `∂_v V = 0 ⇔ x (1 − y)² = 1` (up to the `2πi`
branch integers). They hold exactly at `x = 1 − 1/y` with `(y − 1)³ = y`. -/
theorem saddle_iff {x y : F} (hy : y ≠ 0) :
    ((1 - x) * y = 1 ∧ x * (1 - y) ^ 2 = 1) ↔ (x = saddleX y ∧ IsOhtsukiCubic y) := by
  unfold saddleX IsOhtsukiCubic
  constructor
  · rintro ⟨h1, h2⟩
    have hx : x = 1 - y⁻¹ := by
      field_simp; linear_combination -h1
    refine ⟨hx, ?_⟩
    rw [hx] at h2
    field_simp at h2
    linear_combination h2
  · rintro ⟨hx, hc⟩
    subst hx
    constructor
    · field_simp; ring
    · field_simp; linear_combination hc

/-! ## The saddle values of the rational polylogarithms -/

theorem li0_saddleX {y : F} (hy : y ≠ 0) : li0 (saddleX y) = y - 1 := by
  unfold li0 saddleX; field_simp; ring

theorem liM1_saddleX {y : F} (hy : y ≠ 0) : liM1 (saddleX y) = y * (y - 1) := by
  unfold liM1 saddleX; field_simp; ring

theorem liM2_saddleX {y : F} (hy : y ≠ 0) :
    liM2 (saddleX y) = y * (y - 1) * (2 * y - 1) := by
  unfold liM2 saddleX; field_simp; ring

/-! ## Hessian and Gaussian prefactor -/

/-- `det` of the Hessian `[[Li₀(x), −1], [−1, 2Li₀(y)]]` of `V`. -/
def hessDet (x y : F) : F := li0 x * (2 * li0 y) - 1

/-- **The Hessian determinant at the saddle is `−(2y + 1)`**, for every `y ≠ 0, 1`. -/
theorem hessDet_eq {y : F} (hy0 : y ≠ 0) (hy1 : y ≠ 1) :
    hessDet (saddleX y) y = -(2 * y + 1) := by
  have h1 : (1 : F) - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  rw [hessDet, li0_saddleX hy0, li0]
  field_simp
  ring

theorem hessDet_ne_zero [CharZero F] {y : F} (h : IsOhtsukiCubic y) :
    hessDet (saddleX y) y ≠ 0 := by
  rw [hessDet_eq (cubic_ne_zero h) (cubic_ne_one h)]
  exact neg_ne_zero.2 (cubic_two_mul_add_one_ne_zero h)

/-- **The Gaussian prefactor at the saddle.** The formal Gaussian integral gives
`ω² = −√−1 / (det(−H) · (1 − x)(1 − y)²)`; for a `2 × 2` Hessian `det(−H) = det H`,
so `ω² / √−1 = −1/(det H · (1 − x)(1 − y)²)`. On the cubic this is
`(y − 1)/(2y + 1)` — Ohtsuki's `ω² = √−1 (y₀ − 1)/(2y₀ + 1)`. -/
theorem gaussPrefactor_eq [CharZero F] {y : F} (h : IsOhtsukiCubic y) :
    -1 / (hessDet (saddleX y) y * (1 - saddleX y) * (1 - y) ^ 2) = (y - 1) / (2 * y + 1) := by
  have hy0 := cubic_ne_zero h
  have hy1 : (1 : F) - y ≠ 0 := sub_ne_zero.2 (Ne.symm (cubic_ne_one h))
  have h2 := cubic_two_mul_add_one_ne_zero h
  rw [hessDet_eq hy0 (cubic_ne_one h), saddleX]
  unfold IsOhtsukiCubic at h
  field_simp
  linear_combination (-(2 * y + 1) + 2 * y) * h

/-! ## Two loops: `κ₁` -/

/-- **The two-loop coefficient** of the formal Gaussian expansion at `(x, y)`.
With covariance `C = (−H)⁻¹` and the separable vertices
`V₃ = (A₃ z₁³ + B₃ z₂³)/6`, `V₄ = (A₄ z₁⁴ + B₄ z₂⁴)/24`,
`W₀ = a₁ z₁ + b₁ z₂ + (a₂ z₁² + b₂ z₂²)/2 + …`, `W₁ = (Li₀(x) + 2Li₀(y))/12`
(`A_k = Li_{2−k}(x)`, `B_k = 2Li_{2−k}(y)`, `a_k = ½Li_{1−k}(x)`, `b_k = Li_{1−k}(y)`),
it is `⟨V₄⟩ + ⟨W₀⁽²⁾⟩ + ½⟨(W₀⁽¹⁾)²⟩ + ⟨W₀⁽¹⁾V₃⟩ + ½⟨V₃²⟩ + W₁` by Wick's theorem. -/
def twoLoop (x y : F) : F :=
  let d := hessDet x y
  let C00 := -(2 * li0 y) / d
  let C11 := -li0 x / d
  let C01 := -1 / d
  let A3 := liM1 x
  let A4 := liM2 x
  let B3 := 2 * liM1 y
  let B4 := 2 * liM2 y
  let a1 := li0 x / 2
  let a2 := liM1 x / 2
  let b1 := li0 y
  let b2 := liM1 y
  (A4 * 3 * C00 ^ 2 + B4 * 3 * C11 ^ 2) / 24 + (a2 * C00 + b2 * C11) / 2
    + (a1 ^ 2 * C00 + 2 * a1 * b1 * C01 + b1 ^ 2 * C11) / 2
    + (a1 * A3 * 3 * C00 ^ 2 + a1 * B3 * 3 * C01 * C11 + b1 * A3 * 3 * C00 * C01
        + b1 * B3 * 3 * C11 ^ 2) / 6
    + (A3 ^ 2 * 15 * C00 ^ 3 + 2 * A3 * B3 * (9 * C00 * C11 * C01 + 6 * C01 ^ 3)
        + B3 ^ 2 * 15 * C11 ^ 3) / 72
    + (li0 x + 2 * li0 y) / 12

/-- `κ₁` as an element of `ℚ(y₀)`. -/
def kappa1 (y : F) : F := 14893 / 12696 - 583 / 2116 * y + 275 / 2116 * y ^ 2

/-- **`κ₁` is the two-loop coefficient plus `9/8`.** The `9/8` is `1` from the overall
`q` and `3/24` from the `−ħ/24` constants of the three Pochhammer symbols. -/
theorem twoLoop_add_eq_kappa1 [CharZero F] {y : F} (h : IsOhtsukiCubic y) :
    twoLoop (saddleX y) y + 9 / 8 = kappa1 y := by
  have hy0 := cubic_ne_zero h
  have hy1 : (1 : F) - y ≠ 0 := sub_ne_zero.2 (Ne.symm (cubic_ne_one h))
  have hy1' : y - 1 ≠ 0 := sub_ne_zero.2 (cubic_ne_one h)
  have h2 := cubic_two_mul_add_one_ne_zero h
  have hd := hessDet_eq hy0 (cubic_ne_one h)
  have key : twoLoop (saddleX y) y + 9 / 8 - kappa1 y
      = (y ^ 3 - 3 * y ^ 2 + 2 * y - 1)
        * (-6 * (y - 1) ^ 2 * (1100 * y ^ 3 + 1518 * y ^ 2 + 417 * y + 139))
        / (6348 * (y - 1) ^ 3 * (2 * y + 1) ^ 3) := by
    simp only [twoLoop]
    rw [hd, li0_saddleX hy0, liM1_saddleX hy0, liM2_saddleX hy0]
    unfold li0 liM1 liM2 kappa1
    obtain ⟨w, hw⟩ : ∃ w, w = 2 * y + 1 := ⟨_, rfl⟩
    rw [← hw] at h2 ⊢
    field_simp
    rw [hw]
    ring
  unfold IsOhtsukiCubic at h
  rw [h, zero_mul, zero_div, sub_eq_zero] at key
  exact key

/-- **`κ₁` agrees with both of Ohtsuki's printed forms.** -/
theorem kappa1_eq_ohtsuki [CharZero F] {y : F} (h : IsOhtsukiCubic y) :
    kappa1 y = ((37 / 4) * y ^ 2 - (31 / 6) * y + 35 / 8) / (2 * y + 1) ^ 3 + 1 ∧
    kappa1 y = (1650 * y ^ 2 - 3498 * y + 2197) / 12696 + 1 := by
  have h2 := cubic_two_mul_add_one_ne_zero h
  have key : kappa1 y - (((37 / 4) * y ^ 2 - (31 / 6) * y + 35 / 8) / (2 * y + 1) ^ 3 + 1)
      = (y ^ 3 - 3 * y ^ 2 + 2 * y - 1) * (4 * (3300 * y ^ 2 + 7854 * y + 13337))
        / (12696 * (2 * y + 1) ^ 3) := by
    unfold kappa1
    obtain ⟨w, hw⟩ : ∃ w, w = 2 * y + 1 := ⟨_, rfl⟩
    rw [← hw] at h2 ⊢
    field_simp
    rw [hw]
    ring
  unfold IsOhtsukiCubic at h
  rw [h, zero_mul, zero_div, sub_eq_zero] at key
  exact ⟨key, by unfold kappa1; ring⟩

/-! ## Higher loops (exact values; the Wick computation is in the script) -/

/-- `κ₂ ∈ ℚ(y₀)`, denominators `2⁷·3²·23³`. -/
def kappa2 (y : F) : F :=
  9260027 / 14016384 - 160429 / 584016 * y + 165979 / 1168032 * y ^ 2

/-- `κ₃ ∈ ℚ(y₀)`, denominators `2¹⁰·3⁴·5·23⁵` (the `5` is from `B₄ = −1/30`). -/
def kappa3 (y : F) : F :=
  647242456987 / 2669280168960 - 19310210179 / 148293342720 * y
    + 11317646873 / 148293342720 * y ^ 2

/-- `κ₄ ∈ ℚ(y₀)`, denominators `2¹⁵·3⁵·5·23⁶`. -/
def kappa4 (y : F) : F :=
  395675041672877 / 5893770613063680 - 2468330282699 / 61393443886080 * y
    + 6707879907679 / 245573775544320 * y ^ 2

end QOU.Core.FiveTwoFormalGaussian
