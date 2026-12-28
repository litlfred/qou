import QOU.Core.RingInverse

/-!
# QOU.Core.FiveTwoFormalGaussian — the algebraic half of Ohtsuki's `5₂` asymptotics

Ohtsuki's Theorem 1.1 (library `104171-qt-83`) says
`⟨5₂⟩_N = e^{Nζ} N^{3/2} ω (1 + Σ_{i ≤ d} κ_i ħ^i + O(ħ^{d+1}))`, `ħ = 2π√−1/N`,
and prints `ω` and `κ₁`. His proof has two halves:

1. **analytic** — Poisson summation, and that the sum is dominated by one saddle
   point, with the steepest-descent error estimate;
2. **algebraic** — the formal Gaussian expansion of the summand at that saddle,
   which produces `ω` and every `κ_i` as rational functions of the shape.

This file does the algebraic half, over any commutative ring in which `6` and `23`
are units; each theorem states which of the two it needs. Nothing here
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
  where `23` is a unit (`hessDet_isUnit`), and `|N(2y+1)| = 23` explains the powers of `23` below.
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

`{F : Type*} [CommRing F]`, with `a/b` read as `a * Ring.inverse b`. A root `y` of the cubic is
automatically a unit, and so is `1 − y` (`cubic_isUnit`, `cubic_isUnit_one_sub`). The other
denominator satisfies `(2y + 1)(4y² − 14y + 15) = 23` (`cubic_two_mul_add_one_mul`), so it is a
unit exactly where `23` is one; `6` is inverted in the Wick coefficients.

-- Ref: [ohtsuki2016] Ohtsuki, On the asymptotic expansion of the Kashaev invariant of the 5₂ knot, Quantum Topol. 7 (2016) 669-735, doi:10.4171/QT/83.
-- Ref: [dimofte-garoufalidis-2013] Dimofte, Garoufalidis, The quantum content of the gluing equations, Geom. Topol. 17 (2013) 1253-1315.
-/

namespace QOU.Core.FiveTwoFormalGaussian

open QOU.Core.RingInverse

variable {F : Type*} [CommRing F]

/-! ## Rational polylogarithms `Li_{−n}` -/

/-- `Li₀(z) = z/(1 − z)`. -/
noncomputable def li0 (z : F) : F := z * Ring.inverse (1 - z)
/-- `Li₋₁(z) = z/(1 − z)²`. -/
noncomputable def liM1 (z : F) : F := z * Ring.inverse (1 - z) ^ 2
/-- `Li₋₂(z) = z(1 + z)/(1 − z)³`. -/
noncomputable def liM2 (z : F) : F := z * (1 + z) * Ring.inverse (1 - z) ^ 3

/-- Ohtsuki's cubic `(y − 1)³ = y`. -/
def IsOhtsukiCubic (y : F) : Prop := y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0

/-- A root of the cubic is a unit: `y (y² − 3y + 2) = 1`. -/
theorem cubic_isUnit {y : F} (h : IsOhtsukiCubic y) : IsUnit y := by
  unfold IsOhtsukiCubic at h
  exact IsUnit.of_mul_eq_one (a := y) (y ^ 2 - 3 * y + 2) (by linear_combination h)

theorem cubic_inverse_one_sub {y : F} (h : IsOhtsukiCubic y) :
    Ring.inverse (1 - y) = 2 * y - y ^ 2 := by
  unfold IsOhtsukiCubic at h
  exact inverse_eq_of_mul_eq_one (by linear_combination h)

/-- `1 − y` is a unit too: `(1 − y)(2y − y²) = 1`. -/
theorem cubic_isUnit_one_sub {y : F} (h : IsOhtsukiCubic y) : IsUnit (1 - y) := by
  unfold IsOhtsukiCubic at h
  exact IsUnit.of_mul_eq_one (a := (1 - y)) (2 * y - y ^ 2) (by linear_combination h)

/-- `(2y + 1)(4y² − 14y + 15) = 23` on the cubic. -/
theorem cubic_two_mul_add_one_mul {y : F} (h : IsOhtsukiCubic y) :
    (2 * y + 1) * (4 * y ^ 2 - 14 * y + 15) = 23 := by
  unfold IsOhtsukiCubic at h
  linear_combination 8 * h

theorem cubic_isUnit_two_mul_add_one {y : F} (h : IsOhtsukiCubic y) (h23 : IsUnit (23 : F)) :
    IsUnit (2 * y + 1) := by
  rw [← cubic_two_mul_add_one_mul h] at h23
  exact isUnit_of_mul_isUnit_left h23

theorem cubic_inverse_two_mul_add_one {y : F} (h : IsOhtsukiCubic y) (h23 : IsUnit (23 : F)) :
    Ring.inverse (2 * y + 1) = (4 * y ^ 2 - 14 * y + 15) * Ring.inverse 23 := by
  apply inverse_eq_of_mul_eq_one
  linear_combination Ring.inverse 23 * cubic_two_mul_add_one_mul h + Ring.mul_inverse_cancel _ h23

/-- The saddle `x`-coordinate `x = 1 − 1/y`. -/
noncomputable def saddleX (y : F) : F := 1 - Ring.inverse y

/-! ## The saddle equations are Ohtsuki's cubic -/

/-- **The critical-point equations of `V = Li₂(x) + 2Li₂(y) − uv`**, exponentiated:
`∂_u V = 0 ⇔ (1 − x) y = 1` and `∂_v V = 0 ⇔ x (1 − y)² = 1` (up to the `2πi`
branch integers). They hold exactly at `x = 1 − 1/y` with `(y − 1)³ = y`. -/
theorem saddle_iff {x y : F} :
    ((1 - x) * y = 1 ∧ x * (1 - y) ^ 2 = 1) ↔ (x = saddleX y ∧ IsOhtsukiCubic y) := by
  unfold saddleX
  constructor
  · rintro ⟨h1, h2⟩
    have hx : Ring.inverse y = 1 - x := inverse_eq_of_mul_eq_one (by linear_combination h1)
    refine ⟨by rw [hx]; ring, ?_⟩
    unfold IsOhtsukiCubic
    linear_combination y * h2 + (1 - y) ^ 2 * h1
  · rintro ⟨hx, hc⟩
    have hy := Ring.mul_inverse_cancel _ (cubic_isUnit hc)
    unfold IsOhtsukiCubic at hc
    subst hx
    constructor
    · linear_combination hy
    · linear_combination Ring.inverse y * hc + (2 * y - y ^ 2) * hy

/-! ## The saddle values of the rational polylogarithms -/

theorem inverse_one_sub_saddleX {y : F} (hy : IsUnit y) : Ring.inverse (1 - saddleX y) = y := by
  unfold saddleX
  apply inverse_eq_of_mul_eq_one
  linear_combination Ring.mul_inverse_cancel y hy

theorem li0_saddleX {y : F} (hy : IsUnit y) : li0 (saddleX y) = y - 1 := by
  rw [li0, inverse_one_sub_saddleX hy, saddleX]
  linear_combination -Ring.mul_inverse_cancel y hy

theorem liM1_saddleX {y : F} (hy : IsUnit y) : liM1 (saddleX y) = y * (y - 1) := by
  rw [liM1, inverse_one_sub_saddleX hy, saddleX]
  linear_combination -y * Ring.mul_inverse_cancel y hy

theorem liM2_saddleX {y : F} (hy : IsUnit y) :
    liM2 (saddleX y) = y * (y - 1) * (2 * y - 1) := by
  rw [liM2, inverse_one_sub_saddleX hy, saddleX]
  linear_combination (-3 * y ^ 2 + y + y ^ 2 * Ring.inverse y) * Ring.mul_inverse_cancel y hy

/-! ## Hessian and Gaussian prefactor -/

/-- `det` of the Hessian `[[Li₀(x), −1], [−1, 2Li₀(y)]]` of `V`. -/
noncomputable def hessDet (x y : F) : F := li0 x * (2 * li0 y) - 1

/-- **The Hessian determinant at the saddle is `−(2y + 1)`**, whenever `y` and `1 − y` are
units. -/
theorem hessDet_eq {y : F} (hy0 : IsUnit y) (hy1 : IsUnit (1 - y)) :
    hessDet (saddleX y) y = -(2 * y + 1) := by
  rw [hessDet, li0_saddleX hy0, li0]
  linear_combination -2 * y * Ring.mul_inverse_cancel _ hy1

theorem hessDet_isUnit {y : F} (h : IsOhtsukiCubic y) (h23 : IsUnit (23 : F)) :
    IsUnit (hessDet (saddleX y) y) := by
  rw [hessDet_eq (cubic_isUnit h) (cubic_isUnit_one_sub h)]
  exact (cubic_isUnit_two_mul_add_one h h23).neg

/-- **The Gaussian prefactor at the saddle.** The formal Gaussian integral gives
`ω² = −√−1 / (det(−H) · (1 − x)(1 − y)²)`; for a `2 × 2` Hessian `det(−H) = det H`,
so `ω² / √−1 = −1/(det H · (1 − x)(1 − y)²)`. On the cubic this is
`(y − 1)/(2y + 1)` — Ohtsuki's `ω² = √−1 (y₀ − 1)/(2y₀ + 1)`. -/
theorem gaussPrefactor_eq {y : F} (h : IsOhtsukiCubic y) (h23 : IsUnit (23 : F)) :
    -Ring.inverse (hessDet (saddleX y) y * (1 - saddleX y) * (1 - y) ^ 2)
      = (y - 1) * Ring.inverse (2 * y + 1) := by
  have hy := Ring.mul_inverse_cancel _ (cubic_isUnit h)
  have hw := Ring.mul_inverse_cancel _ (cubic_isUnit_two_mul_add_one h h23)
  rw [hessDet_eq (cubic_isUnit h) (cubic_isUnit_one_sub h), saddleX,
    inverse_eq_of_mul_eq_one (b := (1 - y) * Ring.inverse (2 * y + 1))]
  · ring
  · unfold IsOhtsukiCubic at h
    generalize Ring.inverse (2 * y + 1) = i at hw ⊢
    generalize Ring.inverse y = s at hy ⊢
    linear_combination (y - 1) ^ 3 * s * hw + s * h + hy

/-! ## Two loops: `κ₁` -/

/-- **The two-loop coefficient** of the formal Gaussian expansion at `(x, y)`.
With covariance `C = (−H)⁻¹` and the separable vertices
`V₃ = (A₃ z₁³ + B₃ z₂³)/6`, `V₄ = (A₄ z₁⁴ + B₄ z₂⁴)/24`,
`W₀ = a₁ z₁ + b₁ z₂ + (a₂ z₁² + b₂ z₂²)/2 + …`, `W₁ = (Li₀(x) + 2Li₀(y))/12`
(`A_k = Li_{2−k}(x)`, `B_k = 2Li_{2−k}(y)`, `a_k = ½Li_{1−k}(x)`, `b_k = Li_{1−k}(y)`),
it is `⟨V₄⟩ + ⟨W₀⁽²⁾⟩ + ½⟨(W₀⁽¹⁾)²⟩ + ⟨W₀⁽¹⁾V₃⟩ + ½⟨V₃²⟩ + W₁` by Wick's theorem. -/
noncomputable def twoLoop (x y : F) : F :=
  let d := Ring.inverse (hessDet x y)
  let C00 := -(2 * li0 y) * d
  let C11 := -li0 x * d
  let C01 := -d
  let A3 := liM1 x
  let A4 := liM2 x
  let B3 := 2 * liM1 y
  let B4 := 2 * liM2 y
  let a1 := li0 x * Ring.inverse 2
  let a2 := liM1 x * Ring.inverse 2
  let b1 := li0 y
  let b2 := liM1 y
  (A4 * 3 * C00 ^ 2 + B4 * 3 * C11 ^ 2) * Ring.inverse 24
    + (a2 * C00 + b2 * C11) * Ring.inverse 2
    + (a1 ^ 2 * C00 + 2 * a1 * b1 * C01 + b1 ^ 2 * C11) * Ring.inverse 2
    + (a1 * A3 * 3 * C00 ^ 2 + a1 * B3 * 3 * C01 * C11 + b1 * A3 * 3 * C00 * C01
        + b1 * B3 * 3 * C11 ^ 2) * Ring.inverse 6
    + (A3 ^ 2 * 15 * C00 ^ 3 + 2 * A3 * B3 * (9 * C00 * C11 * C01 + 6 * C01 ^ 3)
        + B3 ^ 2 * 15 * C11 ^ 3) * Ring.inverse 72
    + (li0 x + 2 * li0 y) * Ring.inverse 12

/-- `κ₁ = (1650 y² − 3498 y + 14893)/12696`, an element of `ℤ[1/6, 1/23][y₀]`. -/
noncomputable def kappa1 (y : F) : F :=
  (1650 * y ^ 2 - 3498 * y + 14893) * Ring.inverse 12696

/-- **`κ₁` is the two-loop coefficient plus `9/8`.** The `9/8` is `1` from the overall
`q` and `3/24` from the `−ħ/24` constants of the three Pochhammer symbols. -/
theorem twoLoop_add_eq_kappa1 {y : F} (h : IsOhtsukiCubic y) (h6 : IsUnit (6 : F))
    (h23 : IsUnit (23 : F)) :
    twoLoop (saddleX y) y + 9 * Ring.inverse 8 = kappa1 y := by
  have h2 : IsUnit (2 : F) := isUnit_of_mul_isUnit_left (y := 3) (by norm_num; exact h6)
  have eh : (72 : F) * Ring.inverse 72 = 1 := by
    refine Ring.mul_inverse_cancel _ ?_
    rw [show (72 : F) = 6 * 6 * 2 by norm_num]
    exact (h6.mul h6).mul h2
  have ej : (23 : F) * Ring.inverse 23 = 1 := Ring.mul_inverse_cancel _ h23
  have inv : ∀ n c : F, n * c = 72 → Ring.inverse n = c * Ring.inverse 72 := fun n c hn =>
    inverse_eq_of_mul_eq_one (by rw [← mul_assoc, hn, eh])
  have hd : Ring.inverse (hessDet (saddleX y) y)
      = -((4 * y ^ 2 - 14 * y + 15) * Ring.inverse 23) := by
    rw [hessDet_eq (cubic_isUnit h) (cubic_isUnit_one_sub h), ← cubic_inverse_two_mul_add_one h h23]
    refine inverse_eq_of_mul_eq_one ?_
    linear_combination Ring.mul_inverse_cancel _ (cubic_isUnit_two_mul_add_one h h23)
  have h0 := li0_saddleX (cubic_isUnit h)
  have h1 := liM1_saddleX (cubic_isUnit h)
  have hy2 := liM2_saddleX (cubic_isUnit h)
  have hk : Ring.inverse (12696 : F) = 3 * Ring.inverse 72 * Ring.inverse 23 ^ 2 :=
    inverse_eq_of_mul_eq_one (by
      linear_combination (529 * Ring.inverse (23 : F) ^ 2) * eh + (23 * Ring.inverse (23 : F) + 1) * ej)
  have hi := cubic_inverse_one_sub h
  unfold IsOhtsukiCubic at h
  have l0 : li0 y = -(y - 1) ^ 2 := by rw [li0, hi]; linear_combination -h
  have l1 : liM1 y = y - 1 := by
    rw [liM1, hi]; linear_combination (y ^ 2 - y - 1) * h
  have l2 : liM2 y = -(y + 1) := by
    rw [liM2, hi]
    linear_combination (-y^5 + 2*y^4 + 2*y^3 - 3*y^2 - 3*y - 1) * h
  have hy2' : liM2 (saddleX y) = 3 * y ^ 2 - 3 * y + 2 := by
    rw [hy2]; linear_combination 2 * h
  simp only [twoLoop, kappa1]
  rw [hd, h0, h1, hy2', l0, l1, l2, hk, inv 24 3 (by norm_num), inv 2 36 (by norm_num),
    inv 6 12 (by norm_num), inv 12 6 (by norm_num), inv 8 9 (by norm_num)]
  generalize Ring.inverse (72 : F) = h' at eh ⊢
  generalize Ring.inverse (23 : F) = j at ej ⊢
  have c00 : -(2 * -(y - 1) ^ 2) * -((4 * y ^ 2 - 14 * y + 15) * j)
      = j * (-18 * y ^ 2 + 40 * y - 10) := by linear_combination (20 - 8*y) * j * h
  have c11 : -(y - 1) * -((4 * y ^ 2 - 14 * y + 15) * j)
      = j * (-6 * y ^ 2 + 21 * y - 11) := by linear_combination (4) * j * h
  rw [c00, c11]
  linear_combination
      (h'^3*(-839808*j*y + 1026432*j) + h'^2*(419904*j^2*y^4 - 1508544*j^2*y^3 +
        1886976*j^2*y^2 - 927936*j^2*y + 546912*j^2 - 10368*j*y^2 + 12960*j*y - 44064*j) +
        h'*(-87480*j^3*y^7 + 512808*j^3*y^6 - 1188984*j^3*y^5 + 1494576*j^3*y^4 -
        1447320*j^3*y^3 + 1305252*j^3*y^2 - 758136*j^3*y + 17208*j^3 + 2592*j^2*y^5 -
        17424*j^2*y^4 + 60804*j^2*y^3 - 99576*j^2*y^2 + 71928*j^2*y - 8334*j^2 - 216*j*y^3 +
        972*j*y^2 - 1368*j*y + 504*j)) * h
      + (h'^2*(3914784*j^3*y^2 + 2523744*j^3*y + 4510944*j^3 + 296784*j^2*y^2 - 1858464*j^2*y +
        3097656*j^2 - 44064*j*y^2 + 124416*j*y - 31104*j + 864*y^2 - 2160*y - 4536) +
        h'*(54372*j^3*y^2 + 35052*j^3*y + 62652*j^3 + 5778*j^2*y^2 - 23328*j^2*y + 44679*j^2 -
        576*j*y^2 + 1188*j*y - 504*j + 12*y^2 - 30*y - 63)) * eh
      + (h'^3*(-12254976*j^2*y^2 - 7900416*j^2*y - 14121216*j^2 - 1461888*j*y^2 + 5474304*j*y -
        10310976*j + 62208*y^2 - 155520*y - 326592)) * ej

/-- **`κ₁` agrees with both of Ohtsuki's printed forms**, the first over the common
denominator `24`. -/
theorem kappa1_eq_ohtsuki {y : F} (h : IsOhtsukiCubic y) (h6 : IsUnit (6 : F))
    (h23 : IsUnit (23 : F)) :
    kappa1 y = (222 * y ^ 2 - 124 * y + 105) * Ring.inverse 24
        * Ring.inverse (2 * y + 1) ^ 3 + 1 ∧
      kappa1 y = (1650 * y ^ 2 - 3498 * y + 2197) * Ring.inverse 12696 + 1 := by
  have h2 : IsUnit (2 : F) := isUnit_of_mul_isUnit_left (y := 3) (by norm_num; exact h6)
  have e24 : (24 : F) * Ring.inverse 24 = 1 := by
    refine Ring.mul_inverse_cancel _ ?_
    rw [show (24 : F) = 6 * 2 * 2 by norm_num]
    exact (h6.mul h2).mul h2
  have ej : (23 : F) * Ring.inverse 23 = 1 := Ring.mul_inverse_cancel _ h23
  have hk : Ring.inverse (12696 : F) = Ring.inverse 24 * Ring.inverse 23 ^ 2 :=
    inverse_eq_of_mul_eq_one (by
      linear_combination (529 * Ring.inverse (23 : F) ^ 2) * e24
        + (23 * Ring.inverse (23 : F) + 1) * ej)
  rw [cubic_inverse_two_mul_add_one h h23, kappa1, hk]
  unfold IsOhtsukiCubic at h
  generalize Ring.inverse (24 : F) = t at e24 ⊢
  generalize Ring.inverse (23 : F) = j at ej ⊢
  constructor
  · linear_combination
      (t*(-14208*j^3*y^5 + 114496*j^3*y^4 - 400128*j^3*y^3 + 735952*j^3*y^2 - 722608*j^3*y +
        303844*j^3)) * h
      + (1) * e24
      + (t*(-1650*j^2*y^2 + 3498*j^2*y - 2197*j^2 + 552*j + 24)) * ej
  · linear_combination (529 * j ^ 2) * e24 + (23 * j + 1) * ej

/-! ## Higher loops (exact values; the Wick computation is in the script) -/

/-- `κ₂ ∈ ℚ(y₀)`, denominators `2⁷·3²·23³`. -/
noncomputable def kappa2 (y : F) : F :=
  (9260027 - 3850296 * y + 1991748 * y ^ 2) * Ring.inverse 14016384

/-- `κ₃ ∈ ℚ(y₀)`, denominators `2¹⁰·3⁴·5·23⁵` (the `5` is from `B₄ = −1/30`). -/
noncomputable def kappa3 (y : F) : F :=
  (647242456987 - 347583783222 * y + 203717643714 * y ^ 2) * Ring.inverse 2669280168960

/-- `κ₄ ∈ ℚ(y₀)`, denominators `2¹⁵·3⁵·5·23⁶`. -/
noncomputable def kappa4 (y : F) : F :=
  (395675041672877 - 236959707139104 * y + 160989117784296 * y ^ 2) * Ring.inverse 5893770613063680

end QOU.Core.FiveTwoFormalGaussian
