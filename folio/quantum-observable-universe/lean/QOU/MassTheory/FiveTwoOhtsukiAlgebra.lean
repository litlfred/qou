import Mathlib.Tactic
import QOU.Core.FiveTwoFormalGaussian
import QOU.Core.IdealTetrahedronShapeCycle

/-!
# Ohtsuki's `5₂` data: the algebraic half

Split out of `QOU.Transcendental.MassTheory.FiveTwoOhtsukiBridge` (per-theorem drain, issue
#11909). Everything here follows from the cubic `y³ − 3y² + 2y − 1 = 0` by ring arithmetic and
field manipulation: the non-vanishing facts, the prefactor `ω²` without a square root, the
`κ₁` identity, and the powers of `w = 1 − y`. Names and namespace are unchanged; the
dilogarithm, Kummer and volume-growth statements stay in the Transcendental file, which imports
this one.
-/

namespace QOU.Archimedean.FiveTwoOhtsukiBridge

open Complex QOU.Archimedean

/-! ## The shape, and the three non-vanishing facts the cubic already gives

`y₀` is pinned by `(y−1)³ = y` together with `Im y₀ > 0`. Everything this file
needs about it beyond that comes from the **cubic alone** — no appeal to the
imaginary part, and no root-selection machinery. That matters: it means the
algebraic half of the argument holds at every root, and the proofs are
arithmetic rather than complex analysis. -/

/-- Ohtsuki's shape: a root of `(y − 1)³ = y`, i.e. of `y³ − 3y² + 2y − 1`,
with positive imaginary part. Stated as a predicate rather than constructed. -/
def IsOhtsukiShape (y : ℂ) : Prop :=
  y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0 ∧ 0 < y.im

/-- `0` is not a root: it gives `−1 = 0`. -/
theorem cubic_ne_zero {y : ℂ} (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) : y ≠ 0 := by
  intro hy; rw [hy] at h; norm_num at h

/-- `1` is not a root: it gives `1 − 3 + 2 − 1 = −1 = 0`. -/
theorem cubic_ne_one {y : ℂ} (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) : y ≠ 1 := by
  intro hy; rw [hy] at h; norm_num at h

/-- `−1/2` is not a root: it gives `−23/8 = 0`. Hence the denominator of
Ohtsuki's prefactor never vanishes — from the cubic, not from `Im y > 0`. -/
theorem cubic_two_mul_add_one_ne_zero {y : ℂ}
    (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) : 2 * y + 1 ≠ 0 := by
  intro hc
  have hy : y = -(1 / 2 : ℂ) := by linear_combination hc / 2
  rw [hy] at h
  norm_num at h

theorem IsOhtsukiShape.ne_zero {y : ℂ} (h : IsOhtsukiShape y) : y ≠ 0 :=
  cubic_ne_zero h.1

theorem IsOhtsukiShape.ne_one {y : ℂ} (h : IsOhtsukiShape y) : y ≠ 1 :=
  cubic_ne_one h.1

theorem IsOhtsukiShape.two_mul_add_one_ne_zero {y : ℂ} (h : IsOhtsukiShape y) :
    2 * y + 1 ≠ 0 :=
  cubic_two_mul_add_one_ne_zero h.1

/-- Ohtsuki's cubic is the reciprocal of the corpus's `fiveTwoSaddleCubic`.
If `y ≠ 0` satisfies `y³ − 3y² + 2y − 1 = 0` then `w = 1/y` satisfies
`w³ − 2w² + 3w − 1 = 0`. This is the algebraic half of the reconciliation
between the two cubics; the conjugation half is `D(z̄) = −D(z)`. -/
theorem inv_root_of_ohtsuki_cubic {K : Type*} [CommRing K] (y : K) (hy : IsUnit y)
    (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) :
    (Ring.inverse y) ^ 3 - 2 * (Ring.inverse y) ^ 2 + 3 * (Ring.inverse y) - 1 = 0 := by
  have e := Ring.mul_inverse_cancel _ hy
  · linear_combination (-Ring.inverse y^3) * h + (y^2*Ring.inverse y^2 - 3*y*Ring.inverse y^2
      + y*Ring.inverse y + 2*Ring.inverse y^2 - 3*Ring.inverse y + 1) * e

/-- The auxiliary shape `x₀ = 1 − 1/y₀`. -/
noncomputable def xOf (y : ℂ) : ℂ := 1 - 1 / y

/-! ## Ohtsuki's prefactor, without the square root

`ω = e^{iπ/4}·((y₀−1)/(2y₀+1))^{1/2}` needs a branch choice; `ω²` does not. -/

/-- `ω² = i·(y−1)/(2y+1)`, Ohtsuki's prefactor squared. Rational in `y` up to
the factor `i`; no square root, no dilogarithm, nothing transcendental. -/
noncomputable def ohtsukiOmegaSq (y : ℂ) : ℂ := Complex.I * (y - 1) / (2 * y + 1)

/-- **The shrink.** Ohtsuki's prefactor is non-zero — and this is now a
consequence of the cubic rather than a hypothesis carried by the axiom. -/
theorem ohtsukiOmegaSq_ne_zero {y : ℂ} (h : IsOhtsukiShape y) :
    ohtsukiOmegaSq y ≠ 0 := by
  unfold ohtsukiOmegaSq
  exact div_ne_zero
    (mul_ne_zero Complex.I_ne_zero (sub_ne_zero.mpr h.ne_one))
    h.two_mul_add_one_ne_zero

/-- The quantity Ohtsuki–Takata's Theorem 1.1 identifies (up to sign) with the
twisted Reidemeister torsion. Their statement is about `ω²(D)`, a modification
of the Hessian of the potential function; here we record only the elementary
half — that Ohtsuki's own `ω` makes `2√−1·ω²` a rational function of `y₀`.

Measured: `−2(y₀−1)/(2y₀+1) = 0.2344867660… − √−1·0.8286683659…`, matching the
modulus of Ohtsuki–Takata's printed `τ(5₂)` (their value is the negated
conjugate, the usual conjugate-geometric-solution convention).

No hypothesis is needed: when `2y + 1 = 0` both sides are division by zero. -/
theorem two_I_mul_ohtsukiOmegaSq (y : ℂ) :
    2 * Complex.I * ohtsukiOmegaSq y = -2 * (y - 1) / (2 * y + 1) := by
  unfold ohtsukiOmegaSq
  rw [← mul_div_assoc]
  congr 1
  linear_combination (2 * (y - 1)) * Complex.I_sq

/-! ## `κ₁` — corroboration that the transcription is faithful

Ohtsuki prints `κ₁` twice, in two different-looking forms. They are equal, but
**not** as polynomials: the identity holds only modulo the cubic. Proving it is
therefore a real check that the coefficients were read correctly, and it is
cheap — a single `linear_combination` with an explicit certificate. -/

/-- The two printed forms of `κ₁ − 1` agree, with denominators cleared. The
certificate is exact: `A·12696 − B·(2y+1)³ = −4(3300y² + 7854y + 13337)·cubic`.

This is corroboration only — `κ₁` plays no part in the volume conjecture, which
needs the leading term alone. -/
theorem kappaOne_numerator_identity (y : ℂ)
    (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) :
    ((37 / 4) * y ^ 2 - (31 / 6) * y + 35 / 8) * 12696
      = (1650 * y ^ 2 - 3498 * y + 2197) * (2 * y + 1) ^ 3 := by
  linear_combination (-4 * (3300 * y ^ 2 + 7854 * y + 13337)) * h

/-! ### `ω` and `κ₁` are formal-Gaussian data, derived

`QOU.Core.FiveTwoFormalGaussian` does the algebraic half of Ohtsuki's saddle-point
analysis of his formula (7): the saddle equations are the cubic, the Hessian
determinant is `−(2y + 1)`, and the Gaussian prefactor and two-loop coefficient are
rational in `y`. The two theorems below identify them with the constants of this
file, so `ω²` and `κ₁` are no longer transcriptions. What remains assumed in
`OhtsukiAsymptotic` is only the analytic half: that the sum is asymptotic to its
formal Gaussian expansion at this saddle (Poisson summation plus steepest descent). -/

/-- `ω²` is `√−1` times the formal Gaussian prefactor `−1/(det H·(1−x)(1−y)²)`. -/
theorem ohtsukiOmegaSq_eq_gaussPrefactor {y : ℂ} (h : IsOhtsukiShape y) :
    ohtsukiOmegaSq y = Complex.I * (-1 / (QOU.Core.FiveTwoFormalGaussian.hessDet
      (QOU.Core.FiveTwoFormalGaussian.saddleX y) y
      * (1 - QOU.Core.FiveTwoFormalGaussian.saddleX y) * (1 - y) ^ 2)) := by
  have g := QOU.Core.FiveTwoFormalGaussian.gaussPrefactor_eq (F := ℂ) h.1
    (isUnit_iff_ne_zero.mpr (by norm_num))
  rw [Ring.inverse_eq_inv'] at g
  rw [neg_div, one_div, g, ohtsukiOmegaSq]
  ring

/-- Ohtsuki's printed `κ₁` is the two-loop coefficient plus `9/8`. -/
theorem kappaOne_eq_twoLoop {y : ℂ} (h : IsOhtsukiShape y) :
    (1650 * y ^ 2 - 3498 * y + 2197) / 12696 + 1
      = QOU.Core.FiveTwoFormalGaussian.twoLoop
          (QOU.Core.FiveTwoFormalGaussian.saddleX y) y + 9 / 8 := by
  have u6 : IsUnit (6 : ℂ) := isUnit_iff_ne_zero.mpr (by norm_num)
  have u23 : IsUnit (23 : ℂ) := isUnit_iff_ne_zero.mpr (by norm_num)
  have g := QOU.Core.FiveTwoFormalGaussian.twoLoop_add_eq_kappa1 h.1 u6 u23
  rw [(QOU.Core.FiveTwoFormalGaussian.kappa1_eq_ohtsuki h.1 u6 u23).2] at g
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at g
  exact g.symm

/-! ## (B) — the identity that carries the volume

This is the piece worth proving. It says a five-term dilogarithm combination at
the root of a cubic equals three times a Bloch–Wigner value. It mentions no
manifold, no triangulation, and no asymptotics. -/

/-- Ohtsuki's potential function `V(x,y)`, evaluated along `x = x₀(y)`.
`Li₂` is written abstractly: this file does not construct a complex
polylogarithm, it takes one as a parameter, so the statement is independent of
whichever `Li₂` the corpus or Mathlib eventually supplies. The final `Li₂ 1`
term is `π²/6`; it is real, so it drops out of the imaginary part. -/
noncomputable def ohtsukiSum (Li₂ : ℂ → ℂ) (y : ℂ) : ℂ :=
  Li₂ (xOf y * y) + Li₂ (1 / (xOf y * y)) + Li₂ y - Li₂ (1 / y) - Li₂ (1 / xOf y) - Li₂ 1

/-! ### Everything is a power of `w = 1 − y`

Ohtsuki's five arguments `x₀y₀`, `1/(x₀y₀)`, `y₀`, `1/y₀`, `1/x₀` look like five
unrelated points. They are not. Put `w = 1 − y`. The cubic `(y−1)³ = y` says
exactly `w³ = w − 1`, and then

```
x₀y₀ = −w        y₀ = −w³        x₀ = 1/w²        1 − 1/x₀ = 1/w
```

so **every** argument is `±w^k` for `k ∈ {−2, −1, 1, 3}`. That is what makes the
correction terms collapse: each `log‖·‖` is an integer multiple of `log‖w‖` and
each `arg` is an integer multiple of `arg w`, and the integers cancel.

These are all pure field identities modulo the cubic — `linear_combination`
certificates, no analysis. -/

/-- The cubic recentred at `w = 1 − y`: `w³ − w + 1 = 0`, i.e. `w³ = w − 1`.

Note this is the *plastic-number* cubic with a sign: `u³ = u + 1` for `u = y−1`.
The `5₂` shape field is ℚ(`u`), the complex cubic field of discriminant `−23` —
the smallest `|disc|` there is, which is why `Vol(5₂)` is the smallest volume in
the Zagier tables. -/
theorem cubic_one_sub {y : ℂ} (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) :
    (1 - y) ^ 3 - (1 - y) + 1 = 0 := by linear_combination -h

/-- `y = −w³`. The volume-carrying consequence: `‖y‖ = ‖w‖³`, so `log‖y‖` is
*three* times `log‖w‖` — the `3` in `3·D(y₀)` and the `3` in the coefficient
bookkeeping are the same `3`. -/
theorem eq_neg_one_sub_cube {y : ℂ} (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) :
    y = -(1 - y) ^ 3 := by linear_combination -h

/-- `x₀·y₀ = y₀ − 1 = −w`. No cubic needed — this is just `(1 − 1/y)·y`.

Worth stating on its own: Ohtsuki writes `Li₂(x₀y₀)`, and the product is a
*translate* of `y₀`, not a new transcendental. -/
theorem xOf_mul_self (y : ℂ) (hy : y ≠ 0) : xOf y * y = y - 1 := by
  unfold xOf; rw [sub_mul, one_div, inv_mul_cancel₀ hy, one_mul]

/-- `x₀ = 1/w²`. This is the cubic doing real work: `x₀ = (y−1)/y` and `y =
(y−1)³`, so the `(y−1)` cancels down to `(y−1)^{-2}`.

The proof clears the denominator `(1 − y)²` and closes the cleared equation with a
`linear_combination` certificate in the cubic and `y·y⁻¹ = 1`. -/
theorem xOf_eq_one_div_sq {y : ℂ} (hy : y ≠ 0) (hy1 : y ≠ 1)
    (h : y ^ 3 - 3 * y ^ 2 + 2 * y - 1 = 0) : xOf y = 1 / (1 - y) ^ 2 := by
  have hw : (1 : ℂ) - y ≠ 0 := sub_ne_zero.mpr (Ne.symm hy1)
  rw [eq_div_iff (pow_ne_zero 2 hw)]
  unfold xOf
  have e := mul_inv_cancel₀ hy
  simp only [one_div]
  · linear_combination (y⁻¹) * h + (-y*(y - 2)) * e

/-- `1 − 1/x₀ = 1/w`, and — a small surprise — **the cubic is not needed**.

`x₀ = 1 − 1/y` is the order-3 Möbius map, so `1 − 1/x₀` is that map applied
twice, which the 3-cycle already evaluates: it is `one_sub_inverse_mobius` in
`QOU.Core.IdealTetrahedronShapeCycle`, proved there for every admissible `y`. An earlier draft
routed this through `w³ = w − 1` and needed the root; that was strictly more
than the fact costs. -/
theorem one_sub_one_div_xOf {y : ℂ} (hy : y ≠ 0) (hy1 : y ≠ 1) :
    1 - 1 / xOf y = 1 / (1 - y) := by
  simpa only [xOf, Ring.inverse_eq_inv', one_div] using
    QOU.Core.IdealTetrahedronShapeCycle.one_sub_inverse_mobius (isUnit_iff_ne_zero.2 hy)
      (isUnit_iff_ne_zero.2 (sub_ne_zero.2 (Ne.symm hy1)))

end QOU.Archimedean.FiveTwoOhtsukiBridge
